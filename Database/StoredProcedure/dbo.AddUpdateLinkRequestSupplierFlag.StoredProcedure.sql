USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierFlag]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierFlag]
    @RequestSupplierFlagID INT
   ,@RequestDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS (SELECT 1 FROM [LinkRequestSupplierFlag] WITH(NOLOCK) WHERE [RequestSupplierFlagID] = @RequestSupplierFlagID AND [RequestDetailID] = @RequestDetailID)
    BEGIN
        INSERT INTO [dbo].[LinkRequestSupplierFlag]
			([RequestSupplierFlagID]
			,[RequestDetailID])
        VALUES
			(@RequestSupplierFlagID
			,@RequestDetailID);
    END
END
GO
