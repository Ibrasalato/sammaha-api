using MediatR;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using Sammha.Application.Common;
using Sammha.Application.Features.Auth;

namespace Sammha.Api.Controllers;

[ApiController, Route("api/auth")]
public class AuthController(ISender mediator) : ControllerBase
{
    [HttpGet("me")]
    public Task<UserDto?> Me(CancellationToken ct) => mediator.Send(new GetCurrentUserQuery(), ct);

    /// <summary>sign-up step 1: checks the details and texts a code to the mobile number</summary>
    [HttpPost("signup/start"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<OtpChallengeDto> StartSignUp(SignUpInput body, CancellationToken ct) => mediator.Send(new StartSignUpCommand(body), ct);

    /// <summary>sign-up step 2: the same details plus the challenge and code → account and session</summary>
    [HttpPost("signup"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<AuthResult> SignUp(SignUpInput body, CancellationToken ct) => mediator.Send(new SignUpCommand(body), ct);

    /// <summary>step 1: password → one-time code challenge</summary>
    [HttpPost("signin"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<OtpChallengeDto> SignIn(SignInBody b, CancellationToken ct) => mediator.Send(new StartSignInCommand(b.Login, b.Password, b.Portal), ct);

    /// <summary>step 2: the code → token</summary>
    [HttpPost("signin/complete"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<AuthResult> Complete(CodeBody b, CancellationToken ct) => mediator.Send(new CompleteSignInCommand(b.Challenge, b.Code), ct);

    /// <summary>forgot password step 1 (owners): texts a code to the account's mobile; an unknown login gets the same kind of answer</summary>
    [HttpPost("password/forgot"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<OtpChallengeDto> Forgot(ForgotBody b, CancellationToken ct) => mediator.Send(new ForgotPasswordCommand(b.Login), ct);

    /// <summary>forgot password step 2: the code and the new password → other devices are signed out and this one signs in</summary>
    [HttpPost("password/reset"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<AuthResult> Reset(ResetBody b, CancellationToken ct) => mediator.Send(new ResetPasswordCommand(b.Challenge, b.Code, b.Password), ct);

    [HttpPost("otp/resend"), EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public Task<OtpChallengeDto> Resend(ChallengeBody b, CancellationToken ct) => mediator.Send(new ResendOtpCommand(b.Challenge), ct);

    /// <summary>signs every other device out and returns a new session for this one</summary>
    [HttpPost("password"), Authorize]
    public Task<AuthResult> Password(PasswordBody b, CancellationToken ct) => mediator.Send(new ChangePasswordCommand(b.Current, b.Next), ct);

    /// <summary>refresh token → new access token + new refresh token (the old one stops working)</summary>
    [HttpPost("refresh"), EnableRateLimiting("refresh"), RequestSizeLimit(64 * 1024)]
    public Task<AuthResult> Refresh(RefreshBody b, CancellationToken ct) => mediator.Send(new RefreshSessionCommand(b.RefreshToken), ct);

    /// <summary>the owner deletes their own account (refused while a balance, an unpaid invoice or a live bid is open)</summary>
    [HttpPost("delete-account"), Authorize, EnableRateLimiting("auth"), RequestSizeLimit(64 * 1024)]
    public async Task<IActionResult> DeleteAccount(CancellationToken ct)
    {
        await mediator.Send(new DeleteAccountCommand(), ct);
        return NoContent();
    }

    /// <summary>revokes this device's refresh token (or every session with everywhere=true)</summary>
    [HttpPost("signout"), RequestSizeLimit(64 * 1024)]
    public async Task<IActionResult> SignOutUser(SignOutBody b, CancellationToken ct)
    {
        await mediator.Send(new SignOutCommand(b.RefreshToken, b.Everywhere), ct);
        return NoContent();
    }
}
