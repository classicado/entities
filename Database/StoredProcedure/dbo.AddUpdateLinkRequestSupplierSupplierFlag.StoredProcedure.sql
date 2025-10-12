USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierSupplierFlag]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierSupplierFlag]
    @RequestSupplierFlagID INT
   ,@RequestSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [dbo].[LinkRequestSupplierSupplierFlag] WITH(NOLOCK) WHERE [RequestSupplierFlagID] = @RequestSupplierFlagID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID)
    BEGIN
        INSERT  INTO [dbo].[LinkRequestSupplierSupplierFlag]
                ([RequestSupplierFlagID]
                ,[RequestSupplierIdentificationID])
        VALUES
                (@RequestSupplierFlagID
                ,@RequestSupplierIdentificationID);
    END
END
GO
