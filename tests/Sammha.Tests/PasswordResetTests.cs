using System.Text.Json;

namespace Sammha.Tests;

public class PasswordResetTests(TestApp app) : IClassFixture<TestApp>
{
    [Fact]
    public async Task Forgot_password_resets_with_the_code_and_signs_every_other_device_out()
    {
        var old = await app.OwnerAsync();
        var api = app.Anonymous();
        var ch = await api.Post<JsonElement>("/api/auth/password/forgot", new { login = "0500000001" });
        Assert.Equal("05•••••001", ch.GetProperty("phoneMasked").GetString());
        var challenge = ch.GetProperty("challenge").GetString();
        // a weak password is refused before the code is spent
        await api.Fails(() => api.Post<JsonElement>("/api/auth/password/reset", new { challenge, code = "4321", password = "1" }));
        var ok = await api.Post<JsonElement>("/api/auth/password/reset", new { challenge, code = "4321", password = "newpass99" });
        api.Token = ok.GetProperty("token").GetString();
        Assert.Equal("owner", (await api.Get<JsonElement>("/api/auth/me")).GetProperty("role").GetString());
        // the code cannot be used twice, the old password is gone and the old session is signed out
        await api.Fails(() => api.Post<JsonElement>("/api/auth/password/reset", new { challenge, code = "4321", password = "another99" }));
        await app.Anonymous().Fails(() => app.SignInAsync("0500000001"));
        await Assert.ThrowsAsync<ApiException>(() => old.Get<JsonElement>("/api/me/wallet"));
        await app.SignInAsync("0500000001", "newpass99");
    }

    [Fact]
    public async Task Unknown_and_staff_logins_get_the_same_kind_of_answer_that_never_completes()
    {
        var api = app.Anonymous();
        foreach (var login in new[] { "0599999999", "0500000002", "nobody@example.com" })
        {
            var ch = await api.Post<JsonElement>("/api/auth/password/forgot", new { login });
            Assert.False(string.IsNullOrEmpty(ch.GetProperty("challenge").GetString()));
            var msg = await api.Fails(() => api.Post<JsonElement>("/api/auth/password/reset", new { challenge = ch.GetProperty("challenge").GetString(), code = "4321", password = "newpass99" }));
            Assert.Contains("انتهت صلاحية الرمز", msg);
        }
        Assert.Equal("•••", (await api.Post<JsonElement>("/api/auth/password/forgot", new { login = "nobody@example.com" })).GetProperty("phoneMasked").GetString());
    }
}
