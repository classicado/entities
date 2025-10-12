USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierAccreditation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierAccreditation]
    @RequestSupplierIdentificationID INT
   ,@RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestSupplierAccreditation] WITH (NOLOCK) WHERE [RequestAccreditationID] = @RequestAccreditationID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID)
    BEGIN
        INSERT  INTO [dbo].[LinkRequestSupplierAccreditation]
			([RequestSupplierIdentificationID]
			,[RequestAccreditationID])
        VALUES
			(@RequestSupplierIdentificationID
			,@RequestAccreditationID);
    END
END
GO
