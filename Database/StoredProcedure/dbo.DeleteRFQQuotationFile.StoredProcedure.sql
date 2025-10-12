USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQQuotationFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the SupplierRestrictionFile by ID
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQQuotationFile]
(
    @RFQQuotationFileId int
)
AS
BEGIN
	SET NOCOUNT ON;

	UPDATE RFQQuotationFile SET Deleted = 1 where RFQQuotationFileID = @RFQQuotationFileId
 
END
GO
