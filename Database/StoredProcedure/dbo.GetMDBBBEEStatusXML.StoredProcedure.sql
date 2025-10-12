USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEStatusXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDBBBEEStatusXML]
-- Create xml of [GetMDBBBEEStatusXML]
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEStatusXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDBBBEEStatus
	FOR XML PATH('MDBBBEEStatus'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
