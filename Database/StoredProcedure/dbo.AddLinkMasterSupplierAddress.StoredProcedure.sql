USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLinkMasterSupplierAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierAddress
-- =============================================
CREATE PROCEDURE [dbo].[AddLinkMasterSupplierAddress]
(
    @MasterAddressID int,
    @MasterSupplierID int
)
AS
BEGIN
	SET NOCOUNT ON;


	if not exists(select 1 from [LinkMasterSupplierAddress] where [MasterAddressID] = @MasterAddressID and [MasterSupplierID] = @MasterSupplierID)
	begin
		INSERT INTO [dbo].[LinkMasterSupplierAddress]
		(
			[MasterAddressID],
			[MasterSupplierID]
		)
		VALUES
		(
			@MasterAddressID,
			@MasterSupplierID
		)
	end

END

GO
