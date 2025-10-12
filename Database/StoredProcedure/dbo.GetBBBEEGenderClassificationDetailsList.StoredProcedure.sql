USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBBBEEGenderClassificationDetailsList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[GetBBBEEGenderClassificationDetailsList]
(
    @RequestSupplierIdentificationID Int,
	@MasterSupplierIdentificationID Int    
)
AS
BEGIN
	SET NOCOUNT ON;

	CREATE TABLE #BBBEEGenderClassificationDetailsList
	(
		[MasterBBBEEGenderClassificationID] INT NULL,
		[MasterBBBEEDetailsID] INT NULL,
		[RequestBBBEEGenderClassificationID] INT NULL,
		[RequestBBBEEDetailsID] INT NULL,
		[GenderID] INT NULL,
		[GenderName] VARCHAR(50) NULL,
		[EthnicGroupID] INT NULL,
		[EthnicGroupName] VARCHAR(50) NULL,
		[Value] INT NULL,
		[Percentage] NUMERIC(18,2) NULL
	)

	   --Insert requests
	   INSERT INTO #BBBEEGenderClassificationDetailsList
	   SELECT 
		  rbgcd.MasterBBBEEGenderClassificationID [MasterBBBEEGenderClassificationID],
		  0 [MasterBBBEEDetailsID],
		  rbgcd.RequestBBBEEGenderClassificationID [RequestBBBEEGenderClassificationID],
		  rb.RequestBBBEEDetailsID [RequestBBBEEDetailsID],
		  rbgcd.GenderID [GenderID],
		  mg.Name [GenderName],
		  rbgcd.EthnicGroupID [EthnicGroupID],
		  meg.Name [EthnicGroupName],
		  rbgcd.Value [Value],
		  rbgcd.Percentage [Percentage]
	   FROM dbo.RequestSupplierIdentification rsi WITH(NOLOCK)
		  INNER JOIN dbo.LinkRequestSupplierBBBEEDetails lrsb WITH(NOLOCK) ON lrsb.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
		  INNER JOIN dbo.RequestBBBEEDetails rb WITH(NOLOCK) ON rb.RequestBBBEEDetailsID = lrsb.RequestBBBEEDetailsID
		  INNER JOIN dbo.RequestBBBEEGenderClassificationDetails rbgcd WITH(NOLOCK) ON rbgcd.RequestBBBEEDetailsID = rb.RequestBBBEEDetailsID
		  INNER JOIN [dbo].[MDGender] mg WITH(NOLOCK) ON rbgcd.GenderID = mg.GenderID
		  INNER JOIN [dbo].[MDEthnicGroup] meg WITH(NOLOCK) ON rbgcd.EthnicGroupID = meg.EthnicGroupID
	   WHERE 
		  (rsi.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)

	   --Insert masters
	   INSERT INTO #BBBEEGenderClassificationDetailsList
	   SELECT 
		  mbgcd.MasterBBBEEGenderClassificationID [MasterBBBEEGenderClassificationID],
		  MBD.MasterBBBEEDetailsID [MasterBBBEEDetailsID],
		  0 [RequestBBBEEGenderClassificationID],
		  0 [RequestBBBEEDetailsID],
		  mbgcd.GenderID [GenderID],
		  mg.Name [GenderName],
		  mbgcd.EthnicGroupID [EthnicGroupID],
		  meg.Name [EthnicGroupName],
		  mbgcd.Value [Value],
		  mbgcd.Percentage [Percentage]
	   FROM dbo.MasterSupplierIdentification msi WITH(NOLOCK)
		  INNER JOIN dbo.LinkMasterSupplierBBBEEDetails lrsb WITH(NOLOCK) ON lrsb.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		  INNER JOIN dbo.MasterBBBEEDetails MBD WITH(NOLOCK) ON MBD.MasterBBBEEDetailsID = lrsb.MasterBBBEEDetailsID
		  INNER JOIN dbo.MasterBBBEEGenderClassificationDetails mbgcd WITH(NOLOCK) ON mbgcd.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
		  INNER JOIN [dbo].[MDGender] mg WITH(NOLOCK) ON mbgcd.GenderID = mg.GenderID
		  INNER JOIN [dbo].[MDEthnicGroup] meg WITH(NOLOCK) ON mbgcd.EthnicGroupID = meg.EthnicGroupID
	   WHERE 
		  (msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
		  AND mbgcd.[MasterBBBEEGenderClassificationID] NOT IN (SELECT [MasterBBBEEGenderClassificationID] FROM #BBBEEGenderClassificationDetailsList)

	   --SELECT output
	   SELECT * FROM #BBBEEGenderClassificationDetailsList

	   DROP TABLE #BBBEEGenderClassificationDetailsList
END


GO
