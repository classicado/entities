USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBBBEEDemographicsBreakdownDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[GetBBBEEDemographicsBreakdownDetails]
(
    @RequestBBBEEDemographicsBreakdownID Int,
    @MasterBBBEEDemographicsBreakdownID Int    
)
AS
BEGIN
	SET NOCOUNT ON;

	CREATE TABLE #BBBEEDemographicsBreakDownDetails
	(
		[MasterBBBEEDemographicsBreakdownID] INT NULL,
		[RequestBBBEEDemographicsBreakdownID] INT NULL,
		[MasterBBBEEDetailsID] INT NULL,
		[RequestBBBEEDetailsID] INT NULL,
		[MasterBBBEEGenderClassificationID] INT NULL,
		[RequestBBBEEGenderClassificationID] INT NULL,
		[DemographicsID] INT NULL,
		[DemographicsName] VARCHAR(50) NULL,
		[Value] INT NULL,
		[Percentage] NUMERIC(18,2) NULL
	)

	   --Insert requests
	   INSERT INTO #BBBEEDemographicsBreakDownDetails
	   SELECT 
		  0 [MasterBBBEEDemographicsBreakdownID],
		  rbdbd.RequestBBBEEDemographicsBreakdownID [RequestBBBEEDemographicsBreakdownID],
		  0 [MasterBBBEEDetailsID],
		  rb.RequestBBBEEDetailsID [RequestBBBEEDetailsID],
		  0 [MasterBBBEEGenderClassificationID],
		  rbdbd.RequestBBBEEGenderClassificationID [RequestBBBEEGenderClassificationID],
		  rbdbd.DemographicsID [DemographicsID],
		  md.Name [DemographicsName],
		  rbdbd.Value [Value],
		  rbdbd.Percentage [Percentage]
	   FROM dbo.RequestSupplierIdentification rsi WITH(NOLOCK)
		  INNER JOIN dbo.LinkRequestSupplierBBBEEDetails lrsb WITH(NOLOCK) ON lrsb.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
		  INNER JOIN dbo.RequestBBBEEDetails rb WITH(NOLOCK) ON rb.RequestBBBEEDetailsID = lrsb.RequestBBBEEDetailsID
		  INNER JOIN dbo.RequestBBBEEGenderClassificationDetails rbgcd WITH(NOLOCK) ON rbgcd.RequestBBBEEDetailsID = rb.RequestBBBEEDetailsID
		  INNER JOIN dbo.RequestBBBEEDemographicsBreakdownDetails rbdbd WITH(NOLOCK) ON rbdbd.RequestBBBEEGenderClassificationID = rbgcd.RequestBBBEEGenderClassificationID
		  INNER JOIN [dbo].[MDDemographics] md WITH(NOLOCK) ON rbdbd.DemographicsID = md.DemographicsID
	   WHERE 
		  (rbdbd.RequestBBBEEDemographicsBreakdownID = @RequestBBBEEDemographicsBreakdownID AND @RequestBBBEEDemographicsBreakdownID > 0)

	   --Insert masters
	   INSERT INTO #BBBEEDemographicsBreakDownDetails
	   SELECT 
		  mbdbd.MasterBBBEEDemographicsBreakdownID [MasterBBBEEDemographicsBreakdownID],
		  0 [RequestBBBEEDemographicsBreakdownID],
		  mb.MasterBBBEEDetailsID [MasterBBBEEDetailsID],
		  0 [RequestBBBEEDetailsID],
		  mbdbd.MasterBBBEEGenderClassificationID [MasterBBBEEGenderClassificationID],
		  0 [RequestBBBEEGenderClassificationID],
		  mbdbd.DemographicsID [DemographicsID],
		  md.Name [DemographicsName],
		  mbdbd.Value [Value],
		  mbdbd.Percentage [Percentage]
	   FROM dbo.MasterSupplierIdentification msi WITH(NOLOCK)
		  INNER JOIN dbo.LinkMasterSupplierBBBEEDetails lmsb WITH(NOLOCK) ON lmsb.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		  INNER JOIN dbo.MasterBBBEEDetails mb WITH(NOLOCK) ON mb.MasterBBBEEDetailsID = lmsb.MasterBBBEEDetailsID
		  INNER JOIN dbo.MasterBBBEEGenderClassificationDetails mbgcd WITH(NOLOCK) ON mbgcd.MasterBBBEEDetailsID = mb.MasterBBBEEDetailsID
		  INNER JOIN dbo.MasterBBBEEDemographicsBreakdownDetails mbdbd WITH(NOLOCK) ON mbdbd.MasterBBBEEGenderClassificationID = mbgcd.MasterBBBEEGenderClassificationID
		  INNER JOIN [dbo].[MDDemographics] md WITH(NOLOCK) ON mbdbd.DemographicsID = md.DemographicsID
	   WHERE 
		  (mbdbd.MasterBBBEEDemographicsBreakdownID = @MasterBBBEEDemographicsBreakdownID AND @MasterBBBEEDemographicsBreakdownID > 0)
		  AND mbdbd.[MasterBBBEEDemographicsBreakdownID] NOT IN (SELECT [MasterBBBEEDemographicsBreakdownID] FROM #BBBEEDemographicsBreakDownDetails)

	   --SELECT output
	   SELECT * FROM #BBBEEDemographicsBreakDownDetails

	   DROP TABLE #BBBEEDemographicsBreakDownDetails
END


GO
