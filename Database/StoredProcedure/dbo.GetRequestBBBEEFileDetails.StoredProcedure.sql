USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects the details for the specified RequestBBBEEFile
-- =============================================
CREATE     PROCEDURE [dbo].[GetRequestBBBEEFileDetails]
(
    @RequestBBBEEFileID int = 0,
    @MasterBBBEEFileID int = 0
    
)
AS
BEGIN
    SET NOCOUNT ON;

    IF @RequestBBBEEFileID > 0
        BEGIN 
            SELECT
                [RequestBBBEEFileID],
                [RequestBBBEEDetailsID],
				0 as MasterBBBEEID,
               -- AddressDocumentTypeId,
                [Name],
                [FileSize],
                [UploadedBy],
                [FileSizeKB],
                [FileURL],
                [CreatedUserID],
                [CreatedDate],
                [EditUserID],
                [EditDate],
                [Deleted],
                [Verified],
                --[DateOnPOA],
                --[ExpiryOfPOA],
                --[IsPOACertifiedByCommissionerOfOath],
                --[CommissionerOfOathName],
                --[POASignedByOnDate],
                [Comment],
                MasterBBBEEFileID,
                ISNULL([SubmitDate], '1900/01/01') [SubmitDate] 
            FROM
                [RequestBBBEEFile]
            WHERE
                RequestBBBEEFileID = @RequestBBBEEFileID
        END   

       
    Else IF @MasterBBBEEFileID > 0
        BEGIN
            SELECT
                0 as [RequestBBBEEFileID],
                0 as [RequestBBBEEDetailsID],
				MasterBBBEEDetailsID,
               -- AddressDocumentTypeId,
                [Name],
                [FileSize],
                [UploadedBy],
                [FileSizeKB],
                [FileURL],
                [CreatedUserID],
                [CreatedDate],
                [EditUserID],
                [EditDate],
                [Deleted],
                [Verified],
                --[DateOnPOA],
                --[ExpiryOfPOA],
                --[IsPOACertifiedByCommissionerOfOath],
                --[CommissionerOfOathName],
                --[POASignedByOnDate],
                [Comment],
                MasterBBBEEFileID,
                '1900/01/01' AS [SubmitDate] 
            FROM
                [MasterBBBEEFile]
            WHERE
                MasterBBBEEFileID = @MasterBBBEEFileID
        END         
END
GO
