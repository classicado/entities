USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierSupplierFlagListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-05-30
-- Description:	Get Link Request Supplier Supplier Flag List by RequestSupplierIdentificationID
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierSupplierFlagListSearch]
	@RequestSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [RequestSupplierFlagID]
	   ,[RequestSupplierIdentificationID]
	FROM [dbo].[LinkRequestSupplierSupplierFlag] WITH(NOLOCK)
	WHERE 
		[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
END
GO
