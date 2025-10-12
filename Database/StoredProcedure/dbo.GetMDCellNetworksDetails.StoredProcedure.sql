USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCellNetworksDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDCellNetworks
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCellNetworksDetails] @NetworkID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [NetworkID]
        ,[Description]
        ,[NetworkCode]
        ,[EventCode]
        ,[CountryID]
    FROM
        [dbo].[MDCellNetworks] WITH (NOLOCK)
    WHERE
        [NetworkID] = @NetworkID;
END

GO
