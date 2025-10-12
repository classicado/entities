USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetMasterAddress]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Inserts a MasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetMasterAddress] --[dbo].[RPTGetMasterAddress] 'MAAA0003478', '2024/08/21'
(
	@SupplierNumber VARCHAR(60)
	,@EffectiveDate DATETIME
)
AS
BEGIN
	SET NOCOUNT ON;

	    DECLARE @MasterSupplierIdentificationID INT
		SELECT TOP 1 
			@MasterSupplierIdentificationID = MasterSupplierIdentificationID
		FROM 
			MasterSupplierIdentification  WITH (NOLOCK)
		WHERE 
			SupplierNumber = @SupplierNumber


   --      update R
		 --set R.MasterAddressID = lms.MasterAddressID
		 ----(   select top 1  rr.MasterAddressID
			----							from LinkMasterSupplierAddress rr 
			----							where rr.MasterSupplierID  = @MasterSupplierIdentificationID
			----							and rr.MasterSupplierID not in (select R.MasterAddressID from RequestAddress R WITH (NOLOCK)
			----															 inner join LinkRequestSupplierAddress l WITH (NOLOCK) on R.RequestAddressID = l.RequestAddressID
			----															 inner join RequestSupplierIdentification msd WITH (NOLOCK) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
			----															 where SupplierNumber = @SupplierNumber)
			----						 ORDER BY rr.MasterAddressID desc)
   --      from RequestAddress R WITH (NOLOCK)
		 --inner join LinkRequestSupplierAddress l WITH (NOLOCK) on R.RequestAddressID = l.RequestAddressID
		 --inner join RequestSupplierIdentification msd WITH (NOLOCK) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
		 --inner join MasterSupplierIdentification msi WITH (NOLOCK) on msi.SupplierNumber = msd.SupplierNumber
		 --inner join LinkMasterSupplierAddress lms WITH (NOLOCK) on lms.MasterSupplierID = msi.MasterSupplierIdentificationID
		 --where msd.SupplierNumber = @SupplierNumber
		 --and R.MasterAddressID = 0
		 --and msd.SubmitDate <> '1900-01-01 00:00:00.000'
		 --and lms.MasterAddressID not in (select R.MasterAddressID from RequestAddress R WITH (NOLOCK)
			--					inner join LinkRequestSupplierAddress l WITH (NOLOCK) on R.RequestAddressID = l.RequestAddressID
			--					inner join RequestSupplierIdentification msd WITH (NOLOCK) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
			--					where SupplierNumber = @SupplierNumber)		 


	-----------------Update address number--------

DECLARE @SupplierAddresses TABLE
(
    MasterAddressId int,
    IsPreferredAddress varchar(10) null, 
    AddressType varchar(100) null,
    AddressLine varchar(500) null,
	Country varchar(300) null, 
    Province varchar(200) null,
    District varchar(200) null,
	Municipality varchar(300) null, 
    Suburb varchar(200) null,
    City varchar(200) null,
    WardID Varchar (25)null,
    PostalCode varchar(200) null,
	EditUser varchar(300) null, 
    EditDate datetime null,
    AddressNumber varchar(50) null,
    Status varchar(50) null
)

	--------------------
		insert into @SupplierAddresses(
		MasterAddressId,
		IsPreferredAddress,AddressType,AddressLine,Country,Province,District,Municipality,Suburb,City,WardID,PostalCode,
		EditUser, EditDate,AddressNumber, [Status])
		SElect
			(CASE WHEN R.MasterAddressID IS NULL THEN R.RequestAddressID 
				 when R.MasterAddressID = 0 THEN R.RequestAddressID 
			     ELSE R.MasterAddressID END),
			(Case when  R.[IsPreferred]  = 1
				then 'Yes'
				Else 'No' END) as [IsPreferredAddress],
			(select top 1 [Name] from MDAddressType a where a.AddressTypeID = r.AddressTypeID) as AddressType,
			R.AddressLine1 +', '+ R.AddressLine2 as AddressLine,
			(select top 1 [Name] from MDCountry b where b.CountryID = R.CountryID ) as Country ,
			(select top 1 [Name] from MDProvince p where ProvinceID = R.ProvinceID) as Province,
			(select top 1 [Name] from MDDistrict p where p.DistrictID = R.DistrictID) as District,
			(select top 1 [Name] from MDMunicipality p where p.MunicipalityID = R.MunicipalityID) as Municipality,
			(select top 1 [Name] from MDSuburb p where p.SuburbID = R.SuburbID) as Suburb,
			(select top 1 [Name] from MDCity p where p.CityID = R.City) as City,
			(select top 1 w.code from MDWard w where WardID = R.WardId), 
			R.PostalCode,
			(select top 1 Email from ContactDetails p where UserID = (Case when R.EditUserID IS NOT NULL and R.EditUserID > 0 then R.EditUserID 
																		ELSE R.CreatedUserID END)) as EditUser,
			(case when R.EditDate Is not null then R.EditDate
				else R.CreatedDate end) as EditDate,
			'',			
			(Case when 	R.IsActive = 1
				then 'Active'
				Else 'Inactive' END) as [Status]
	FROM 
         RequestAddress R with (nolock)
		 inner join LinkRequestSupplierAddress l with (nolock) on R.RequestAddressID = l.RequestAddressID
		 inner join RequestSupplierIdentification msd with (nolock) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
		 where SupplierNumber = @SupplierNumber
		 AND R.MasterAddressID > 0
    union
		SElect
			(CASE WHEN R.MasterAddressID IS NULL THEN R.RequestAddressID 
				 when R.MasterAddressID = 0 THEN R.RequestAddressID 
			     ELSE R.MasterAddressID END),
			(Case when 	R.[IsPreferred] = 1
				then 'Yes'
				Else 'No' END) as [IsPreferredAddress],
			(select top 1 [Name] from MDAddressType a where a.AddressTypeID = r.AddressTypeID) as AddressType,
			R.AddressLine1 +', '+ R.AddressLine2 as AddressLine,
			(select top 1 [Name] from MDCountry b where b.CountryID = R.CountryID ) as Country ,
			(select top 1 [Name] from MDProvince p where ProvinceID = R.ProvinceID) as Province,
			(select top 1 [Name] from MDDistrict p where p.DistrictID = R.DistrictID) as District,
			(select top 1 [Name] from MDMunicipality p where p.MunicipalityID = R.MunicipalityID) as Municipality,
			(select top 1 [Name] from MDSuburb p where p.SuburbID = R.SuburbID) as Suburb,
			(select top 1 [Name] from MDCity p where p.CityID = R.City) as City,
			(select top 1 w.code from MDWard w where WardID = R.WardId), 
			R.PostalCode,
			(select top 1 Email from ContactDetails p where UserID = (Case when R.EditUserID IS NOT NULL and R.EditUserID > 0 then EditUserID 
																		ELSE R.CreatedUserID END)) as EditUser,
			(case when R.EditDate Is not null then R.EditDate
				else R.CreatedDate end) as EditDate,
			'',			
			(Case when 	R.IsActive = 1
				then 'Active'
				Else 'Inactive' END) as [Status]
	FROM 
         RequestAddress R with (nolock)
		 inner join LinkRequestSupplierAddress l with (nolock) on R.RequestAddressID = l.RequestAddressID
		 inner join RequestSupplierIdentification msd with (nolock) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
		 where SupplierNumber = @SupplierNumber
		 AND R.MasterAddressID = 0
		 --and (		SElect count(R.MasterAddressID)
			--		FROM 
			--			 RequestAddress R with (nolock)
			--			 inner join LinkRequestSupplierAddress l with (nolock) on R.RequestAddressID = l.RequestAddressID
			--			 inner join RequestSupplierIdentification msd with (nolock) on msd.RequestSupplierIdentificationID = l.RequestSupplierIdentificationID
			--			 where SupplierNumber = @SupplierNumber
			--			 AND R.MasterAddressID > 0) <= 0

	DECLARE @RowID INT = 1;
	DECLARE @RowCnt BIGINT = 0
	select @RowCnt = Count(distinct MasterAddressid) 
	from  @SupplierAddresses

	IF OBJECT_ID('tempdb..#MasterAddressIds') IS NOT NULL DROP TABLE #MasterAddressIds
    
	select distinct MasterAddressId, ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID
	INTO #MasterAddressIds
	from  @SupplierAddresses
	group by MasterAddressId
	order by MasterAddressId desc

	WHILE @RowID <= @RowCnt
	BEGIN
		
		Declare @addressId int;
		select top 1 @addressId = MasterAddressId from #MasterAddressIds
		where RowID = @RowID

		Update @SupplierAddresses
		set AddressNumber = 'Address '+ CONVERT(varchar(500), @RowID)
		where MasterAddressId = @addressId

		SET @RowID = @RowID + 1
    END

	select * from @SupplierAddresses		 
	where ( convert(date,EditDate , 103) <= convert(date,@EffectiveDate , 103) or
				EditDate is null or EditDate =''
		)
	ORDER BY EditDate DESC

END
GO
