USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierTax]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierTax
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierTax]
    @MasterTaxID INT
   ,@MasterSupplierID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
		IF NOT EXISTS (SELECT 1 FROM [LinkMasterSupplierTax] WITH(NOLOCK) WHERE [MasterTaxID] = @MasterTaxID AND [MasterSupplierID] = @MasterSupplierID )
        BEGIN
            INSERT INTO [dbo].[LinkMasterSupplierTax]
				([MasterTaxID]
				,[MasterSupplierID])
            VALUES
				(@MasterTaxID
				,@MasterSupplierID);
        END
END

GO
