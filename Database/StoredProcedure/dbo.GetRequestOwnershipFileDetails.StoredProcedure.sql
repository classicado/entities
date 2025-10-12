USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects the details for the specified RequestOwnershipFile
-- =============================================
Create PROCEDURE [dbo].[GetRequestOwnershipFileDetails]
(
    @RequestOwnershipFileID int = 0,
    @MasterOwnershipFileID int = 0
    
)
AS
BEGIN
    SET NOCOUNT ON;

    IF @RequestOwnershipFileID > 0
        BEGIN 
            SELECT
                [RequestOwnershipFileID],
                [RequestOwnershipID],
				0 as MasterOwnershipID,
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
                MasterOwnershipFileID,
                ISNULL([SubmitDate], '1900/01/01') [SubmitDate] 
            FROM
                [RequestOwnershipFile]
            WHERE
                RequestOwnershipFileID = @RequestOwnershipFileID
        END   

       
    Else IF @MasterOwnershipFileID > 0
        BEGIN
            SELECT
                0 as [RequestOwnershipFileID],
                0 as [RequestOwnershipID],
				MasterOwnershipID,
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
                MasterOwnershipFileID,
                '1900/01/01' AS [SubmitDate] 
            FROM
                [MasterOwnershipFile]
            WHERE
                MasterOwnershipFileID = @MasterOwnershipFileID
        END         
END
GO
