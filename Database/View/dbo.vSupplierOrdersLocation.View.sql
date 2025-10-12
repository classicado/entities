USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierOrdersLocation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO






create VIEW [dbo].[vSupplierOrdersLocation]
AS

SELECT [MasterSupplierOrderID]
      ,mo.[MasterSupplierIdentificationID]
      ,mo.[SupplierNumber]
      ,[OrderNumber]
      ,[OrderStatusID]
      ,[EnquiryName]
      ,[EnquiryTelephone]
      ,[DeliveryDecription]
      ,[DeliveryAddressStreet]
      ,[DeliveryAddressSuburb]
      ,[DeliveryAddressCity]
      ,[DeliveryAddressProvince]
      ,[DeliveryAddressCountry]
      ,[DeliveryAddressPostalCode]
      ,[OrderDate]
      ,[ExpectedDeliveryDate]
      ,[TotalOrderAmount]
      ,mo.[CreatedDate]
      ,[EditedDated]
      ,[SourceSystemID]
      ,[BusinessKey]
	  ,mdg.Name [Organ of State]
	  ,msd.LegalName [Supplier Legal Name]
	  ,msi.SupplierNumber + ' - ' + msd.LegalName [Supplier Number and Name]
	  ,MasterAddressSub.Province
	  , MasterAddressSub.Country
	  ,MasterAddressSub.City
	  ,'pretoria, gauteng, south africa' [Location]
	  --,MasterAddressSub.Country + ', ' + MasterAddressSub.Province [Location]
  FROM [dbo].[MasterSupplierOrders] mo
  left join MDGovernmentType mdg on mdg.GovernmentTypeID=mo.GovernmentTypeID
  left join MasterSupplierIdentification msi on msi.SupplierNumber=mo.SupplierNumber
  left join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
  
	  outer apply
  (
	select top 1 
		mdc.Name [Country]
		,mdp.Name [Province]
		,mdci.Name [City]
		,mds.Name [Suburb]
	from LinkMasterSupplierAddress la
	inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
	inner join MDProvince mdp on mdp.ProvinceID=ma.ProvinceID
	inner join MDCountry mdc on mdc.CountryID=ma.CountryID
	inner join MDDistrict mdd on mdd.DistrictID=ma.DistrictID
	inner join MDCity mdci on mdci.CityID=ma.CityID
	inner join MDSuburb mds on mds.SuburbID=ma.SuburbID
	where ma.IsPreferred=1 and la.MasterSupplierID=msi.MasterSupplierIdentificationID
  ) MasterAddressSub

GO
