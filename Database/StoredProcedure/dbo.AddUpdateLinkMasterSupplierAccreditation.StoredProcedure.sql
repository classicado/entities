USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierAccreditation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierAccreditation]
    @MasterSupplierIdentificationID INT
   ,@MasterAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterSupplierAccreditation] WITH (NOLOCK) WHERE [MasterAccreditationID] = @MasterAccreditationID AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
    BEGIN
        INSERT INTO [dbo].[LinkMasterSupplierAccreditation]
			([MasterSupplierIdentificationID]
			,[MasterAccreditationID])
        VALUES
			(@MasterSupplierIdentificationID
			,@MasterAccreditationID);
    END
END
GO
