USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SumbitDocumentValidationOutcome]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[SumbitDocumentValidationOutcome] 
     @DocumentID INT
    ,@DocumentValidationStatusID INT
AS
    BEGIN
        SET NOCOUNT ON;
                Update MasterAddressPOAFile Set  
                    IsDeskValidated = 1,
                    DeskValidationDate = GETDate(),
                    DeskValidatedByOosID = 0 ,
                    MDValidationStatusID = @DocumentValidationStatusID,   
                    EditDate = GETDate(),
                    EditUserID = 0  
                where MasterAddressFileID = @DocumentID 
                
         --Send Notification

    END
     
     /*
MDValidationStatusID    StatusName
1   NotValidated
2   PassedValidation
3   FailedValidation
4   PassedValidationExpired
5   ValidationWithdrawn
6   PassedValidationWithdrawn
7   FailedValidationWithdrawn
*/

-- select * from MasterAddressPOAFile
GO
