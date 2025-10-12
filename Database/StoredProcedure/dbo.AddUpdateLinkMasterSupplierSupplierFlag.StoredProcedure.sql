USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierSupplierFlag]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierSupplierFlag]
    @MasterSupplierFlagID INT
   ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [LinkMasterSupplierSupplierFlag] WITH(NOLOCK) WHERE [MasterSupplierFlagID] = @MasterSupplierFlagID AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
    BEGIN
        INSERT  INTO [dbo].[LinkMasterSupplierSupplierFlag]
			([MasterSupplierFlagID]
			,[MasterSupplierIdentificationID])
        VALUES
			(@MasterSupplierFlagID
			,@MasterSupplierIdentificationID);
    END
END
GO
