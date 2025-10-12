USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDTaxClearanceExemptionReasonXML]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 02 June 2016
-- Description:	exec [dbo].[GetMDTaxClearanceExemptionReasonXML]
-- Create xml of MDTaxClearanceExemptionReason
-- =============================================
CREATE PROCEDURE [dbo].[GetMDTaxClearanceExemptionReasonXML]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select * from MDTaxClearanceExemptionReason
	FOR XML PATH('MDTaxClearanceExemptionReason'), ROOT('CSDMasterData'), ELEMENTS XSINIL, TYPE

END
GO
