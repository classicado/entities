USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestAccreditation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkRequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestAccreditation]
    @RequestDetailID INT
   ,@RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestAccreditation] WITH (NOLOCK) WHERE [RequestAccreditationID] = @RequestAccreditationID AND [RequestDetailID] = @RequestDetailID)
    BEGIN
        INSERT INTO [dbo].[LinkRequestAccreditation]
			([RequestDetailID]
			,[RequestAccreditationID])
        VALUES
			(@RequestDetailID
			,@RequestAccreditationID);	
    END
END
GO
