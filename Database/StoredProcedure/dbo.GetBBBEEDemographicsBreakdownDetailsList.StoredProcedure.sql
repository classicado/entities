USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBBBEEDemographicsBreakdownDetailsList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[GetBBBEEDemographicsBreakdownDetailsList](@RequestSupplierIdentificationID INT,
                                                                 @MasterSupplierIdentificationID  INT,
                                                                 @RequestBBBEEDetailsID           INT,
                                                                 @MasterBBBEEDetailsID            INT)
AS
     BEGIN
         SET NOCOUNT ON;
         CREATE TABLE #BBBEEDemographicsBreakDownList
         ([MasterBBBEEGenderClassificationID]   INT NULL,
          [MasterBBBEEDemographicsBreakdownID]  INT NULL,
          [MasterBBBEEDetailsID]                INT NULL,
          [RequestBBBEEGenderClassificationID]  INT NULL,
          [RequestBBBEEDemographicsBreakdownID] INT NULL,
          [RequestBBBEEDetailsID]               INT NULL,
          [DemographicsID]                      INT NULL,
          [DemographicsName]                    VARCHAR(50) NULL,
          [RaceValue]                           INT NULL,
          [RacePercentage]                      NUMERIC(18, 2) NULL,
          [Value]                               INT NULL,
          [Percentage]                          NUMERIC(18, 2) NULL
         );
         --Insert requests
         INSERT INTO #BBBEEDemographicsBreakDownList
                SELECT 0 [MasterBBBEEGenderClassificationID],
                       rbdbd.MasterBBBEEDemographicsBreakdownID [MasterBBBEEDemographicsBreakdownID],
                       0 [MasterBBBEEDetailsID],
                       rbdbd.RequestBBBEEGenderClassificationID [RequestBBBEEGenderClassificationID],
                       rbdbd.RequestBBBEEDemographicsBreakdownID [RequestBBBEEDemographicsBreakdownID],
                       rb.RequestBBBEEDetailsID [RequestBBBEEDetailsID],
                       rbdbd.DemographicsID [DemographicsID],
                       md.Name [DemographicsName],
                       rbgcd.Value [RaceValue],
                       rbgcd.Percentage [RacePercentage],
                       rbdbd.Value [Value],
                       rbdbd.Percentage [Percentage]
                FROM dbo.RequestSupplierIdentification rsi WITH (NOLOCK)
                     INNER JOIN dbo.LinkRequestSupplierBBBEEDetails lrsb WITH (NOLOCK) ON lrsb.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
                     INNER JOIN dbo.RequestBBBEEDetails rb WITH (NOLOCK) ON rb.RequestBBBEEDetailsID = lrsb.RequestBBBEEDetailsID
                     INNER JOIN dbo.RequestBBBEEGenderClassificationDetails rbgcd WITH (NOLOCK) ON rbgcd.RequestBBBEEDetailsID = rb.RequestBBBEEDetailsID
                     INNER JOIN dbo.RequestBBBEEDemographicsBreakdownDetails rbdbd WITH (NOLOCK) ON rbdbd.RequestBBBEEGenderClassificationID = rbgcd.RequestBBBEEGenderClassificationID
                     INNER JOIN [dbo].[MDDemographics] md WITH (NOLOCK) ON rbdbd.DemographicsID = md.DemographicsID
                WHERE(rsi.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0);
    
         --Insert masters
         INSERT INTO #BBBEEDemographicsBreakDownList
                SELECT mbdbd.MasterBBBEEGenderClassificationID [MasterBBBEEGenderClassificationID],
                       mbdbd.MasterBBBEEDemographicsBreakdownID [MasterBBBEEDemographicsBreakdownID],
                       mb.MasterBBBEEDetailsID [MasterBBBEEDetailsID],
                       0 [RequestBBBEEGenderClassificationID],
                       0 [RequestBBBEEDemographicsBreakdownID],
                       0 [RequestBBBEEDetailsID],
                       mbdbd.DemographicsID [DemographicsID],
                       md.Name [DemographicsName],
                       mbgcd.Value [RaceValue],
                       mbgcd.Percentage [RacePercentage],
                       mbdbd.Value [Value],
                       mbdbd.Percentage [Percentage]
                FROM dbo.MasterSupplierIdentification msi WITH (NOLOCK)
                     INNER JOIN dbo.LinkMasterSupplierBBBEEDetails lmsb WITH (NOLOCK) ON lmsb.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                     INNER JOIN dbo.MasterBBBEEDetails mb WITH (NOLOCK) ON mb.MasterBBBEEDetailsID = lmsb.MasterBBBEEDetailsID
                     INNER JOIN dbo.MasterBBBEEGenderClassificationDetails mbgcd WITH (NOLOCK) ON mbgcd.MasterBBBEEDetailsID = mb.MasterBBBEEDetailsID
                     INNER JOIN dbo.MasterBBBEEDemographicsBreakdownDetails mbdbd WITH (NOLOCK) ON mbdbd.MasterBBBEEGenderClassificationID = mbgcd.MasterBBBEEGenderClassificationID
                     INNER JOIN [dbo].[MDDemographics] md WITH (NOLOCK) ON mbdbd.DemographicsID = md.DemographicsID
                WHERE(msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                      AND @MasterSupplierIdentificationID > 0)
                     AND mbdbd.[MasterBBBEEDemographicsBreakdownID] NOT IN ( SELECT [MasterBBBEEDemographicsBreakdownID] FROM #BBBEEDemographicsBreakDownList );
         SELECT *
         FROM #BBBEEDemographicsBreakDownList;
         DROP TABLE #BBBEEDemographicsBreakDownList;
     END;
GO
