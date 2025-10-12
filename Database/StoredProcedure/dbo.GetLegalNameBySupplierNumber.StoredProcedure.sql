USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLegalNameBySupplierNumber]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johnty Maake
-- Create date: <Create Date,,>
-- Description:	Get LegalName usig supplier number
-- =============================================
CREATE PROCEDURE [dbo].[GetLegalNameBySupplierNumber] 
	@SupplierNumber varchar(100) = ''
	
AS
BEGIN

	SET NOCOUNT ON;

	Select top 1 LS.LegalName
		FROM
		LinkSupplierRFQ LS with(nolock) 	
		WHERE LS.SupplierNumber = @SupplierNumber
		
END
GO
