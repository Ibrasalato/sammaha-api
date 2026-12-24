using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Sammha.Infrastructure.Data.Migrations
{
    /// <summary>
    /// Owner account deletion (Users.DeletedAt), the time an owner accepted the request terms (Requests.TermsAcceptedAt),
    /// and four decimals for commission rates so 7.5% stays 0.075 instead of rounding to 0.08.
    /// Additive columns; the rates keep every stored value (settings validation caps them at 0.5, well inside decimal(5,4)).
    /// </summary>
    public partial class AccountDeletionTermsAndRatePrecision : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "DeletedAt",
                table: "Users",
                type: "datetimeoffset",
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "TermsAcceptedAt",
                table: "Requests",
                type: "datetimeoffset",
                nullable: true);

            migrationBuilder.AlterColumn<decimal>(
                name: "CommissionRate",
                table: "Listings",
                type: "decimal(5,4)",
                precision: 5,
                scale: 4,
                nullable: false,
                oldClrType: typeof(decimal),
                oldType: "decimal(12,2)",
                oldPrecision: 12,
                oldScale: 2);

            migrationBuilder.AlterColumn<decimal>(
                name: "ResaleCommission",
                table: "PlatformSettings",
                type: "decimal(5,4)",
                precision: 5,
                scale: 4,
                nullable: true,
                oldClrType: typeof(decimal),
                oldType: "decimal(12,2)",
                oldPrecision: 12,
                oldScale: 2,
                oldNullable: true);

            migrationBuilder.AlterColumn<decimal>(
                name: "InstantCommission",
                table: "PlatformSettings",
                type: "decimal(5,4)",
                precision: 5,
                scale: 4,
                nullable: true,
                oldClrType: typeof(decimal),
                oldType: "decimal(12,2)",
                oldPrecision: 12,
                oldScale: 2,
                oldNullable: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(name: "DeletedAt", table: "Users");
            migrationBuilder.DropColumn(name: "TermsAcceptedAt", table: "Requests");

            migrationBuilder.AlterColumn<decimal>(
                name: "CommissionRate", table: "Listings", type: "decimal(12,2)", precision: 12, scale: 2, nullable: false,
                oldClrType: typeof(decimal), oldType: "decimal(5,4)", oldPrecision: 5, oldScale: 4);
            migrationBuilder.AlterColumn<decimal>(
                name: "ResaleCommission", table: "PlatformSettings", type: "decimal(12,2)", precision: 12, scale: 2, nullable: true,
                oldClrType: typeof(decimal), oldType: "decimal(5,4)", oldPrecision: 5, oldScale: 4, oldNullable: true);
            migrationBuilder.AlterColumn<decimal>(
                name: "InstantCommission", table: "PlatformSettings", type: "decimal(12,2)", precision: 12, scale: 2, nullable: true,
                oldClrType: typeof(decimal), oldType: "decimal(5,4)", oldPrecision: 5, oldScale: 4, oldNullable: true);
        }
    }
}
