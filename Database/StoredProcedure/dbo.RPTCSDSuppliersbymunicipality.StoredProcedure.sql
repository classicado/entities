USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDSuppliersbymunicipality]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDSuppliersbymunicipality]
@Province INT


AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		IF OBJECT_ID('tempdb..#KZNSuppliers') IS NOT NULL
			DROP TABLE #KZNSuppliers   
		IF OBJECT_ID('tempdb..#KZNSuppliersDist') IS NOT NULL
			DROP TABLE #KZNSuppliersDist

		select distinct d.name as Province,e.name as District, f.name as Municipality, a.SupplierNumber,msd.legalname,c.AddressLine1,c.AddressLine2,c.IsPreferred
		into #KZNSuppliers
		from MasterSupplierIdentification a
		inner join LinkMasterSupplierAddress b
		on a.MasterSupplierIdentificationID = b.MasterSupplierID
		inner join MasterSupplierDetail msd
		on msd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
		inner join MasterAddress c
		on b.MasterAddressID = c.MasterAddressID
		INNER JOIN MDProvince d
		on d.ProvinceID = c.ProvinceID
		and d.ProvinceID = @Province
		inner join MDDistrict e
		on e.DistrictID = c.DistrictID
		inner join MDMunicipality f
		on f.MunicipalityID = c.MunicipalityID
		group by d.name,e.name, f.name,a.SupplierNumber,c.AddressLine1,c.AddressLine2,c.IsPreferred,msd.legalname
		order by a.SupplierNumber


		select distinct  Province,District, Municipality, suppliernumber,IsPreferred,legalname
		into #KZNSuppliersDist
		from #KZNSuppliers
		where  IsPreferred = 1

		select distinct Province,District, Municipality ,count(distinct SupplierNumber) [Number of Suppliers]
		from #KZNSuppliersDist
		group by Province,District, Municipality
		order by District, Municipality



		IF OBJECT_ID('tempdb..#KZNSuppliers') IS NOT NULL
			DROP TABLE #KZNSuppliers   
		IF OBJECT_ID('tempdb..#KZNSuppliersDist') IS NOT NULL
			DROP TABLE #KZNSuppliersDist



	END
GO
