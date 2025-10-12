USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[IsUserSupplierLinkedToEmail]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Check whether a user has a specified role
-- =============================================
CREATE PROCEDURE [dbo].[IsUserSupplierLinkedToEmail]
(
	@UserID INT,
	@UserEmail varchar(500),
	@SupplierNumber varchar(500),
	@IsUserSupplerLink BIT OUTPUT
)
AS
BEGIN
	SET NOCOUNT ON;
	SET @IsUserSupplerLink = 0;

	IF EXISTS(select top 1 a.SupplierNumber from MasterSupplierIdentification a
				inner join LinkMasterSupplierUser b 
				on b.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
				where b.UserID = @UserID
				and a.SupplierNumber = @SupplierNumber)
		SET @IsUserSupplerLink = 1;
	ELSE
		SET @IsUserSupplerLink = 0;
END
GO
