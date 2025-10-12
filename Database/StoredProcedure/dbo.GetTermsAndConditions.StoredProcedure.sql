USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTermsAndConditions]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-08-19
-- Description:	Get the terms and conditions for the site
-- Usage:		EXEC dbo.[GetTermsAndConditions]
-- =============================================
CREATE PROCEDURE [dbo].[GetTermsAndConditions]
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @LatestDate DATETIME;
	SET @LatestDate = (SELECT MAX([CreatedDate]) FROM [dbo].[MDTermsConditions] WITH(NOLOCK));

	SELECT 
	    [TermsConditionsId]
	   ,[Description]
	   ,[CreatedDate] 
	FROM [dbo].[MDTermsConditions] WITH(NOLOCK)
	WHERE
		[CreatedDate] = @LatestDate;
END
GO
