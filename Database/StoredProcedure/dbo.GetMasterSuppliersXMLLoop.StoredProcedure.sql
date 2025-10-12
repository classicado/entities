USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersXMLLoop]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015
-- Description:	exec [dbo].[GetMasterSuppliersXMLLoop]'daily'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSuppliersXMLLoop]
(
@InputType varchar(10) --= 'Daily'--Type of return set - full, daily, monthly
, @InputEnvironmentUAT varchar(10) 
,@InputDailyDate as date

)
AS
BEGIN
--select * from BulkXmlHoldingValues
SET NOCOUNT ON; -- Do not return rowcount
				SET transaction isolation level read uncommitted;

		   declare @ReturnDailyDate date = null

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
			SET @colIncrement = 200
			SET @Unique = 0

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
						where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)
			Print 'in loop' print @colb


			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +200)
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
			SET @colIncrement = 200
			SET @Unique = 0

			SET @colb = (SELECT max(MasterSupplierIdentificationID) 
							FROM #TempMasterSupplierIdentificationMonthly 
							WHERE UniqueID BETWEEN @Unique AND @colIncrement)


			SET @maxrow  = (SELECT MasterSupplierIdentificationID
							FROM #TempMasterSupplierIdentificationMonthly
							WHERE UniqueID = (SELECT MAX(uniqueid) 
											  FROM #TempMasterSupplierIdentificationMonthly))


			DECLARE @MonthlyInsertCount int = (select count(1) from #TempMasterSupplierIdentificationMonthly)


			Insert into BulkXmlHoldingValues(id,cola,colb,RunDate,InputType)
			select  1,1,0,getdate(),@InputType where @MonthlyInsertCount = 0
			select * from BulkXmlHoldingValues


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
						where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)
			Print 'in loop' print @colb


			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +200)
			BREAK
			 ELSE
			 CONTINUE
			 END

END
ELSE  IF @InputType = 'DAILY'
BEGIN


----------------------------------------------------------------------------------------------------------------------
--Check DAILY, then set daily date
if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'true')
begin
        if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01') 
       begin
              Set @InputDailyDate = getdate(); ----for  UAT
              SET @ReturnDailyDate = @InputDailyDate;
       end
	    else
       begin
              --Sets the date to the previous day
              SET @ReturnDailyDate = @InputDailyDate;
       end

END 
if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'false')
BEGIN 
       if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01')
       begin
              Set @InputDailyDate = getdate();
              SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
       end
	     else
       begin
              --Sets the date to the previous day
              SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
       end
end


-----------------------------------------------------------------------------------------------------------------------

	Declare @TempMasterSupplierIdentificationDaily table (UniqueID int,MasterSupplierIdentificationID int)

	INSERT INTO @TempMasterSupplierIdentificationDaily (UniqueID ,MasterSupplierIdentificationID )
	   select ROW_NUMBER() over (order by MasterSupplierIdentificationID)  as UniqueID 
			 ,MasterSupplierIdentificationID
		from MasterSupplierIdentification WITH(NOLOCK)
		where convert(varchar, EditDate, 102)=@ReturnDailyDate
		order by MasterSupplierIdentificationID asc



			SET @cola =  (SELECT min(MasterSupplierIdentificationID) 
							FROM  @TempMasterSupplierIdentificationDaily)

			SET @id = 1
			SET @colIncrement = 200
			SET @Unique = 0

			SET @colb = (SELECT max(MasterSupplierIdentificationID) 
							FROM @TempMasterSupplierIdentificationDaily 
							WHERE UniqueID BETWEEN @Unique AND @colIncrement)


			SET @maxrow  = (SELECT MasterSupplierIdentificationID
							FROM @TempMasterSupplierIdentificationDaily
							WHERE UniqueID = (SELECT MAX(uniqueid) 
											  FROM @TempMasterSupplierIdentificationDaily))



	    	DECLARE @DailyInsertCount int = (select count(1) from @TempMasterSupplierIdentificationDaily)

			print '@DailyInsertCount'
			print @DailyInsertCount

			Insert into BulkXmlHoldingValues(id,cola,colb,RunDate,InputType)
			Select 1,1,0,getdate(),@InputType  where @DailyInsertCount = 0


print 'b4 loop'


		WHILE (@cola < @maxrow+200)
		BEGIN
		 BEGIN
 
				insert into BulkXmlHoldingValues (id,cola,colb,RunDate,InputType)
				select @id,@cola,@colb,getdate(),@InputType

			SET @Unique = @Unique + @colIncrement
			Print 'in loop' print @Unique

			SET @cola = (select MIN(MasterSupplierIdentificationID)
						 from @TempMasterSupplierIdentificationDaily 
						 where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)

			Print 'in loop' print @cola

			SET @colb = (select max(MasterSupplierIdentificationID) 
						from @TempMasterSupplierIdentificationDaily 
						where UniqueID  Between @Unique+1 AND @Unique + @colIncrement)
			Print 'in loop' print @colb



			SET @id = @id+1
			print 'in loop but b4 end loop'
			END
			 IF(@colb > @maxrow +200)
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
