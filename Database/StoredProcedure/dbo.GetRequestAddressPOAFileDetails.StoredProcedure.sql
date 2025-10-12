USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestAddressPOAFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects the details for the specified RequestAddressPOAFile
-- =============================================
CREATE       PROCEDURE [dbo].[GetRequestAddressPOAFileDetails]
(
    @RequestAddressFileID int = 0,
    @MasterAddressFileID int = 0
    
)
AS
BEGIN
    SET NOCOUNT ON;

    IF @RequestAddressFileID > 0
        BEGIN 
            SELECT
                [RequestAddressFileID],
                [RequestAddressID],
                0 as MasterAddressID,
                AddressDocumentTypeId,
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
                [DateOnPOA],
                [ExpiryOfPOA],
                [IsPOACertifiedByCommissionerOfOath],
                [CommissionerOfOathName],
                [POASignedByOnDate],
                [Comment],
                MasterAddressFileID,
                ISNULL([SubmitDate], '1900/01/01') [SubmitDate] 

                 ,IsNull(f.IsActive,0) as IsActive
         , IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
         ,IsNull(DocumentValidationID,0) as DocumentValidationID 

            FROM
                [RequestAddressPOAFile] f
            WHERE
                RequestAddressFileID = @RequestAddressFileID
        END   

       
    Else IF @MasterAddressFileID > 0
        BEGIN
            SELECT
                0 as [RequestAddressFileID],
                0 as [RequestAddressID],
                MasterAddressID,
                AddressDocumentTypeId,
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
                [DateOnPOA],
                [ExpiryOfPOA],
                [IsPOACertifiedByCommissionerOfOath],
                [CommissionerOfOathName],
                [POASignedByOnDate],
                [Comment],
                MasterAddressFileID,
                '1900/01/01' AS [SubmitDate]  

                 ,IsNull(f.IsActive,0) as IsActive
         , IsNull((Select top 1 s.StatusName from MDValidationStatus s where s.MDValidationStatusID = f.MDValidationStatusID ),'Not Validated') as 'ValidationStatus'
         ,IsNull(DocumentValidationID,0) as DocumentValidationID 

            FROM
                [MasterAddressPOAFile] f
            WHERE
                MasterAddressFileID = @MasterAddressFileID
        END         
END
GO
