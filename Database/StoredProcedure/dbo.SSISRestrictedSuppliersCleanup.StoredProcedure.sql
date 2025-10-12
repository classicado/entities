USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SSISRestrictedSuppliersCleanup]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,> exec  [dbo].[SSISRestrictedSuppliersCleanup]
-- =============================================
CREATE PROCEDURE [dbo].[SSISRestrictedSuppliersCleanup]

AS
BEGIN

		IF OBJECT_ID('tempdb..#Spaces') IS NOT NULL
			DROP TABLE #Spaces;
		IF OBJECT_ID('tempdb..#Dates') IS NOT NULL
			DROP TABLE #Dates;
		IF OBJECT_ID('tempdb..#Numbers') IS NOT NULL
			DROP TABLE #Numbers;
		IF OBJECT_ID('tempdb..#MoveToSSISRestricted') IS NOT NULL
			DROP TABLE #MoveToSSISRestricted;

--remove any spaces that  may have been uploaded
delete from [SSISRestrictedSuppliers]  where IdentificationNumber is null
delete from [SSISRestrictedSuppliers]  where IdentificationNumber = ''

--Remove spaces from IdentificationNumber
	UPDATE  [SSISRestrictedSuppliers] 
	SET		TypeOfIssue = 'They had spaces, which were then removed. Please remove spaces before sending data through' 
	WHERE	IdentificationNumber like '% %'
	
	UPDATE  [SSISRestrictedSuppliers] 
	SET		IdentificationNumber = REPLACE(IdentificationNumber,SPACE(1),'')

	UPDATE  [MDRestrictedSuppliers] 
	SET		IdentificationNumber = REPLACE(IdentificationNumber,SPACE(1),'')

	select IdentificationNumber, TypeOfIssue into #Spaces from [SSISRestrictedSuppliers] 
	where  TypeOfIssue is not null and TypeOfIssue = 'They had spaces, which were then removed. Please remove spaces before sending data through' 


--date issues
DECLARE @periodfrom VARCHAR(10) = (SELECT convert(varchar, getdate(), 23) AS DATE)
DECLARE @periodto  VARCHAR(10) = (SELECT convert(varchar, getdate()+365, 23) AS DATE)

	UPDATE  SSISRestrictedSuppliers SET IssuesIdentified = 1 , TypeOfIssue = 'Date wrong format and may not be the correct expected number of characters',ReadyForUpload = 0 
	where PeriodFrom  like '%-%'
	
	UPDATE  SSISRestrictedSuppliers SET IssuesIdentified = 1 , TypeOfIssue = 'Date wrong format and may not be the correct expected number of characters',ReadyForUpload = 0 
	where LEN(periodfrom) <> 10 

	UPDATE  SSISRestrictedSuppliers SET IssuesIdentified = 1 , TypeOfIssue = 'Date wrong format and may not be the correct expected number of characters'
	,ReadyForUpload = 0 where PeriodTo  like '%-%'
	UPDATE  SSISRestrictedSuppliers SET IssuesIdentified = 1 , TypeOfIssue = 'Date wrong format and may not be the correct expected number of characters', 
	ReadyForUpload = 0 where LEN(PeriodTo) <> 10 

	--TAG ISSUES
		select IdentificationNumber,TypeOfIssue into #Dates from [SSISRestrictedSuppliers] 
		where  TypeOfIssue is not null and TypeOfIssue <> 'They had spaces, which were then removed. Please remove spaces before sending data through' 
		and TypeOfIssue = 'Date wrong format and may not be the correct expected number of characters'


--change the dates from dd/mm/yyyy to yyyy-mm-dd
	UPDATE  a  
	SET		a.PeriodFrom = (SELECT TOP 1 dbo.ChangeDateFormatFromUK([periodfrom]) 
							FROM [SSISRestrictedSuppliers] 
							 WHERE identificationnumber = a.identificationnumber)
	FROM    [SSISRestrictedSuppliers] a

	------------------------========================--------------------


	UPDATE  a  
	SET		a.PeriodTo = (SELECT TOP 1 dbo.ChangeDateFormatFromUK([PeriodTo]) 
						  FROM [SSISRestrictedSuppliers] 
						  WHERE identificationnumber = a.identificationnumber )
	FROM    [SSISRestrictedSuppliers] a

	UPDATE SSISRestrictedSuppliers SET PeriodFrom = @periodfrom, PeriodTo = @periodto
	WHERE TypeOfIssue IN ('Date wrong format and may not be the correct expected number of characters')

----------------CIPC Numbers Correct
	UPDATE	[SSISRestrictedSuppliers]
	SET		ReadyForUpload = 1 
	WHERE	IdentificationNumber LIKE '%/%'
	AND		LEN(IdentificationNumber) = 14 
	AND		PATINDEX('%/%', IdentificationNumber)<>0
	AND		4 = LEN(left(IdentificationNumber, charindex('/', IdentificationNumber) - 1))
	AND     6 = LEN((SELECT dbo.fn_GetRestOfLineAfterLast((SELECT dbo.fn_GetLineBeforeLast(IdentificationNumber,'/')) ,'/')))
	AND		2 = LEN((SELECT dbo.fn_GetRestOfLineAfterLast(IdentificationNumber ,'/')))
	AND     PeriodFrom <> '1900-01-10'
	AND     PeriodTo <> '1900-01-10'

------IDNumbers Correct
	UPDATE	[SSISRestrictedSuppliers]
	SET		ReadyForUpload = 1 
	WHERE	IdentificationNumber NOT LIKE '%/%'
	AND		LEN(IdentificationNumber) = 13 
	and		isnumeric(IdentificationNumber) = 1

----Possible reasons for failure 

	UPDATE		[SSISRestrictedSuppliers]
	SET			TypeOfIssue =  'The CIPC Number was not 14 characters long or followed the CIPC formart of XXXX/XXXXXX/XX. They also failed the 13 digit count for a South African ID. They have been loaded, but may run a risk of never being picked up by the system.'
	WHERE		ReadyForUpload = 0 
	--AND			TypeOfIssue IS NULL


		select IdentificationNumber,TypeOfIssue into #Numbers from [SSISRestrictedSuppliers] 
		where  TypeOfIssue is not null 
		and TypeOfIssue = 'The CIPC Number was not 14 characters long or followed the CIPC formart of XXXX/XXXXXX/XX. They also failed the 13 digit count for a South African ID. They have been loaded, but may run a risk of never being picked up by the system.' 


		----Concatenate reasons of failure
declare  @Final table(
identificationNumber varchar(50) not null,
[TypeOfIssue] varchar(1000) not null,
IssueConcatinated varchar(1000)  null)


 insert into @Final(identificationNumber,[TypeOfIssue])
 select identificationNumber,[TypeOfIssue] from #Spaces
	
 insert into @Final(identificationNumber,[TypeOfIssue])
 select identificationNumber,[TypeOfIssue] from #Dates

 insert into @Final(identificationNumber,[TypeOfIssue])
 select identificationNumber,[TypeOfIssue] from #Numbers	
		
		


		SELECT  DISTINCT identificationNumber,IssueConcatinated = stuff(
					(Select DISTINCT ';  ' +CAST(mbavr2.TypeOfIssue AS VARCHAR(8000))
					FROM @Final mbavr2
					WHERE mbavr2.identificationNumber = mbavr.identificationNumber
					FOR XML PATH('')
					),1,1,''
		)
		into #MoveToSSISRestricted
		from  @Final mbavr

update A set A.TypeOfIssue =B.IssueConcatinated from [SSISRestrictedSuppliers] A INNER JOIN #MoveToSSISRestricted B ON B.identificationNumber = A.IdentificationNumber

		IF OBJECT_ID('tempdb..#Spaces') IS NOT NULL
			DROP TABLE #Spaces;
		IF OBJECT_ID('tempdb..#Dates') IS NOT NULL
			DROP TABLE #Dates;
		IF OBJECT_ID('tempdb..#Numbers') IS NOT NULL
			DROP TABLE #Numbers;
		IF OBJECT_ID('tempdb..#MoveToSSISRestricted') IS NOT NULL
			DROP TABLE #MoveToSSISRestricted;


END

GO
