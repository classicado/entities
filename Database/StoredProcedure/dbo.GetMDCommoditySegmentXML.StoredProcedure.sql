USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCommoditySegmentXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDCommoditySegmentXML]
-- Create xml of MDCommoditySegment
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCommoditySegmentXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDCommoditySegment
	FOR XML PATH('MDCommoditySegment'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
