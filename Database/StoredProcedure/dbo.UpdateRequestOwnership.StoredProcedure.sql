USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRequestOwnership]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 1 July 2015
-- Description:	Updates a RequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[UpdateRequestOwnership]
(
@RequestOwnershipID int,
@IDTypeID int,
@IDNumber varchar(50),
@SAIDNumber varchar(50),
@ForeignIDNUmber varchar(50),
@ForeignPassportNumber varchar(50),
@WorkPermitNumber varchar(50),
@CountryID int,
@Name varchar(50),
@Surname varchar(50),
@DirectorTypeID int,
@DirectorStatusID int,
@AppointmentDate DateTime,
@EditUserID int,
@EditDate datetime,
@SubmitDate DATETIME = null
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestOwnershipID = 0)
BEGIN

INSERT INTO [dbo].[RequestOwnership]
(
    [IDTypeID],
    [IDNumber],
    [SAIDNumber],
	[ForeignIDNUmber],
    [ForeignPassportNumber],
	[WorkPermitNumber],
    [CountryID],
    [Name],
    [Surname],
    [DirectorTypeID],
    [DirectorStatusID],
    [AppointmentDate],
    [EditUserID],
    [EditDate],
	[SubmitDate]
)
VALUES
(
    @IDTypeID,
    @IDNumber,
    @SAIDNumber,
	@ForeignIDNUmber,
    @ForeignPassportNumber,
	@WorkPermitNumber,
    @CountryID,
    @Name,
    @Surname,
    @DirectorTypeID,
    @DirectorStatusID,
    @AppointmentDate,
    @EditUserID,
    @EditDate,
	@SubmitDate
)


END
ELSE
BEGIN

UPDATE [dbo].[RequestOwnership]
SET
    [IDTypeID] = @IDTypeID,
    [IDNumber] = @IDNumber,
    [SAIDNumber] = @SAIDNumber,
	[ForeignIDNUmber] = @ForeignIDNUmber,
    [ForeignPassportNumber] = @ForeignPassportNumber,
	[WorkPermitNumber] = @WorkPermitNumber,
    [CountryID] = @CountryID,
    [Name] = @Name,
    [Surname] = @Surname,
    [DirectorTypeID] = @DirectorTypeID,
    [DirectorStatusID] = @DirectorStatusID,
    [AppointmentDate] = @AppointmentDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [SubmitDate] = @SubmitDate
WHERE
    RequestOwnershipID = @RequestOwnershipID
END
END

GO
