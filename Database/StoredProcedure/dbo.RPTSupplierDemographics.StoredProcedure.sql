USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierDemographics]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--exec [RPTSupplierDemographics]'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierDemographics]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

		IF OBJECT_ID('tempdb..#DemoGraTemp') IS NOT NULL
			DROP TABLE #DemoGraTemp;

--Get data

SELECT 
	distinct mbcd.MasterBBBEEGenderClassificationID,mbcd.EthnicGroupID,
	mdeg.Name as ethnic,mbcd.GenderID,mdg.Name as gender,
	mbcd.value as OwnerValue,mbbd.DemographicsID,mddg.Name,mbbd.Value as DGValue,msi.SupplierNumber
Into #DemoGraTemp
FROM dbo.MasterSupplierIdentification msi
INNER JOIN dbo.LinkMasterSupplierBBBEEDetails lmsb 
ON lmsb.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
INNER JOIN dbo.MasterBBBEEGenderClassificationDetails mbcd 
ON mbcd.MasterBBBEEDetailsID = lmsb.MasterBBBEEDetailsID
INNER JOIN dbo.MasterBBBEEDemographicsBreakdownDetails mbbd 
ON mbbd.MasterBBBEEGenderClassificationID = mbcd.MasterBBBEEGenderClassificationID
inner join [MDGender] mdg on mdg.GenderID = mbcd.GenderID
inner join MDEthnicGroup mdeg on mdeg.EthnicGroupID = mbcd.EthnicGroupID
inner join MDDemographics mddg on mddg.DemographicsID = mbbd.DemographicsID
WHERE msi.MasterSupplierIdentificationID = @SupplierIdentificationID
order by mbcd.MasterBBBEEGenderClassificationID


DECLARE @RUN INT = (SELECT COUNT(1) FROM  #DemoGraTemp)
--SELECT @RUN
--==============================================Table to hold values==================================================================

declare @Demographics table(
id int ,
[Ethnic] varchar(100)DEFAULT ((0)),
[Male  owners] int DEFAULT ((0)),
[Female owners] int DEFAULT ((0)),
[Youth male(14-35 years)]int DEFAULT ((0)),
[Youth female(14-35 years)]int DEFAULT ((0)),
[Disabled male] int DEFAULT ((0)),
[Disabled female] int DEFAULT ((0)),
[Military veterans male] int DEFAULT ((0)),
[Military veterans female] int DEFAULT ((0)),
[Total % owners] VARCHAR (20) NULL
)


declare @TotalsDemographics table(
id int,
[Ethnic] varchar(100)DEFAULT ((0)),
[Male  owners] numeric(18,1) DEFAULT ((0)),
[Female owners] numeric(18,1) DEFAULT ((0)),
[Youth male(14-35 years)]numeric(18,1) DEFAULT ((0)),
[Youth female(14-35 years)]numeric(18,1) DEFAULT ((0)),
[Disabled male] numeric(18,1) DEFAULT ((0)),
[Disabled female] numeric(18,1) DEFAULT ((0)),
[Military veterans male] numeric(18,1) DEFAULT ((0)),
[Military veterans female] numeric(18,1) DEFAULT ((0)),
[Total % owners] VARCHAR (20) NULL
)

Insert into @Demographics (id,ethnic)
select ethnicgroupid,name from MDEthnicGroup

Insert into @TotalsDemographics (id,ethnic)
select 6,'Total%' from MDEthnicGroup

----select * from @Demographics

declare @FinalDemographics table(
id int NULL,
[Ethnic] varchar(100) NULL,
[Male  owners] varchar(100) NULL,
[Female owners] varchar(100)NULL,
[Youth male(14-35 years)]varchar(100)NULL,
[Youth female(14-35 years)]varchar(100) NULL,
[Disabled male] varchar(100)NULL,
[Disabled female]varchar(100)NULL,
[Military veterans male] varchar(100)NULL,
[Military veterans female] varchar(100)NULL,
[Total % owners] varchar(100)NULL
)

IF @RUN <>0
BEGIN
--==============================================Insert owner data=====================================================================
update dg set [Male  owners] = dgt.OwnerValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 1 AND dgt.OwnerValue <> 0



update dg set [Female owners] = dgt.OwnerValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 2 AND dgt.OwnerValue <> 0

--=============Insert demographics youth  data
update dg set [Youth male(14-35 years)] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 1 and dgt.DemographicsID = 1 and dgt.DGValue <> 0



update dg set [Youth female(14-35 years)] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 2 and dgt.DemographicsID = 1AND dgt.DGValue <> 0

--=============Insert demographics disabled  data
update dg set [Disabled male] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 1 and dgt.DemographicsID = 2 and dgt.DGValue <> 0



update dg set [Disabled female] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 2 and dgt.DemographicsID = 2 AND dgt.DGValue <> 0

--=============Insert demographics veterans  data
update dg set [Military veterans male] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 1 and dgt.DemographicsID = 3 and dgt.DGValue <> 0



update dg set [Military veterans female] = dgt.DGValue
FROM #DemoGraTemp dgt
Inner join @Demographics dg  on dg.id = dgt.EthnicGroupID AND GenderID = 2 and dgt.DemographicsID = 3 AND dgt.DGValue <> 0


--==============================================Start with horizontal calculations=====================================================================


declare @MaleOwners int = ( SELECT SUM([Male  owners]) FROM @Demographics)
declare @FemaleOwners int = ( SELECT SUM([Female owners]) FROM @Demographics)

declare @Owners int = @MaleOwners + @FemaleOwners 
--select @Owners as Owners

IF @Owners = 0
BEGIN 

 select NULL AS ID ,NULL AS Ethnic ,NULL AS [Male  owners],NULL AS [Female owners],NULL AS [Total % owners],
 NULL AS [Youth male(14-35 years)],NULL AS [Youth female(14-35 years)],NULL AS [Disabled male],
 NULL AS [Disabled female],NULL AS [Military veterans male],NULL AS [Military veterans female]

END
ELSE
BEGIN
--==========================Total Owners Calc

Declare @Mowners numeric(18,1)= (SELECT 100.0 *(cast(@MaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Male  owners] = @Mowners WHERE ID=6

Declare @Fowners numeric(18,1)= (SELECT 100.0 *(cast(@FemaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Female owners] = @Fowners WHERE ID=6


--==========================Total YOUTH Owners Calc
declare @YMaleOwners int = ( SELECT SUM([Youth male(14-35 years)]) FROM @Demographics)
declare @YFemaleOwners int = ( SELECT SUM([Youth female(14-35 years)]) FROM @Demographics)


Declare @yMowners numeric(18,1)= (SELECT 100.0 *(cast(@YMaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Youth male(14-35 years)] = @yMowners WHERE ID=6

Declare @YFowners numeric(18,1)= (SELECT 100.0 *(cast(@YFemaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Youth female(14-35 years)] = @YFowners WHERE ID=6

--==========================Total Disabled Owners Calc
declare @DMaleOwners int = ( SELECT SUM([Disabled male]) FROM @Demographics)
declare @DFemaleOwners int = ( SELECT SUM([Disabled female]) FROM @Demographics)


Declare @DMowners numeric(18,1)= (SELECT 100.0 *(cast(@DMaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Disabled male] = @DMowners WHERE ID=6

Declare @DFowners numeric(18,1)= (SELECT 100.0 *(cast(@DFemaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Disabled female] = @DFowners WHERE ID=6

--==========================Total Disabled Owners Calc

declare @VFemaleOwners int = ( SELECT SUM([Military veterans female]) FROM @Demographics)
declare @VmaleOwners int = ( SELECT SUM([Military veterans male]) FROM @Demographics)

Declare @VMowners decimal(5,2)= (SELECT 100.0 *(cast(@VMaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Military veterans male] = @VMowners WHERE ID=6

Declare @VFowners decimal(5,2)= (SELECT 100.0 *(cast(@VFemaleOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @TotalsDemographics set [Military veterans female] = @VFowners WHERE ID=6


--==============================================Start with Vertical calculations=====================================================================
declare @BAOwners int = ( SELECT  [Male  owners]+ [Female owners] FROM @Demographics WHERE ID= 1)
Declare @BAOwnersPerc numeric(18,1)= (SELECT 100.0 *(cast(@BAOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @Demographics set [Total % owners] = @BAOwnersPerc WHERE ID=1

declare @INOwners int = ( SELECT  [Male  owners]+ [Female owners] FROM @Demographics WHERE ID= 2)
Declare @INOwnersPerc numeric(18,1)= (SELECT 100.0 *(cast(@INOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @Demographics set [Total % owners] = @INOwnersPerc WHERE ID=2

declare @CDOwners int = ( SELECT  [Male  owners]+ [Female owners] FROM @Demographics WHERE ID= 3)
Declare @CDOwnersPerc numeric(18,1)= (SELECT 100.0 *(cast(@CDOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @Demographics set [Total % owners] = @CDOwnersPerc WHERE ID=3

declare @ANOwners int = ( SELECT  [Male  owners]+ [Female owners] FROM @Demographics WHERE ID= 4)
Declare @ANOwnersPerc numeric(18,1)= (SELECT 100.0 *(cast(@ANOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @Demographics set [Total % owners] = @ANOwnersPerc WHERE ID=4

declare @WTOwners int = ( SELECT  [Male  owners]+ [Female owners] FROM @Demographics WHERE ID= 5)
Declare @WTOwnersPerc numeric(18,1)= (SELECT 100.0 *(cast(@WTOwners AS numeric(18,1))/cast(@Owners AS numeric(18,1))))
update @Demographics set [Total % owners] = @WTOwnersPerc WHERE ID=5


declare @SumOwnership decimal(3,0)=  @BAOwnersPerc+@INOwnersPerc+@CDOwnersPerc+@ANOwnersPerc+ @WTOwnersPerc
update @TotalsDemographics set [Total % owners] = @SumOwnership WHERE ID=6

----====================================Final
insert into @FinalDemographics (id,Ethnic,[Male  owners],[Female owners],[Youth male(14-35 years)],[Youth female(14-35 years)],[Disabled male],[Disabled female],[Military veterans male],[Military veterans female],[Total % owners])
select id,Ethnic,[Male  owners],[Female owners],[Youth male(14-35 years)],[Youth female(14-35 years)],[Disabled male],[Disabled female],[Military veterans male],[Military veterans female],cast([Total % owners] as varchar(10))+'%' 
from @Demographics 
where [Male  owners] + [Female owners] <> 0



insert into @FinalDemographics (id,Ethnic,[Male  owners],[Female owners],[Youth male(14-35 years)],[Youth female(14-35 years)],[Disabled male],[Disabled female],[Military veterans male],[Military veterans female],[Total % owners])
select top 1 id,Ethnic,cast([Male  owners] as varchar(10))+'%',cast([Female owners] as varchar(10))+'%',cast([Youth male(14-35 years)] as varchar(10))+'%',cast([Youth female(14-35 years)] as varchar(10))+'%',cast([Disabled male] as varchar(10))+'%',cast([Disabled female] as varchar(10))+'%',cast([Military veterans male] as varchar(10))+'%',cast([Military veterans female] as varchar(10))+'%',cast([Total % owners] as varchar(10))+'%' 
from @TotalsDemographics where id = 6



select id,Ethnic,[Male  owners],[Female owners],[Total % owners],[Youth male(14-35 years)],[Youth female(14-35 years)],[Disabled male],[Disabled female],[Military veterans male],[Military veterans female]
 from @FinalDemographics;

 END
 IF @RUN  = 0
BEGIN
 select NULL AS ID ,NULL AS Ethnic ,NULL AS [Male  owners],NULL AS [Female owners],NULL AS [Total % owners],
 NULL AS [Youth male(14-35 years)],NULL AS [Youth female(14-35 years)],NULL AS [Disabled male],
 NULL AS [Disabled female],NULL AS [Military veterans male],NULL AS [Military veterans female]

END

END

		IF OBJECT_ID('tempdb..#DemoGraTemp') IS NOT NULL
			DROP TABLE #DemoGraTemp;
    END
GO
