USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierOwnership]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierOwnership
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierOwnership]
(
    @MasterOwnershipID int,
    @MasterSupplierID int
)
AS
BEGIN
	SET NOCOUNT ON;


BEGIN

IF NOT EXISTS(
	SELECT 1 FROM [dbo].[LinkMasterSupplierOwnership] WITH(NOLOCK) 
		where MasterOwnershipID = @MasterOwnershipID 
		AND MasterSupplierID = @MasterSupplierID
)
BEGIN
	INSERT INTO [dbo].[LinkMasterSupplierOwnership]
	(
		MasterOwnershipID,
		MasterSupplierID
	)
	VALUES
	(
		@MasterOwnershipID,
		@MasterSupplierID
	)
END

END
END

GO
