USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateAssociation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 30/06/2015
-- Description:	Inserts or updates a Association
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateAssociation]
(
@RequestorID varchar(50),
@RequestedID VARCHAR(50),
@AssociationID int,
@AssociationTypeID varchar(50),
@AssociationStatusID int,
@EditUserID varchar(50),
@EditDate datetime,
@CreatedUserID varchar(50),
@CreatedDate datetime,
@AssociationIDOut int Output,
@SubmitDate DATETIME = null
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@AssociationID = 0)
	BEGIN

	INSERT INTO [dbo].[RequestSupplierAssociation]
	(
		RequestSupplierIdentificationIDRequestor,
		RequestSupplierIdentificationIDRequested,
		AssociationTypeID,
		AssociationStatusID,
		CreatedUserID,
		CreatedDate,
		EditUserID,
		EditDate,
		SubmitDate
	)
	VALUES
	(
		@RequestorID,
		@RequestedID,
		@AssociationTypeID,
		@AssociationStatusID,	--Pending for new requests
		@CreatedUserID,
		@CreatedDate,
		@EditUserID,
		@EditDate,
		@SubmitDate
	)

	SET @AssociationIDOut = SCOPE_IDENTITY()

	END
	ELSE
	BEGIN

	UPDATE [dbo].[RequestSupplierAssociation]
	SET
			AssociationTypeID = @AssociationTypeID,
			EditUserID= @EditUserID,
			EditDate = @EditDate,
			SubmitDate = @SubmitDate
    
	WHERE
		RequestAssociationID = @AssociationID

	SET @AssociationIDOut = @AssociationID
	END
	END
GO
