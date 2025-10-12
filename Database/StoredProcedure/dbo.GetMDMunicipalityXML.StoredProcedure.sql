USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDMunicipalityXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDMunicipalityXML]
-- Create xml of MDMunicipality
-- =============================================
CREATE PROCEDURE [dbo].[GetMDMunicipalityXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDMunicipality
	FOR XML PATH('MDMunicipality'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
