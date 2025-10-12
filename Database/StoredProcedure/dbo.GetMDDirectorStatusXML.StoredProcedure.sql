USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorStatusXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDDirectorStatusXML]
-- Create xml of MDDirectorStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorStatusXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDDirectorStatus
	FOR XML PATH('MDDirectorStatus'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
