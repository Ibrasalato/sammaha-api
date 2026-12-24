using System.Net;
using System.Text.Json;

namespace Sammha.Tests;

/// <summary>Owners delete their own account (App Store rule), request terms acceptance is recorded, commission rates keep half percents.</summary>
public class AccountDeletionTests(TestApp app) : IClassFixture<TestApp>
{
    private static object Owner(string id, string phone, string email) => new
    {
        nationalId = id, firstName = "سالم", fatherName = "سعيد", grandfatherName = "ناصر", familyName = "القحطاني", birthDate = "1990-05-01", gender = "male",
        nationality = "SA", residenceCountry = "SA", residenceCity = "الرياض", phoneCountry = "966", phone, email, password = "Owner#2026",
    };

    [Fact]
    public async Task An_owner_deletes_their_account_then_cannot_sign_in_and_the_number_is_free_again()
    {
        var anon = app.Anonymous();
        await anon.SignUp(Owner("1112223334", "511122233", "salem.del@example.com"));
        var api = await app.SignInAsync("0511122233", "Owner#2026");

        await api.Post<JsonElement>("/api/auth/delete-account");

        // every session ended and the account cannot sign in again
        var e = await Assert.ThrowsAsync<ApiException>(() => api.Get<JsonElement>("/api/me/wallet"));
        Assert.Equal(HttpStatusCode.Unauthorized, e.Status);
        await Assert.ThrowsAsync<ApiException>(() => api.Post<JsonElement>("/api/auth/refresh", new { refreshToken = api.Refresh }));
        await Assert.ThrowsAsync<ApiException>(() => app.SignInAsync("0511122233", "Owner#2026"));

        // the mobile number, e-mail and ID are released: the same person can register again
        var again = await app.Anonymous().SignUp(Owner("1112223334", "511122233", "salem.del@example.com"));
        Assert.Equal("0511122233", again.GetProperty("user").GetProperty("phone").GetString());
    }

    [Fact]
    public async Task Deleting_is_refused_while_the_wallet_has_a_balance()
    {
        await app.Anonymous().SignUp(Owner("1112223335", "511122234", "salem.bal@example.com"));
        var api = await app.SignInAsync("0511122234", "Owner#2026");
        await api.TopUp(100);
        Assert.Contains("استرداد رصيد", await api.Fails(() => api.Post<JsonElement>("/api/auth/delete-account")));
        // still signed in and nothing changed
        Assert.Equal(100, await api.Balance());
    }

    [Fact]
    public async Task Staff_cannot_delete_their_own_account_from_the_app()
    {
        var staff = await app.CommitteeAsync();
        Assert.Contains("مدير النظام", await staff.Fails(() => staff.Post<JsonElement>("/api/auth/delete-account")));
    }

    [Fact]
    public async Task Commission_rates_keep_half_percents()
    {
        var admin = await app.SignInAsync("ibrasalato@gmail.com", "Sammha@2026", "staff");
        await admin.Patch<JsonElement>("/api/admin/settings", new { resaleCommission = 0.075, instantCommission = 0.125 });
        var pub = await app.Anonymous().Get<JsonElement>("/api/settings");
        Assert.Equal(0.075m, pub.GetProperty("resaleCommission").GetDecimal());
        Assert.Equal(0.125m, pub.GetProperty("instantCommission").GetDecimal());
    }

    [Fact]
    public async Task A_request_sent_with_the_terms_ticked_is_accepted_and_older_clients_still_work()
    {
        var owner = await app.OwnerAsync();
        var withTerms = await owner.Post<JsonElement>("/api/me/requests", new { type = "qaadan", names = new[] { "جلمودان", "قرطاسه", "زمهرير" }, acceptTerms = true });
        Assert.Equal("pending_payment", withTerms.GetProperty("status").GetString());
        // an app version that does not send acceptTerms is not broken
        var older = await owner.Post<JsonElement>("/api/me/requests", new { type = "qaadan", names = new[] { "مشعشعه", "طرفاوي", "نجمدان" } });
        Assert.Equal("pending_payment", older.GetProperty("status").GetString());
    }
}
