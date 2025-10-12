USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentTypeXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDGovernmentTypeXML]
-- Create xml of MDGovernmentType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentTypeXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDGovernmentType
	FOR XML PATH('MDGovernmentType'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
