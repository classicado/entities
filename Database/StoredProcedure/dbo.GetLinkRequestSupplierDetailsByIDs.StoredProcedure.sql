USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierDetailsByIDs]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Martin Moonsamy
-- Create date: 29/01/2020
-- Description:	Selects the details for the specifiedLinkRequestSupplier RequestID and RequestSupplierIdentificationID
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierDetailsByIDs]
     @RequestID INT = 0
    ,@RequestSupplierIdentificationID INT = 0
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [RequestID]
           ,[RequestSupplierIdentificationID]
        FROM
            [dbo].[LinkRequestSupplier] WITH (NOLOCK)
        WHERE
            [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
    END

	
GO
