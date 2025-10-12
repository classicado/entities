USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetComplianceHistoryReportSections]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: <Create Date,,>
-- Description:	\
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetComplianceHistoryReportSections]
AS
BEGIN

	-- CREATE TEMP TABLE 
	Create Table #Sections (
		SectionName varchar(50),
		SectionValue varchar(50),
	);

	insert into #Sections (SectionName, SectionValue)
	values ('Address information','Address')
	insert into #Sections (SectionName, SectionValue)
	values ('Bank account information','Bank')
	insert into #Sections (SectionName, SectionValue)
	values ('Tax compliance information','Tax')
	insert into #Sections (SectionName, SectionValue)
	values ('Accreditation information','Accreditation')
	insert into #Sections (SectionName, SectionValue)
	values ('Directors/Members/Owners information','DMO')

	select SectionName,
		   SectionValue	
	from #Sections order by SectionName

	-- DROP TEMP TABLE
	IF OBJECT_ID('tempdb..#MyTempTable') IS NOT NULL DROP TABLE #MyTempTable

END
GO
