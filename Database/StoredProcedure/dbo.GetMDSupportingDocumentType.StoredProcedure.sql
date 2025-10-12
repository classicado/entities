USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupportingDocumentType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create PROCEDURE [dbo].[GetMDSupportingDocumentType] 
	@SupportingDocumentTypeID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
           [SupportingDocumentTypeID]
           ,[Name]
           ,[IsActive]
           ,[EffectiveDate]
        FROM
            [dbo].[MDSupportingDocumentType]  WITH (NOLOCK)
        WHERE
            [SupportingDocumentTypeID] = @SupportingDocumentTypeID;
    END
GO
