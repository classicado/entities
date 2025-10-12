USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDSuppliersStats]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
--EXEC [RPTCSDSuppliersStats]
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDSuppliersStats]
	
AS
	BEGIN

					SET transaction isolation level read uncommitted;

	
		With  CTEPilot AS
		(

		select      B.MasterSupplierIdentificationID,B.ProvinceID, ProvincE
		from (
				SELECT        distinct MASTERSUPPLIERIDENTIFICATION.MasterSupplierIdentificationID
									  ,dbo.MasterAddress.ProvinceID
									  ,dbo.MDProvince.Name AS Province,
									  MASTERSUPPLIERIDENTIFICATION.IsActive

					FROM            MASTERSUPPLIERIDENTIFICATION 
					INNER JOIN dbo.LinkMasterSupplierAddress 
							ON dbo.LinkMasterSupplierAddress.MasterSupplierID=MASTERSUPPLIERIDENTIFICATION.MasterSupplierIdentificationID
							AND MASTERSUPPLIERIDENTIFICATION.IsActive =1
					inner JOIN dbo.MasterAddress 
							ON dbo.LinkMasterSupplierAddress.MasterAddressID = dbo.MasterAddress.MasterAddressID
						AND dbo.MasterAddress.IsPreferred =1
					LEFT JOIN dbo.MDProvince 
							ON dbo.MasterAddress.ProvinceID = dbo.MDProvince.ProvinceID
							
				) B
		WHERE  B.ISACTIVE = 1 

		)
		,CTEPILOTS AS
		(
		
		 SELECT MasterSupplierIdentificationID,ProvinceID, ProvincE
		 FROM CTEPilot

		 UNION

		 SELECT        distinct MASTERSUPPLIERIDENTIFICATION.MasterSupplierIdentificationID
									  ,dbo.MasterAddress.ProvinceID
									  ,dbo.MDProvince.Name AS Province
					FROM            MASTERSUPPLIERIDENTIFICATION 
					INNER JOIN dbo.LinkMasterSupplierAddress 
							ON dbo.LinkMasterSupplierAddress.MasterSupplierID=MASTERSUPPLIERIDENTIFICATION.MasterSupplierIdentificationID
							AND MASTERSUPPLIERIDENTIFICATION.IsActive =1
					inner JOIN dbo.MasterAddress 
							ON dbo.LinkMasterSupplierAddress.MasterAddressID = dbo.MasterAddress.MasterAddressID
					INNER JOIN dbo.MDProvince 
							ON dbo.MasterAddress.ProvinceID = dbo.MDProvince.ProvinceID
							AND MASTERSUPPLIERIDENTIFICATION.MasterSupplierIdentificationID NOT IN (SELECT MasterSupplierIdentificationID FROM CTEPilot )

		)

		, CALC  AS 
		(

		SELECT   COUNT(MasterSupplierIdentificationID) AS [Suppliers]
				,[Supplier Registered] = (SELECT COUNT(1) FROM CTEPILOTS)
				,ProvinceID, province
		 FROM CTEPILOTS
		     GROUP BY   ProvinceID,province
		 )

		 SELECT  provinceid
		 ,CASE WHEN Province IS NULL THEN'Foreign Supplier' ELSE Province END AS Province
		 ,[Suppliers]
		 ,[Supplier Registered]
		 ,CONVERT(varchar, CONVERT(decimal(18,2)
		 ,100.0 *(CAST([Suppliers] AS NUMERIC(18,0))/CAST([Supplier Registered] AS NUMERIC(18,0)))))+ '%' AS Percentage
		 ,SumSuppliers= (SELECT COUNT(1) FROM CTEPilot)
		 FROM CALC
		    GROUP BY   ProvinceID,PROVINCE,[Suppliers],[Supplier Registered]
			ORDER BY ProvinceID DESC;




    END
GO
