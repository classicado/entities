USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateInvalidAddressForStatsSA]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a InvalidAddressForStatsSA
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateInvalidAddressForStatsSA]
(
    @InvalidAddressForStatsSAID int = null,
    @UserID int = null,
    @MasterSupplierIdentificationID  int = null,
    @SupplierNumber varchar(200) = null,
    @CreatedDate datetime = null,
    @Name varchar(200) = null,
    @Surname varchar(200) = null,
    @EmailAddress varchar(200) = null,
    @Contactnumber varchar(200) = null,
    @AddressLine1 varchar(200) = null,
    @AddressLine2 varchar(200) = null,
    @Province varchar(200) = null,
    @District varchar(200) = null,
    @Municipality varchar(200) = null,
    @City varchar(200) = null,
    @Suburb varchar(200) = null,
    @Ward varchar(200) = null,
    @PostalCode varchar(200) = null,
    @GPSCoordinate varchar(200) = null,
    @DateSentToStatsSA datetime = null ,
    @InvalidAddressForStatsSAIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@InvalidAddressForStatsSAID = 0)
BEGIN


select  
    @Name =[name], 
    @Surname = [Surname] , 
    @Contactnumber = [cellphoneNumber]
from ContactDetails c 
where c.UserID = @UserID

INSERT INTO [dbo].[InvalidAddressForStatsSA]
( 
    [UserID],
    MasterSupplierIdentificationID,
    [SupplierNumber],
    [CreatedDate],
    [Name],
    [Surname],
    [EmailAddress],
    [Contactnumber],
    [AddressLine1],
    [AddressLine2],
    [Province],
    [District],
    [Municipality],
    [City],
    [Suburb],
    [Ward],
    [PostalCode],
    [GPSCoordinate],
    [DateSentToStatsSA]
    
)
VALUES
( 
    @UserID,
    @MasterSupplierIdentificationID,
    (select msi.SupplierNumber from mastersupplierIdentification msi where msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID), --@SupplierNumber, 
    GETDATE(),
    @Name,
    @Surname,
    @EmailAddress,
    @Contactnumber,
    @AddressLine1,
    @AddressLine2,
    @Province,
    @District,
    @Municipality,
    @City,
    @Suburb,
    @Ward,
    @PostalCode,
    @GPSCoordinate,
    '1900/01/01'
    
)

SET @InvalidAddressForStatsSAIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[InvalidAddressForStatsSA]
SET 
    [UserID] = @UserID,
    MasterSupplierIdentificationID = @MasterSupplierIdentificationID,
    [SupplierNumber] = @SupplierNumber,
    [CreatedDate] = @CreatedDate,
    [Name] = @Name,
    [Surname] = @Surname,
    [EmailAddress] = @EmailAddress,
    [Contactnumber] = @Contactnumber,
    [AddressLine1] = @AddressLine1,
    [AddressLine2] = @AddressLine2,
    [Province] = @Province,
    [District] = @District,
    [Municipality] = @Municipality,
    [City] = @City,
    [Suburb] = @Suburb,
    [Ward] = @Ward,
    [PostalCode] = @PostalCode,
    [GPSCoordinate] = @GPSCoordinate,
    [DateSentToStatsSA] = @DateSentToStatsSA
    
WHERE InvalidAddressForStatsSAID = @InvalidAddressForStatsSAID
    
SET @InvalidAddressForStatsSAIDOut = @InvalidAddressForStatsSAID

END
END
GO
