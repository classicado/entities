USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSStartIndexPopulation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Jacob Teunissen
-- 13 Apr 2016
-- Start population of FTS search indexes that are set to manual
-- =============================================
CREATE PROCEDURE [dbo].[FTSStartIndexPopulation]
AS
BEGIN
	ALTER FULLTEXT INDEX ON [dbo].[vFTSAddress] START UPDATE POPULATION;

	ALTER FULLTEXT INDEX ON [dbo].[vFTSCommodity] START UPDATE POPULATION;
	
	ALTER FULLTEXT INDEX ON [dbo].[vFTSLocation] START UPDATE POPULATION;
	
	ALTER FULLTEXT INDEX ON [dbo].[vFTSMDCommodity] START UPDATE POPULATION;
	
	ALTER FULLTEXT INDEX ON [dbo].[vFTSMDLocality] START UPDATE POPULATION;
END

GO
