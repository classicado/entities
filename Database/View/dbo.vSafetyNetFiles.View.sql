USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSafetyNetFiles]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-04-25
-- Description:	View of SAFETYNET FILES FOR BI
-- =============================================

CREATE VIEW [dbo].[vSafetyNetFiles]
AS
	SELECT        
		SN.LogID
		,SN.BatchNumber
		,SN.BatchDate
		,SN.RecordCount
		,SN.FileName
		,SN.UploadDownload
		,SN.IsComplete
		,SN.Message 
		,cast(SN.BatchDate as date) [Date]
		from SafetyNetLogBatch SN



GO
