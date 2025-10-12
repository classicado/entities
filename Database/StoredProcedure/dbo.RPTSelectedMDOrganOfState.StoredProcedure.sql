USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSelectedMDOrganOfState]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================

 --  [dbo].[RPTSELECTedMDOrganOfState] 18665,'',''
CREATE     PROCEDURE [dbo].[RPTSelectedMDOrganOfState]
	@seletedSubTypes varchar(max),
	@seleedOoSs varchar(max),
	@LoggedUser  varchar(50)
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

		DECLARE @AllUserOos int;
		DECLARE @AllUserOosParam int;
			

		IF OBJECT_ID('tempdb..#LinkOrganOfStateUser') IS NOT NULL
		DROP TABLE #LinkOrganOfStateUser;

		SELECT distinct a.OrganOfStateID  INTO #LinkOrganOfStateUser
		FROM MultiLinkOrganOfStateUser a WHERE UserID = @LoggedUser
		UNION
		SELECT distinct b.OrganOfStateID FROM [LinkOrganOfStateUser] b WHERE UserID = @LoggedUser

		SELECT @AllUserOos = COUNT(OrganOfStateID) FROM #LinkOrganOfStateUser
		SELECT @AllUserOosParam = Count([VALUE]) FROM [dbo].[SPLIT_DELIMITED_STRING] (@seleedOoSs,',')

	SELECT 
		DD.[Name] as 'SupplierSubClassificationName'
	   ,STUFF((SELECT A.[Name] + ';' FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
		INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
		INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
		AND C.[Code] IN ('05', '06')
		INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
	WHERE
		(A.[IsActive] = 1
		AND A.[EffectiveDate] < GETDATE()
		and DD.Name = D.Name
		--and D.SupplierSubClassificationID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@seletedSubTypes,','))
		And A.GovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@seleedOoSs,',')))
		FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
		,1,0,'') as OoSs,

			(SELECT   Count(A.[Name]) 
	   FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
	INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
	AND C.[Code] IN ('05', '06')
	INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
	WHERE
		(A.[IsActive] = 1
		AND A.[EffectiveDate] < GETDATE()
		and DD.Name = D.Name)
		And A.GovernmentTypeID in (SELECT OrganOfStateID FROM #LinkOrganOfStateUser)) as NumTotal

	 INTO #TempData
	  --// ,D.SupplierSubClassificationID
	  -- ,C.[Name] as 'SupplierClassificationName'
	 --  ,c.SupplierClassificationID
	FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
	INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
	AND C.[Code] IN ('05', '06')
	INNER JOIN [dbo].[MDSupplierSubClassification] DD WITH(NOLOCK) ON DD.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
	WHERE
		A.[IsActive] = 1
		AND A.[EffectiveDate] < GETDATE()
		and DD.SupplierSubClassificationID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@seletedSubTypes,','))
		--And A.GovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@seleedOoSs,','))

	GROUP BY DD.[Name]
		--order by C.[Name] , DD.[Name]
		
		DECLARE @DeptName nvarchar(max) 
		DECLARE @OrganOfState nvarchar(max) 


		DELETE FROM SELECTedOrganOfState WHERE UserID = @LoggedUser

		DECLARE db_cursor CURSOR FOR 
		SELECT SupplierSubClassificationName, OoSs
		FROM #TempData

		OPEN db_cursor  
		FETCH NEXT FROM db_cursor INTO @DeptName, @OrganOfState  

		WHILE @@FETCH_STATUS = 0  
		BEGIN  
			 
			  INSERT INTO SELECTedOrganOfState ([Name],[OOSState],[EmployeeCount], [UserId])  
			  SELECT 
    @DeptName AS Name, 
    Item AS OOSState,  -- Use the actual column name from SplitString 
    0 AS EmployeeCount, 
    @LoggedUser AS UserId 
FROM dbo.SplitString(@OrganOfState, ';')


			  FETCH NEXT FROM db_cursor INTO  @DeptName, @OrganOfState   
		END 

		CLOSE db_cursor  
		DEALLOCATE db_cursor 

		DELETE FROM dbo.SELECTedOrganOfState WHERE OOSState = '' AND UserID = @LoggedUser

		IF(@AllUserOos = @AllUserOosParam)
		BEGIN
			SELECT 'All' as SupplierSubClassificationName , 'All' as OoSs
		END
		ELSE
		BEGIN
		    SELECT SupplierSubClassificationName, (Case 
											  when len(OoSs) - len(replace(OoSs, ';', '')) = NumTotal Then 'All'
											  ELSE OoSs End) as OoSs
			FROM #TempData
		END

	
		
		Drop Table #TempData
		Drop Table #LinkOrganOfStateUser
END



--SELECT * FROM LinkOrganOfStateUser WHERE UserID= 18665

--SELECT * FROM MDOrganOfState
--WHERE OrganOfStateID= 376

--SELECT * FROM MDProvince
--WHERE ProvinceID= 4
GO
