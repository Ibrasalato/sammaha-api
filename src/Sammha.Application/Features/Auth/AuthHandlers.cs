using MediatR;
using System.Security.Cryptography;
using System.Text.RegularExpressions;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Sammha.Application.Common;
using Sammha.Domain;

namespace Sammha.Application.Features.Auth;

/// <summary>Sign-up, two-step sign-in (password then one-time code) and account changes.</summary>
public partial class AuthHandlers(IAppDbContext db, TimeProvider clock, Access access, IPasswordHasher hasher, Sessions sessions, ISmsSender sms,
    SettingsStore settings, IOptions<OtpOptions> otpOpt, ICurrentUser caller)
    : IRequestHandler<GetCurrentUserQuery, UserDto?>, IRequestHandler<SignUpCommand, AuthResult>, IRequestHandler<StartSignUpCommand, OtpChallengeDto>, IRequestHandler<StartSignInCommand, OtpChallengeDto>, IRequestHandler<CompleteSignInCommand, AuthResult>, IRequestHandler<ResendOtpCommand, OtpChallengeDto>, IRequestHandler<ForgotPasswordCommand, OtpChallengeDto>, IRequestHandler<ResetPasswordCommand, AuthResult>, IRequestHandler<ChangePasswordCommand, AuthResult>, IRequestHandler<RefreshSessionCommand, AuthResult>, IRequestHandler<SignOutCommand, MediatR.Unit>, IRequestHandler<UpdateProfileCommand, UserDto>, IRequestHandler<UpdateAccountCommand, UserDto>, IRequestHandler<RequestEmailChangeCommand, OtpChallengeDto>, IRequestHandler<ConfirmEmailChangeCommand, UserDto>, IRequestHandler<RequestPhoneChangeCommand, OtpChallengeDto>, IRequestHandler<ConfirmPhoneChangeCommand, UserDto>,
      IRequestHandler<UpdateAddressCommand, UserDto>, IRequestHandler<UpdatePersonalCommand, UserDto>, IRequestHandler<RequestEmailVerificationCommand, OtpChallengeDto>, IRequestHandler<ConfirmEmailVerificationCommand, UserDto>
{
    private DateTimeOffset Now => clock.GetUtcNow();
    private OtpOptions Otp => otpOpt.Value;
    // linear: the domain labels cannot contain the dot that separates them, so there is nothing to backtrack over (length is checked first)
    [GeneratedRegex(@"^[^\s@]+@[^\s@.]+(\.[^\s@.]+)+$")] private static partial Regex EmailRx();
    private static bool IsEmail(string e) => e.Length <= 160 && EmailRx().IsMatch(e);
    /// <summary>codes one person may be sent for one step and destination per hour (sign-in codes are only counted when resent)</summary>
    private const int MaxCodesPerHour = 5;
    [GeneratedRegex(@"^[12]\d{9}$")] private static partial Regex NationalIdRx();

    private async Task<UserDto?> CurrentAsync(CancellationToken ct) => (await access.MaybeAsync(ct)) is { } u ? await access.DtoAsync(u, ct) : null;

    [GeneratedRegex(@"^[\p{L}][\p{L}\p{M}' -]{0,29}$")] private static partial Regex NamePartRx();
    [GeneratedRegex(@"^[A-Z]{2}$")] private static partial Regex CountryRx();
    private static readonly System.Globalization.CultureInfo Inv = System.Globalization.CultureInfo.InvariantCulture;

    private static string Part(string? v, string label)
    {
        var t = Regex.Replace((v ?? "").Trim(), @"\s+", " ");
        if (t.Length < 2 || !NamePartRx().IsMatch(t)) throw new DomainException($"اكتب {label} بالحروف (2 إلى 30 حرفًا)");
        return t;
    }

    private DateOnly Birth(string? v)
    {
        if (!DateOnly.TryParseExact(v, "yyyy-MM-dd", Inv, System.Globalization.DateTimeStyles.None, out var d)) throw new DomainException("أدخل تاريخ الميلاد");
        var today = DateOnly.FromDateTime(Now.ToOffset(TimeSpan.FromHours(3)).DateTime);
        var age = today.Year - d.Year - (today < d.AddYears(today.Year - d.Year) ? 1 : 0);
        if (age < 18) throw new DomainException("التسجيل لمن أتم 18 سنة");
        if (age > 110) throw new DomainException("تاريخ الميلاد غير صحيح");
        return d;
    }

    private static string Country(string? v, string label)
    {
        var c = (v ?? "").Trim().ToUpperInvariant();
        return CountryRx().IsMatch(c) ? c : throw new DomainException($"اختر {label}");
    }

    private record NewOwner(string First, string Father, string Grand, string Family, DateOnly Birth, string Gender, string Nationality, string Residence,
        string City, string NationalId, string Phone, string Email);

    /// <summary>every sign-up check, in the order the form shows the fields</summary>
    private async Task<NewOwner> CheckSignUpAsync(SignUpInput i, CancellationToken ct)
    {
        if (!(await settings.GetAsync(ct)).SignupOpen) throw new DomainException("التسجيل في المنصة متوقف مؤقتًا", 403);
        var first = Part(i.FirstName, "الاسم الأول");
        var father = Part(i.FatherName, "اسم الأب");
        var grand = Part(i.GrandfatherName, "اسم الجد");
        var family = Part(i.FamilyName, "اسم العائلة");
        var birth = Birth(i.BirthDate);
        if (i.Gender is not ("male" or "female")) throw new DomainException("اختر الجنس");
        var nationality = Country(i.Nationality, "الجنسية");
        var residence = Country(i.ResidenceCountry, "بلد الإقامة");
        var city = (i.ResidenceCity ?? "").Trim();
        if (city.Length is < 2 or > 60) throw new DomainException("اختر مدينة الإقامة");
        var nid = (i.NationalId ?? "").Trim().ToUpperInvariant();
        if (Identity.Validate(nid, nationality, residence) is { } idError) throw new DomainException(idError);
        var phone = Phones.Normalize(i.PhoneCountry, i.Phone) ?? throw new DomainException(NameMatcher.NormalizePhone(i.PhoneCountry) is "" or "966" ? "رقم الجوال يبدأ بـ 5 ويتكون من 9 أرقام" : "رقم الجوال غير صحيح لهذا البلد");
        var email = (i.Email ?? "").Trim();
        if (!IsEmail(email)) throw new DomainException("البريد الإلكتروني غير صحيح");
        await settings.EnsurePasswordAsync(i.Password, ct);
        if (await db.Users.AnyAsync(u => u.NationalId == nid, ct)) throw new DomainException("رقم الهوية مسجل مسبقًا، سجّل الدخول");
        if (await db.Users.AnyAsync(u => u.Phone == phone, ct)) throw new DomainException("رقم الجوال مسجل مسبقًا، سجّل الدخول");
        if (await db.Users.AnyAsync(u => u.Email == email, ct)) throw new DomainException("البريد الإلكتروني مسجل مسبقًا");
        return new NewOwner(first, father, grand, family, birth, i.Gender!, nationality, residence, city, nid, phone, email);
    }

    /// <summary>step 1: the details are checked and a code is texted to the mobile number; nothing is created yet</summary>
    private async Task<OtpChallengeDto> StartSignUpAsync(SignUpInput i, CancellationToken ct)
    {
        var n = await CheckSignUpAsync(i, ct);
        return await IssueOtpAsync(Guid.Empty, OtpPurposes.SignUp, n.Phone, ct, capped: true);
    }

    /// <summary>step 2: the code proves the mobile number belongs to the person signing up, then the account is created</summary>
    private async Task<AuthResult> SignUpAsync(SignUpInput i, CancellationToken ct)
    {
        var n = await CheckSignUpAsync(i, ct);
        if (string.IsNullOrWhiteSpace(i.Challenge) || string.IsNullOrWhiteSpace(i.Code)) throw new DomainException("أدخل رمز التحقق المرسل إلى جوالك");
        var c = await ConsumeOtpAsync(i.Challenge, i.Code, OtpPurposes.SignUp, ct);
        // the code was sent to this exact number
        if (c.Target != n.Phone) throw new DomainException("تغيّر رقم الجوال بعد إرسال الرمز، اطلب رمزًا جديدًا");
        var u = new User
        {
            FullName = $"{n.First} {n.Father} {n.Grand} {n.Family}", FirstName = n.First, FatherName = n.Father, GrandfatherName = n.Grand, FamilyName = n.Family,
            BirthDate = n.Birth, Gender = n.Gender, Nationality = n.Nationality, ResidenceCountry = n.Residence, ResidenceCity = n.City,
            Phone = n.Phone, Email = n.Email, NationalId = n.NationalId, Role = Roles.Owner, CreatedAt = Now,
        };
        u.PasswordHash = hasher.Hash(i.Password!);
        db.Users.Add(u);
        // delegations waiting for this person (same national ID and mobile) link to the new account
        foreach (var d in await db.Delegations.Where(x => x.DelegateUserId == null && x.RevokedAt == null && x.NationalId == n.NationalId && x.Phone == n.Phone).ToListAsync(ct))
            d.DelegateUserId = u.Id;
        await db.SaveChangesAsync(ct);
        return await sessions.IssueAsync(u, null, ct);
    }

    /// <summary>Step 1. The same generic error whichever portal is wrong, so the staff portal is never revealed.</summary>
    private async Task<OtpChallengeDto> StartSignInAsync(string login, string password, string portal, CancellationToken ct)
    {
        // the identity number, the mobile (05… or +country…) or the email
        var l = (login ?? "").Trim().ToLowerInvariant();
        var phone = Phones.FromInput(l) ?? NameMatcher.NormalizePhone(l);
        var id = l.ToUpperInvariant();
        var u = l.Length == 0 ? null : await db.Users.FirstOrDefaultAsync(x => x.Phone == phone || x.Email == l || x.NationalId == id, ct);
        var wrong = new DomainException(portal == "staff" ? "البيانات غير صحيحة" : "رقم الجوال أو كلمة المرور غير صحيحة");
        if (u == null || (portal == "staff") != Roles.IsStaff(u.Role)) throw wrong;
        var policy = await settings.GetAsync(ct);
        if (u.LockedUntil is { } until && until > Now)
            throw new DomainException($"تم إيقاف الدخول مؤقتًا بعد محاولات خاطئة متكررة، حاول بعد {Math.Max(1, (int)Math.Ceiling((until - Now).TotalMinutes))} دقيقة", 429);
        if (!hasher.Verify(u.PasswordHash, password ?? ""))
        {
            // counted in the database itself (not read-modify-write), so parallel guesses cannot slip past the limit
            var uid = u.Id;
            await db.Users.Where(x => x.Id == uid).ExecuteUpdateAsync(x => x.SetProperty(v => v.FailedLogins, v => v.FailedLogins + 1), ct);
            var max = Math.Max(1, policy.MaxLoginAttempts);
            var lockUntil = Now.AddMinutes(policy.LockoutMinutes);
            await db.Users.Where(x => x.Id == uid && x.FailedLogins >= max)
                .ExecuteUpdateAsync(x => x.SetProperty(v => v.LockedUntil, lockUntil).SetProperty(v => v.FailedLogins, 0), ct);
            throw wrong;
        }
        if (!u.Active) throw new DomainException("هذا الحساب موقوف، تواصل مع مدير النظام");
        if (u.FailedLogins != 0 || u.LockedUntil != null) { u.FailedLogins = 0; u.LockedUntil = null; await db.SaveChangesAsync(ct); }
        return await IssueOtpAsync(u.Id, OtpPurposes.Login, u.Phone, ct);
    }

    private async Task<AuthResult> CompleteSignInAsync(string challenge, string code, CancellationToken ct)
    {
        var c = await ConsumeOtpAsync(challenge, code, OtpPurposes.Login, ct);
        var u = await db.Users.FirstOrDefaultAsync(x => x.Id == c.UserId, ct);
        if (u == null || !u.Active) throw new DomainException("تعذّر الدخول");
        u.LastLoginAt = Now;
        return await sessions.IssueAsync(u, null, ct);
    }

    private async Task<OtpChallengeDto> ResendOtpAsync(string challenge, CancellationToken ct)
    {
        var gone = new DomainException("انتهت الجلسة، أعد إدخال بياناتك");
        if (!Guid.TryParse(challenge, out var id)) throw gone;
        // the same lock as checking a code, so a challenge is never resent and guessed at the same time
        await using var uow = await db.BeginAsync([$"otp:{id}"], ct);
        var c = await db.OtpChallenges.FirstOrDefaultAsync(x => x.Id == id && !x.Used, ct) ?? throw gone;
        c.Used = true;
        var next = await IssueOtpAsync(c.UserId, c.Purpose, c.Target, ct, capped: true);
        await uow.CommitAsync(ct);
        return next;
    }

    /// <summary>
    /// Forgot password, step 1. Only owners (staff ask the system administrator). An unknown, staff, stopped or deleted login
    /// gets a challenge that looks the same and can never be completed, so the form does not reveal who has an account.
    /// </summary>
    private async Task<OtpChallengeDto> ForgotPasswordAsync(string login, CancellationToken ct)
    {
        var l = (login ?? "").Trim().ToLowerInvariant();
        if (l.Length is 0 or > 160) throw new DomainException("أدخل رقم الهوية أو الجوال أو البريد الإلكتروني");
        var phone = Phones.FromInput(l) ?? NameMatcher.NormalizePhone(l);
        var id = l.ToUpperInvariant();
        var u = await db.Users.FirstOrDefaultAsync(x => x.Phone == phone || x.Email == l || x.NationalId == id, ct);
        // the answer shows only what the person typed (a mobile, masked) so a real and an unknown login look alike
        var shown = (l.StartsWith('0') || l.StartsWith('+')) && !l.Contains('@') && phone.Length >= 9 ? MaskPhone(phone) : "•••";
        if (u == null || Roles.IsStaff(u.Role) || !u.Active || u.DeletedAt != null || string.IsNullOrEmpty(u.Phone))
            return new OtpChallengeDto(Guid.NewGuid().ToString(), shown, Now.AddMinutes(Otp.TtlMinutes), Otp.Length);
        var real = await IssueOtpAsync(u.Id, OtpPurposes.Reset, u.Phone, ct);
        return real with { PhoneMasked = shown };
    }

    /// <summary>Forgot password, step 2. The new password is checked before the code is spent, so a weak password does not burn it.</summary>
    private async Task<AuthResult> ResetPasswordAsync(string challenge, string code, string password, CancellationToken ct)
    {
        await settings.EnsurePasswordAsync(password, ct);
        var c = await ConsumeOtpAsync(challenge, code, OtpPurposes.Reset, ct);
        var u = await db.Users.FirstOrDefaultAsync(x => x.Id == c.UserId, ct);
        if (u == null || !u.Active || u.DeletedAt != null || Roles.IsStaff(u.Role)) throw new DomainException("تعذّر تغيير كلمة المرور");
        u.PasswordHash = hasher.Hash(password);
        u.FailedLogins = 0; u.LockedUntil = null; u.LastLoginAt = Now;
        await sessions.RevokeAllAsync(u, "password", ct); // whoever knew the old password is signed out everywhere
        await db.SaveChangesAsync(ct);
        return await sessions.IssueAsync(u, null, ct);
    }

    private async Task<AuthResult> ChangePasswordAsync(string current, string next, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        if (!hasher.Verify(u.PasswordHash, current ?? "")) throw new DomainException("كلمة المرور الحالية غير صحيحة");
        await settings.EnsurePasswordAsync(next, ct);
        if (next == current) throw new DomainException("اختر كلمة مرور مختلفة عن الحالية");
        u.PasswordHash = hasher.Hash(next!);
        await sessions.RevokeAllAsync(u, "password", ct); // every other device is signed out
        await db.SaveChangesAsync(ct);
        return await sessions.IssueAsync(u, null, ct);
    }

    // ───── account ─────
    private async Task<UserDto> UpdateProfileAsync(string? avatarUrl, bool avatarGiven, bool showAvatar, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        if (avatarGiven)
        {
            if (avatarUrl != null && (avatarUrl.Length > 1_500_000 || !avatarUrl.StartsWith("data:image/"))) throw new DomainException("الصورة كبيرة أو غير صالحة");
            u.AvatarUrl = avatarUrl;
        }
        u.ShowAvatar = showAvatar && u.AvatarUrl != null;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    private async Task<UserDto> UpdateAccountAsync(string fullName, string? nationalId, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var name = Regex.Replace((fullName ?? "").Trim(), @"\s+", " ");
        if (name.Length < 6) throw new DomainException("اكتب الاسم الرباعي");
        var nid = nationalId?.Trim();
        if (!string.IsNullOrEmpty(nid) && !NationalIdRx().IsMatch(nid)) throw new DomainException("رقم الهوية أو الإقامة 10 أرقام يبدأ بـ 1 أو 2");
        // the ID signs the owner in and the four-part name comes from sign-up: once set, corrections go through support
        if (u.NationalId != null && nid != u.NationalId) throw new DomainException("رقم الهوية لا يُعدّل بعد التسجيل، تواصل مع الدعم لتصحيحه");
        if (u.FirstName != null && name != u.FullName) throw new DomainException("الاسم مأخوذ من بيانات التسجيل، تواصل مع الدعم لتصحيحه");
        if (nid != null && nid != u.NationalId && await db.Users.AnyAsync(x => x.NationalId == nid && x.Id != u.Id, ct)) throw new DomainException("رقم الهوية مسجل لحساب آخر");
        if (name != u.FullName)
            await db.ReservedNames.Where(r => r.OwnerId == u.Id).ExecuteUpdateAsync(s => s.SetProperty(r => r.OwnerName, name), ct);
        u.FullName = name;
        u.NationalId = string.IsNullOrEmpty(nid) ? null : nid;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    private async Task<OtpChallengeDto> RequestEmailChangeAsync(string newEmail, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var mail = (newEmail ?? "").Trim();
        if (!IsEmail(mail)) throw new DomainException("البريد الإلكتروني غير صحيح");
        if (string.Equals(mail, u.Email, StringComparison.OrdinalIgnoreCase)) throw new DomainException("هذا بريدك الحالي");
        if (access.IsSuper(u)) throw new DomainException("بريد مدير النظام الرئيسي ثابت");
        if (await db.Users.AnyAsync(x => x.Email == mail, ct)) throw new DomainException("البريد الإلكتروني مسجل لحساب آخر");
        return await IssueOtpAsync(u.Id, OtpPurposes.Email, mail, ct);
    }

    private async Task<UserDto> ConfirmEmailChangeAsync(string challenge, string code, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var c = await ConsumeOtpAsync(challenge, code, OtpPurposes.Email, ct);
        if (c.UserId != u.Id) throw new DomainException("تعذّر التحقق");
        if (await db.Users.AnyAsync(x => x.Id != u.Id && x.Email == c.Target, ct)) throw new DomainException("البريد الإلكتروني مسجل لحساب آخر");
        u.Email = c.Target;
        u.EmailVerifiedAt = Now; // the code reached the new address
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    private async Task<OtpChallengeDto> RequestPhoneChangeAsync(string newPhone, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var phone = Phones.FromInput(newPhone) ?? throw new DomainException("رقم الجوال غير صحيح: 05xxxxxxxx أو بمفتاح الدولة مثل +971…");
        if (phone == u.Phone) throw new DomainException("هذا رقمك الحالي");
        if (await db.Users.AnyAsync(x => x.Phone == phone, ct)) throw new DomainException("رقم الجوال مسجل لحساب آخر");
        return await IssueOtpAsync(u.Id, OtpPurposes.Phone, phone, ct);
    }

    private async Task<UserDto> ConfirmPhoneChangeAsync(string challenge, string code, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var c = await ConsumeOtpAsync(challenge, code, OtpPurposes.Phone, ct);
        if (c.UserId != u.Id) throw new DomainException("تعذّر التحقق");
        if (await db.Users.AnyAsync(x => x.Id != u.Id && x.Phone == c.Target, ct)) throw new DomainException("رقم الجوال مسجل لحساب آخر");
        u.Phone = c.Target;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    // ───── profile completion (dashboard) ─────
    private async Task<UserDto> UpdateAddressAsync(AddressInput i, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var country = Country(i.AddressCountry, "البلد");
        string Text(string? v, string label, int max) { var t = Regex.Replace((v ?? "").Trim(), @"\s+", " "); return t.Length >= 2 && t.Length <= max ? t : throw new DomainException($"أدخل {label}"); }
        var city = Text(i.AddressCity, "المدينة", 60);
        var district = Text(i.District, "الحي", 80);
        var postal = NameMatcher.NormalizePhone(i.PostalCode);
        if (postal.Length is < 3 or > 10) throw new DomainException("الرمز البريدي أرقام فقط، مثل 12345");
        var street = string.IsNullOrWhiteSpace(i.Street) ? null : Text(i.Street, "الشارع", 120);
        string? alt = null;
        if (!string.IsNullOrWhiteSpace(i.AltPhone))
        {
            alt = Phones.Normalize(i.AltPhoneCountry, i.AltPhone) ?? throw new DomainException("رقم التواصل الآخر غير صحيح");
            if (alt == u.Phone) throw new DomainException("رقم التواصل الآخر هو رقمك الأساسي نفسه");
        }
        u.AddressCountry = country; u.AddressCity = city; u.District = district; u.PostalCode = postal; u.Street = street; u.AltPhone = alt;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    private async Task<UserDto> UpdatePersonalAsync(PersonalInput i, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var first = Part(i.FirstName, "الاسم الأول");
        var father = Part(i.FatherName, "اسم الأب");
        var grand = Part(i.GrandfatherName, "اسم الجد");
        var family = Part(i.FamilyName, "اسم العائلة");
        var birth = Birth(i.BirthDate);
        if (i.Gender is not ("male" or "female")) throw new DomainException("اختر الجنس");
        var nationality = Country(i.Nationality, "الجنسية");
        var residence = Country(i.ResidenceCountry, "بلد الإقامة");
        var city = (i.ResidenceCity ?? "").Trim();
        if (city.Length is < 2 or > 60) throw new DomainException("اختر مدينة الإقامة");
        if (u.NationalId == null)
        {
            // accounts made before the identity number was required add it once; changing it later goes through the administration
            var nid = (i.NationalId ?? "").Trim().ToUpperInvariant();
            if (Identity.Validate(nid, nationality, residence) is { } idError) throw new DomainException(idError);
            if (await db.Users.AnyAsync(x => x.NationalId == nid && x.Id != u.Id, ct)) throw new DomainException("رقم الهوية مسجل لحساب آخر");
            u.NationalId = nid;
        }
        var full = $"{first} {father} {grand} {family}";
        if (full != u.FullName)
            await db.ReservedNames.Where(r => r.OwnerId == u.Id).ExecuteUpdateAsync(x => x.SetProperty(r => r.OwnerName, full), ct);
        u.FullName = full; u.FirstName = first; u.FatherName = father; u.GrandfatherName = grand; u.FamilyName = family;
        u.BirthDate = birth; u.Gender = i.Gender; u.Nationality = nationality; u.ResidenceCountry = residence; u.ResidenceCity = city;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    private async Task<OtpChallengeDto> RequestEmailVerificationAsync(CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        if (u.EmailVerifiedAt != null) throw new DomainException("بريدك موثّق مسبقًا");
        return await IssueOtpAsync(u.Id, OtpPurposes.VerifyEmail, u.Email, ct);
    }

    private async Task<UserDto> ConfirmEmailVerificationAsync(string challenge, string code, CancellationToken ct)
    {
        var u = await access.MeAsync(ct);
        var c = await ConsumeOtpAsync(challenge, code, OtpPurposes.VerifyEmail, ct);
        if (c.UserId != u.Id || !string.Equals(c.Target, u.Email, StringComparison.OrdinalIgnoreCase)) throw new DomainException("تعذّر التحقق، اطلب رمزًا جديدًا");
        u.EmailVerifiedAt = Now;
        await db.SaveChangesAsync(ct);
        return Mapper.User(u);
    }

    // ───── one-time codes ─────
    private async Task<OtpChallengeDto> IssueOtpAsync(Guid userId, string purpose, string target, CancellationToken ct, bool capped = false)
    {
        // sign-in codes need the password first; sign-up, contact changes and every resend are capped per hour
        capped |= purpose != OtpPurposes.Login;
        await using var uow = await db.BeginAsync([$"otp-to:{purpose}:{userId:N}:{target}"], ct);
        if (capped)
        {
            // a challenge stores its expiry, so «issued in the last hour» is «expires after an hour ago + TTL»
            var since = Now.AddHours(-1).AddMinutes(Otp.TtlMinutes);
            var recent = await db.OtpChallenges.CountAsync(x => x.UserId == userId && x.Purpose == purpose && x.Target == target && x.ExpiresAt > since, ct);
            if (recent >= MaxCodesPerHour) throw new DomainException("طلبت رموز تحقق كثيرة، حاول بعد ساعة", 429);
        }
        var code = string.IsNullOrEmpty(Otp.FixedCode)
            ? RandomNumberGenerator.GetInt32((int)Math.Pow(10, Otp.Length - 1), (int)Math.Pow(10, Otp.Length)).ToString()
            : Otp.FixedCode;
        var c = new OtpChallenge { UserId = userId, Purpose = purpose, Target = target, CodeHash = hasher.Hash(code), ExpiresAt = Now.AddMinutes(Otp.TtlMinutes) };
        db.OtpChallenges.Add(c);
        await db.SaveChangesAsync(ct);
        await uow.CommitAsync(ct); // no-op inside an outer unit of work (resend), which commits
        if (string.IsNullOrEmpty(Otp.FixedCode)) await sms.SendCodeAsync(target, code, purpose);
        return new OtpChallengeDto(c.Id.ToString(), purpose is OtpPurposes.Email or OtpPurposes.VerifyEmail ? MaskEmail(target) : MaskPhone(target), c.ExpiresAt, code.Length);
    }

    /// <summary>
    /// A wrong code is counted and committed (not rolled back), so guessing stops after MaxAttempts.
    /// Checked under a lock on the challenge: parallel guesses are taken one at a time and each sees the last count.
    /// </summary>
    private async Task<OtpChallenge> ConsumeOtpAsync(string challenge, string code, string purpose, CancellationToken ct)
    {
        var expired = new DomainException("انتهت صلاحية الرمز، اطلب رمزًا جديدًا");
        if (!Guid.TryParse(challenge, out var id)) throw expired;
        await using var uow = await db.BeginAsync([$"otp:{id}"], ct);
        var c = await db.OtpChallenges.FirstOrDefaultAsync(x => x.Id == id, ct);
        if (c == null || c.Used || c.Purpose != purpose || Now > c.ExpiresAt) { await uow.CommitAsync(ct); throw expired; }
        if (c.Attempts >= Otp.MaxAttempts)
        {
            c.Used = true;
            await db.SaveChangesAsync(ct);
            await uow.CommitAsync(ct);
            throw new DomainException("تجاوزت عدد المحاولات، اطلب رمزًا جديدًا");
        }
        c.Attempts += 1;
        var digits = NameMatcher.NormalizePhone(code); // keeps digits only (Arabic digits too)
        if (!hasher.Verify(c.CodeHash, digits))
        {
            await db.SaveChangesAsync(ct);
            await uow.CommitAsync(ct);
            throw new DomainException($"الرمز غير صحيح، بقي {Otp.MaxAttempts - c.Attempts} محاولات");
        }
        c.Used = true;
        await db.SaveChangesAsync(ct);
        await uow.CommitAsync(ct);
        return c;
    }

    public static string MaskPhone(string p) => p.Length < 7 ? p : p.StartsWith('+') ? $"{p[..4]}•••••{p[^3..]}" : $"{p[..2]}•••••{p[^3..]}";
    public static string MaskEmail(string e)
    {
        var at = e.IndexOf('@');
        return at <= 0 ? e : $"{e[0]}•••{e[at..]}";
    }

    // ───── MediatR entry points ─────
    public Task<UserDto?> Handle(GetCurrentUserQuery q, CancellationToken ct) => CurrentAsync(ct);
    public Task<AuthResult> Handle(SignUpCommand q, CancellationToken ct) => SignUpAsync(q.Input, ct);
    public Task<OtpChallengeDto> Handle(StartSignInCommand q, CancellationToken ct) => StartSignInAsync(q.Login, q.Password, q.Portal, ct);
    public Task<AuthResult> Handle(CompleteSignInCommand q, CancellationToken ct) => CompleteSignInAsync(q.Challenge, q.Code, ct);
    public Task<OtpChallengeDto> Handle(StartSignUpCommand q, CancellationToken ct) => StartSignUpAsync(q.Input, ct);
    public Task<OtpChallengeDto> Handle(ResendOtpCommand q, CancellationToken ct) => ResendOtpAsync(q.Challenge, ct);
    public Task<OtpChallengeDto> Handle(ForgotPasswordCommand q, CancellationToken ct) => ForgotPasswordAsync(q.Login, ct);
    public Task<AuthResult> Handle(ResetPasswordCommand q, CancellationToken ct) => ResetPasswordAsync(q.Challenge, q.Code, q.Password, ct);
    public Task<AuthResult> Handle(ChangePasswordCommand q, CancellationToken ct) => ChangePasswordAsync(q.Current, q.Next, ct);
    public Task<AuthResult> Handle(RefreshSessionCommand q, CancellationToken ct) => sessions.RefreshAsync(q.RefreshToken, ct);
    public async Task<MediatR.Unit> Handle(SignOutCommand q, CancellationToken ct)
    {
        if (q.Everywhere && await access.MaybeAsync(ct) is { } u)
        {
            // a delegate cannot sign the owner out of their own devices: only this delegated session ends
            if (caller.DelegationId != null)
            {
                if (caller.SessionId is { } sid) await sessions.RevokeSessionAsync(sid, "signout", ct);
                await sessions.RevokeAsync(q.RefreshToken, ct);
            }
            else { await sessions.RevokeAllAsync(u, "signout-all", ct); await db.SaveChangesAsync(ct); }
        }
        else await sessions.RevokeAsync(q.RefreshToken, ct);
        return Unit.Value;
    }
    public Task<UserDto> Handle(UpdateProfileCommand q, CancellationToken ct) => UpdateProfileAsync(q.AvatarUrl, q.AvatarSet, q.ShowAvatar, ct);
    public Task<UserDto> Handle(UpdateAccountCommand q, CancellationToken ct) => UpdateAccountAsync(q.FullName, q.NationalId, ct);
    public Task<UserDto> Handle(UpdateAddressCommand q, CancellationToken ct) => UpdateAddressAsync(q.Input, ct);
    public Task<UserDto> Handle(UpdatePersonalCommand q, CancellationToken ct) => UpdatePersonalAsync(q.Input, ct);
    public Task<OtpChallengeDto> Handle(RequestEmailVerificationCommand q, CancellationToken ct) => RequestEmailVerificationAsync(ct);
    public Task<UserDto> Handle(ConfirmEmailVerificationCommand q, CancellationToken ct) => ConfirmEmailVerificationAsync(q.Challenge, q.Code, ct);
    public Task<OtpChallengeDto> Handle(RequestEmailChangeCommand q, CancellationToken ct) => RequestEmailChangeAsync(q.Email, ct);
    public Task<UserDto> Handle(ConfirmEmailChangeCommand q, CancellationToken ct) => ConfirmEmailChangeAsync(q.Challenge, q.Code, ct);
    public Task<OtpChallengeDto> Handle(RequestPhoneChangeCommand q, CancellationToken ct) => RequestPhoneChangeAsync(q.Phone, ct);
    public Task<UserDto> Handle(ConfirmPhoneChangeCommand q, CancellationToken ct) => ConfirmPhoneChangeAsync(q.Challenge, q.Code, ct);
}
