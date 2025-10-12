USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCellNetworkNumberPrefixDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDCellNetworkNumberPrefix
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCellNetworkNumberPrefixDetails] @NumberPrefixID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [NumberPrefixID]
        ,[NetworkID]
        ,[Prefix]
    FROM
        [dbo].[MDCellNetworkNumberPrefix] WITH (NOLOCK)
    WHERE
        [NumberPrefixID] = @NumberPrefixID;
END

GO
