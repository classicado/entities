USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckIsRestrictedSupplierByIDNumber]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/08/03
-- Description:	Checks if a id number exists in the restricted supplier list
-- =============================================
CREATE PROCEDURE [dbo].[CheckIsRestrictedSupplierByIDNumber]
(
	@IdentificationNumber Varchar(50),
	@IsRestricted Bit Output,
	@Reason Varchar(50) Output
)
AS
BEGIN
	SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

    SET @IsRestricted = 0
	SET @Reason = ''

	IF EXISTS (SELECT 1 FROM MDRestrictedSuppliers WITH(NOLOCK)
		WHERE IdentificationNumber = @IdentificationNumber
		AND PeriodTo > GETDATE() AND IsActive = 1)
	BEGIN
		SET @Reason = (SELECT TOP 1 Reason FROM MDRestrictedSuppliers WITH(NOLOCK) WHERE IdentificationNumber = @IdentificationNumber AND PeriodTo > GETDATE())
		SET @IsRestricted = 1
	END
END

GO
