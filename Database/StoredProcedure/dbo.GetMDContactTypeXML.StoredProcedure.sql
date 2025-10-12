USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDContactTypeXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDContactTypeXML]
-- Create xml of MDContactType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDContactTypeXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDContactType
	FOR XML PATH('MDContactType'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
