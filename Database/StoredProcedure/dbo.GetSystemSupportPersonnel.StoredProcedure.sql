USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemSupportPersonnel]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-10-07
-- Description:	Get user and setting for the CSD Support tool
-- Usage:		EXEC dbo.[GetSystemSupportPersonnel] 'wickus.odendaal', 'W8RMJ89J313A6';
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemSupportPersonnel]
	 @Username VARCHAR(500)
	,@Workstation varchar(500)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT 
	    [SupportPersonnelID]
	   ,[Username]
	   ,[Workstation]
	   ,[GetDetails]
	   ,[GetSecurityQuestions]
	   ,[GetOTP]
	   ,[UnsuspendAccount]
	   ,[VerifyAccountEmail]
	   ,[UpdateEmailAddress]
	   ,[UpdateCellNumber]
	   ,[ViewFeedBack]
	   ,[SendSMS]
	   ,[SendBulkEmail]
	   ,[CheckInterfaces]
	   ,[UpdateNotifications] 
	   ,[PerformDataFix]
	   ,[ViewBankAudit]
	FROM [dbo].[SystemSupportPersonnel] WITH(NOLOCK)
	WHERE
		UPPER([Username]) = @Username
		AND UPPER([Workstation]) = @Workstation;
END
GO
