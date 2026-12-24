using MediatR;
using Microsoft.EntityFrameworkCore;
using Sammha.Application.Common;
using Sammha.Domain;

namespace Sammha.Application.Features.Auth;

/// <summary>
/// The owner closes their own account from the app or the website (App Store rule 5.1.1(v)).
/// Refused while money or a live obligation is still open, so nothing is left owed either way.
/// The row stays (invoices, certificates and the activity log point at it and must be kept), but it can no longer sign in,
/// every session ends, and the mobile number, e-mail and national ID are released so they can be used again.
/// </summary>
public record DeleteAccountCommand : ICommand<Unit>;

public class DeleteAccountHandler(IAppDbContext db, TimeProvider clock, Access access, Sessions sessions) : IRequestHandler<DeleteAccountCommand, Unit>
{
    public async Task<Unit> Handle(DeleteAccountCommand q, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        if (u.Role != Roles.Owner) throw new DomainException("حسابات الموظفين يحذفها مدير النظام");
        if (await db.BalanceOfAsync(u.Id, ct) > 0) throw new DomainException("اطلب استرداد رصيد محفظتك أولًا، ثم احذف الحساب.");
        if (await db.Invoices.AnyAsync(i => i.UserId == u.Id && i.Status == InvoiceStatuses.Unpaid, ct))
            throw new DomainException("سدّد فواتيرك المستحقة أولًا، ثم احذف الحساب.");
        if (await db.Invoices.AnyAsync(i => i.OwnerShareTo == u.Id && !i.OwnerSharePaid && i.Status == InvoiceStatuses.Paid, ct))
            throw new DomainException("لك نصيب من بيع اسم لم يُحوَّل بعد. انتظر تحويله، ثم احذف الحساب.");
        if (await db.Violations.AnyAsync(v => v.UserId == u.Id && v.Status == ViolationStatuses.Unpaid, ct))
            throw new DomainException("سدّد المخالفات المستحقة أولًا، ثم احذف الحساب.");
        if (await db.BidDeposits.AnyAsync(d => d.UserId == u.Id && d.State == BidDepositStates.Held, ct)
            || await db.Auctions.AnyAsync(a => a.LeaderId == u.Id && !a.Settled && a.CancelledAt == null, ct))
            throw new DomainException("لديك مزايدة في مزاد لم ينتهِ. انتظر انتهاءه، ثم احذف الحساب.");
        if (await db.Requests.AnyAsync(r => r.UserId == u.Id && r.Status == RequestStatuses.UnderReview, ct)
            || await db.Auctions.AnyAsync(a => a.RequestId != null && !a.Settled && a.CancelledAt == null && db.Requests.Any(r => r.Id == a.RequestId && r.UserId == u.Id), ct))
            throw new DomainException("لديك طلب تحت المراجعة أو اسم في مزاد لم ينتهِ. ألغِ الطلب أو انتظر انتهاء المزاد، ثم احذف الحساب.");
        if (await db.Listings.AnyAsync(l => l.SellerId == u.Id && (l.Status == ListingStatuses.Scheduled || l.Status == ListingStatuses.Live), ct))
            throw new DomainException("ألغِ عروض البيع القائمة أولًا، ثم احذف الحساب.");

        var now = clock.GetUtcNow();
        u.Active = false;
        u.DeletedAt = now;
        // free the unique mobile number, e-mail and national ID for a new account (bans also match the ID, so they still apply);
        // the name stays for the invoices and certificates that must be kept
        u.Phone = $"x{u.Id:N}"[..16];
        u.NationalId = null;
        u.Email = $"deleted-{u.Id:N}@deleted.invalid";
        u.AvatarUrl = null;
        u.ShowAvatar = false;
        u.NotifyOutbid = u.NotifyReminders = u.NotifyResults = u.NotifyRequests = false;
        db.AutoBids.RemoveRange(await db.AutoBids.Where(x => x.UserId == u.Id).ToListAsync(ct));
        // every session of this account, including those it holds as someone else's delegate
        await sessions.RevokeAllAsync(u, "account-deleted", ct);
        // the access it gave others to act for it ends, with the sessions opened through it
        var given = db.Delegations.Where(d => d.OwnerId == u.Id).Select(d => (Guid?)d.Id);
        await db.RefreshTokens.Where(x => x.DelegationId != null && given.Contains(x.DelegationId) && x.RevokedAt == null)
            .ExecuteUpdateAsync(s => s.SetProperty(x => x.RevokedAt, now).SetProperty(x => x.RevokedReason, "account-deleted"), ct);
        await db.Delegations.Where(d => (d.OwnerId == u.Id || d.DelegateUserId == u.Id) && d.RevokedAt == null)
            .ExecuteUpdateAsync(s => s.SetProperty(x => x.RevokedAt, now).SetProperty(x => x.RevokedBy, "account-deleted"), ct);
        await db.SaveChangesAsync(ct);
        return Unit.Value;
    }
}
