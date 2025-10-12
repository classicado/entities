USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreferredCommunicationMethodXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDPreferredCommunicationMethodXML]
-- Create xml of MDPreferredCommunicationMethod
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreferredCommunicationMethodXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDPreferredCommunicationMethod
	FOR XML PATH('MDPreferredCommunicationMethod'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
