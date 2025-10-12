USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetTopTenCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number of BBBEE suppliers that are black owned 
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetTopTenCommodities]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT TOP 10
	 b.FamilyName, 
	 count(b.FamilyName) AS 'Number'
FROM 
	MasterCommodityGroupItem a
	INNER JOIN vFTSMDCommodityXML b 
		ON a.CommodityID = b.CommodityID
GROUP BY 
	b.FamilyName
ORDER BY 
	count(b.FamilyName) DESC
END
GO
