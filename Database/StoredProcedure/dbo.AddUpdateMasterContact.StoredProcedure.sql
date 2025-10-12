USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterContact]
(
@MasterContactID int,
@IsPreferred bit,
@IsPrivate bit,
@Name varchar(50),
@Surname varchar(50),
@IsActive bit,
@IDTypeID int,
@ContactTypeId int,
@SAIDNumber varchar(50),
@ForeignIDNumber varchar(50),
@ForeignPassportNumber varchar(50),
@WorkPermit varchar(50),
@EmailAddress varchar(50),
@TelephoneNumber varchar(50),
@CellphoneNumber varchar(50),
@FaxNumber varchar(50),
@PreferCellphone bit,
@PreferEmail bit,
@PreferTelephone bit,
@PreferFax bit,
@PreferPostal bit,
@PreferSMS bit,
@TollFreeNumber varchar(50),
@WebsiteAddress varchar(50),
@CreatedUserID int,
@CreatedDate datetime,
@EditUserID int,
@EditDate datetime,
@CSDUser bit,
@MasterContactIDOut int Output,
@FundingPartnerLegalName Varchar(120) = ''
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterContactID = 0)
BEGIN

INSERT INTO [dbo].[MasterContact]
(
    [IsPreferred],
    [IsPrivate],
    [Name],
    [Surname],
	[IsActive],
	[IDTypeID],
--	[ContactTypeId],
	[SAIDNumber],
	[ForeignIDNumber],
	[ForeignPassportNumber],
	[WorkPermit],
    [EmailAddress],
    [TelephoneNumber],
    [CellphoneNumber],
    [FaxNumber],
    [PreferredCommunicationMethodID],
	[PreferCellphone],
	[PreferEmail],
	[PreferTelephone],
	[PreferFax],
	[PreferPostal],
	[PreferSMS],
    [TollFreeNumber],
    [WebsiteAddress],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate],
	[CSDUser],
	[FundingPartnerLegalName]
)
VALUES
(
    @IsPreferred,
	@IsPrivate,
    @Name,
    @Surname,
	@IsActive,
	@IDTypeID,
--	@ContactTypeId,
	@SAIDNumber,
	@ForeignIDNumber,
	@ForeignPassportNumber,
	@WorkPermit,
    @EmailAddress,
    @TelephoneNumber,
    @CellphoneNumber,
    @FaxNumber,
    0,
	@PreferCellphone,
	@PreferEmail,
	@PreferTelephone,
	@PreferFax,
	@PreferPostal,
	@PreferSMS,
    @TollFreeNumber,
    @WebsiteAddress,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
	@CSDUser,
	@FundingPartnerLegalName
)

SET @MasterContactIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MasterContact]
SET
    [IsPreferred] = @IsPreferred,
	[IsPrivate] = @IsPrivate,
    [Name] = @Name,
    [Surname] = @Surname,
	[IDTypeID] = @IDTypeID,
	[SAIDNumber] = @SAIDNumber,
	[IsActive] =  @IsActive,
--	[ContactTypeId] = @ContactTypeId,
	[ForeignIDNumber] = @ForeignIDNumber,
	[ForeignPassportNumber] = @ForeignPassportNumber,
	[WorkPermit] = @WorkPermit,
    [EmailAddress] = @EmailAddress,
    [TelephoneNumber] = @TelephoneNumber,
    [CellphoneNumber] = @CellphoneNumber,
    [FaxNumber] = @FaxNumber,
	[PreferCellphone] = @PreferCellphone,
	[PreferEmail] = @PreferEmail,
	[PreferTelephone] = @PreferTelephone,
	[PreferFax] = @PreferFax,
	[PreferPostal] = @PreferPostal,
	[PreferSMS] = @PreferSMS,
    [TollFreeNumber] = @TollFreeNumber,
    [WebsiteAddress] = @WebsiteAddress,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
	[CSDUser] = @CSDUser,
    [FundingPartnerLegalName] = @FundingPartnerLegalName
WHERE
    MasterContactID = @MasterContactID

SET @MasterContactIDOut = @MasterContactID
END
END
GO
