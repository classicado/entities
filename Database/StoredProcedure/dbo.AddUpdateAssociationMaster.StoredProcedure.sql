USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateAssociationMaster]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 30/06/2015
-- Description:	Inserts or updates a Association Master
--[AddUpdateAssociationMaster] 1,1,4,2,4,'','','',''
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateAssociationMaster]
(
@RequestorID varchar(50),
@RequestedID VARCHAR(50),
@AssociationID int,
@AssociationTypeID varchar(50),
@AssociationStatusID int,
@EditUserID varchar(50),
@EditDate datetime,
@CreatedUserID varchar(50),
@CreatedDate datetime
)
AS
BEGIN
	SET NOCOUNT ON;

	IF ISNULL(@AssociationStatusID,0)  = 1 
	INSERT INTO [dbo].[MasterSupplierAssociation]
	(
		MasterSupplierIdentificationIDRequestor,
		MasterSupplierIdentificationIDRequested,
		AssociationTypeID,
		AssociationStatusID,
		CreatedUserID,
		CreatedDate,
		EditUserID,
		EditDate
	)
	VALUES
	(
		@RequestorID,
		@RequestedID,
		@AssociationTypeID,
		@AssociationStatusID,
		@CreatedUserID,
		@CreatedDate,
		@EditUserID,
		@EditDate
	)
	ELSE
	UPDATE [MasterSupplierAssociation]
	SET AssociationStatusID = @AssociationStatusID
	WHERE AssociationStatusID NOT IN (4,3) AND AssociationTypeID = @AssociationTypeID
	--Dont change this!, When updating a request the roles are switeched around, So when we submit the requested becomed the requestor for the status change update
	AND MasterSupplierIdentificationIDRequestor = @RequestedID
	AND MasterSupplierIdentificationIDRequested = @RequestorID
	OR 
	AssociationStatusID NOT IN (4,3) AND AssociationTypeID = @AssociationTypeID  
	AND MasterSupplierIdentificationIDRequestor = @RequestorID
	AND MasterSupplierIdentificationIDRequested = @RequestedID

	
END
GO
