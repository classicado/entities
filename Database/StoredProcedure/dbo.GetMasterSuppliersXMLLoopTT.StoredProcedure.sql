USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersXMLLoopTT]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015
-- Description:	exec [dbo].[GetMasterSuppliersXMLLoop]'daily'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSuppliersXMLLoopTT]
(
@InputType varchar(10) --= 'Daily'--Type of return set - full, daily, monthly

)
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount

			declare @cola int 
			declare @id int 
			declare @colb int
			declare @colIncrement int
			declare @maxrow int
			declare @Unique int

		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationFull') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationFull;
		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationMonthly') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationMonthly;
		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationDailyt') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationDaily;


IF @InputType = 'FULL'
BEGIN


	   select ROW_NUMBER() over (order by MasterSupplierIdentificationID)  as UniqueID 
			 ,MasterSupplierIdentificationID
		into #TempMasterSupplierIdentificationFull
		from MasterSupplierIdentification WITH(NOLOCK)
		order by MasterSupplierIdentificationID asc


			SET @cola =  (SELECT min(MasterSupplierIdentificationID) 
							FROM  #TempMasterSupplierIdentificationFull)

			SET @id = 1
			SET @colIncrement = 2500
			SET @Unique = 1

			SET @colb = (SELECT max(MasterSupplierIdentificationID) 
							FROM #TempMasterSupplierIdentificationFull 
							WHERE UniqueID BETWEEN @Unique AND @colIncrement)


			SET @maxrow  = (SELECT MasterSupplierIdentificationID
							FROM #TempMasterSupplierIdentificationFull
							WHERE UniqueID = (SELECT MAX(uniqueid) 
											  FROM #TempMasterSupplierIdentificationFull))
print 'b4 loop'


		WHILE (@cola < @maxrow)
		BEGIN
		 BEGIN
 
				insert into BulkXmlHoldingValues (id,cola,colb,RunDate,InputType)
				select @id,@cola,@colb,getdate(),@InputType

			SET @Unique = @Unique + @colIncrement
			Print 'in loop' print @Unique

			SET @cola = (select MIN(MasterSupplierIdentificationID)
						 from #TempMasterSupplierIdentificationFull 
						 where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)

			Print 'in loop' print @cola

			SET @colb = (select max(MasterSupplierIdentificationID) 
						from #TempMasterSupplierIdentificationFull 
						where UniqueID  Between @Unique AND @Unique + @colIncrement)
			Print 'in loop' print @colb


			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +2500)
			BREAK
			 ELSE
			 CONTINUE
			 END

END 
ELSE  IF @InputType = 'MONTHLY'
BEGIN

	   select ROW_NUMBER() over (order by MasterSupplierIdentificationID)  as UniqueID 
			 ,MasterSupplierIdentificationID
		into #TempMasterSupplierIdentificationMonthly
		from MasterSupplierIdentification WITH(NOLOCK)
		where  month(convert(varchar, EditDate, 102))=  month(convert(varchar,(DATEADD(month, -1, GETDATE())),102))
		and year(convert(varchar, EditDate, 102)) = year(convert(varchar,(DATEADD(month, -1, GETDATE())),102))
		order by MasterSupplierIdentificationID asc


			SET @cola =  (SELECT min(MasterSupplierIdentificationID) 
							FROM  #TempMasterSupplierIdentificationMonthly)

			SET @id = 1
			SET @colIncrement = 2500
			SET @Unique = 1

			SET @colb = (SELECT max(MasterSupplierIdentificationID) 
							FROM #TempMasterSupplierIdentificationMonthly 
							WHERE UniqueID BETWEEN @Unique AND @colIncrement)


			SET @maxrow  = (SELECT MasterSupplierIdentificationID
							FROM #TempMasterSupplierIdentificationMonthly
							WHERE UniqueID = (SELECT MAX(uniqueid) 
											  FROM #TempMasterSupplierIdentificationMonthly))
print 'b4 loop'


		WHILE (@cola < @maxrow)
		BEGIN
		 BEGIN
 
				insert into BulkXmlHoldingValues (id,cola,colb,RunDate,InputType)
				select @id,@cola,@colb,getdate(),@InputType

			SET @Unique = @Unique + @colIncrement
			Print 'in loop' print @Unique

			SET @cola = (select MIN(MasterSupplierIdentificationID)
						 from #TempMasterSupplierIdentificationMonthly 
						 where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)

			Print 'in loop' print @cola

			SET @colb = (select max(MasterSupplierIdentificationID) 
						from #TempMasterSupplierIdentificationMonthly 
						where UniqueID  Between @Unique AND @Unique + @colIncrement)
			Print 'in loop' print @colb


			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +2500)
			BREAK
			 ELSE
			 CONTINUE
			 END

END
ELSE  IF @InputType = 'DAILY'
BEGIN

	   select ROW_NUMBER() over (order by MasterSupplierIdentificationID)  as UniqueID 
			 ,MasterSupplierIdentificationID
		into #TempMasterSupplierIdentificationDaily
		from MasterSupplierIdentification WITH(NOLOCK)
		where convert(varchar, EditDate, 102)=convert(varchar, getdate()-1, 102)
		order by MasterSupplierIdentificationID asc


			SET @cola =  (SELECT min(MasterSupplierIdentificationID) 
							FROM  #TempMasterSupplierIdentificationDaily)

			SET @id = 1
			SET @colIncrement = 2500
			SET @Unique = 1

			SET @colb = (SELECT max(MasterSupplierIdentificationID) 
							FROM #TempMasterSupplierIdentificationDaily 
							WHERE UniqueID BETWEEN @Unique AND @colIncrement)


			SET @maxrow  = (SELECT MasterSupplierIdentificationID
							FROM #TempMasterSupplierIdentificationDaily
							WHERE UniqueID = (SELECT MAX(uniqueid) 
											  FROM #TempMasterSupplierIdentificationDaily))
print 'b4 loop'


		WHILE (@cola < @maxrow)
		BEGIN
		 BEGIN
 
				insert into BulkXmlHoldingValues (id,cola,colb,RunDate,InputType)
				select @id,@cola,@colb,getdate(),@InputType

			SET @Unique = @Unique + @colIncrement
			Print 'in loop' print @Unique

			SET @cola = (select MIN(MasterSupplierIdentificationID)
						 from #TempMasterSupplierIdentificationDaily 
						 where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)

			Print 'in loop' print @cola

			SET @colb = (select max(MasterSupplierIdentificationID) 
						from #TempMasterSupplierIdentificationDaily 
						where UniqueID  Between @Unique AND @Unique + @colIncrement)
			Print 'in loop' print @colb



			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +2500)
			BREAK
			 ELSE
			 CONTINUE
			 END

END


		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationFull') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationFull;
		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationMonthly') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationMonthly;
		IF OBJECT_ID('tempdb..#TempMasterSupplierIdentificationDailyt') IS NOT NULL
			DROP TABLE #TempMasterSupplierIdentificationDaily;


 END

GO
