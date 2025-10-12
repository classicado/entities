USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetLeastTopTencommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 20 February 2017
-- Description:	This query returns least top ten commodities
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetLeastTopTencommodities] 	
AS
BEGIN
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
	count(b.FamilyName) ASC
END

GO
