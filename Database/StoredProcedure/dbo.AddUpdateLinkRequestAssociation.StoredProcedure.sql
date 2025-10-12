USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestAssociation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Stored Procedure

-- =============================================
-- Author:		Rory McCrindle
-- Create date:
-- Description:	Inserts or updates a LinkRequestAssociation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestAssociation]
    @RequestAssociationID INT
   ,@RequestDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestAssociation] WITH(NOLOCK) WHERE RequestAssociationID = @RequestAssociationID AND [RequestDetailID] = @RequestDetailID)
        BEGIN
            INSERT INTO [dbo].[LinkRequestAssociation]
				([RequestDetailID]
				,[RequestAssociationID])

            VALUES
				(@RequestDetailID
				,@RequestAssociationID);
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[LinkRequestAssociation]
            SET
                 [RequestAssociationID] = @RequestAssociationID
                ,[RequestDetailID] = @RequestDetailID
            WHERE
                [RequestAssociationID] = @RequestAssociationID AND
                [RequestDetailID] = @RequestDetailID;
        END
END

GO
