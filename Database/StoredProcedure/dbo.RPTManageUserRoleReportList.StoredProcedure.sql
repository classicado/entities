USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTManageUserRoleReportList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<SITHEMBISO CHIVAMBO>
-- Create date: <27 MARCH 2023>
-- Description:	<>
-- =============================================

-- [dbo].[RPTManageUserRoleReportList] 'mphoke91@gmail.com','','2023/01/11','2024/01/11',''
CREATE PROCEDURE [dbo].[RPTManageUserRoleReportList]

@EmailAddress VARCHAR(50) = ''                                                  
,@IdNumber VARCHAR(100) = ''        
,@CreateDateFrom DATE= NULL                   
,@CreateDateTO DATE= NULL
,@OoSIds varchar(max)
AS
BEGIN
SET NOCOUNT ON;
		--		

    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	
	SELECT * FROM 
	(SELECT 
	   [CreatedDate]
      ,[ActionDescription]
      ,M.[Name]
      ,M.[Surname]
      ,M.[Email]
      ,(select top 1 COALESCE ( C.SAIDNumber , C.ForeignIDNumber, C.ForeignPassportNumber ) from ContactDetails C where c.UserID = M.TargetUserId) AS 'ID Number'
      ,(case when M.ActionDescription = 'De-Link User' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID = M.TargetUserId) 
			 when M.ActionDescription = 'Delink' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID = M.TargetUserId) 
			 when M.ActionDescription = 'Created' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID = M.TargetUserId) 																				--Created
			 else '' end) AS 'Last Login'
      ,(STUFF((SELECT ', ' + CAST([Name] AS VARCHAR(max)) [text()]
         FROM UserRole 
         WHERE RoleID in (select value from SPLIT_DELIMITED_STRING(RoleDetailsID,','))
         FOR XML PATH(''), TYPE)
        .value('.','NVARCHAR(MAX)'),1,2,' ')) Roles
      ,(select top 1 os.Name  from MDGovernmentType os where M.TargetOosId = os.GovernmentTypeID) AS 'Organ of state'
      ,(select top 1 ab.Email  from ContactDetails ab where M.UserID = ab.UserID) AS ActionedBy
     
    
  FROM [dbo].[ManageUserRoleLog] M
 -- left join ContactDetails C ON C.UserID = M.UserID
 -- left join UserLogin UL ON UL.UserID = M.UserID
 WHERE  (M.Email LIKE '%' + @EmailAddress + '%' OR @EmailAddress = '')
 AND ((select top 1 COALESCE ( C.SAIDNumber , C.ForeignIDNumber, C.ForeignPassportNumber ) from ContactDetails C where c.UserID = M.TargetUserId) LIKE '%' + @IdNumber + '%' OR @IdNumber = '')
 AND (																												    
    (    convert(date,M.CreatedDate , 103) >= convert(date,@CreateDateFrom , 103)																				
        AND convert(date,m.CreatedDate , 103) <= convert(date,@CreateDateTO , 103) )																				
        OR  COALESCE(@CreateDateFrom,@CreateDateTO) IS NULL																
	)
 AND (M.TargetOosId in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
	OR @OoSIds = null or @OoSIds = '')
union
	--IF @IdNumber IS NOT NULL
	SELECT 
	   [CreatedDate]
      ,[ActionDescription]
      ,M.[Name]
      ,M.[Surname]
      ,M.[Email]
      ,(select top 1 COALESCE ( C.SAIDNumber , C.ForeignIDNumber, C.ForeignPassportNumber ) from ContactDetails C where c.UserID =(SELECT TOP 1 CC.UserID FROM ContactDetails CC WHERE CC.Email = M.Email)) AS 'ID Number'
      ,(case when M.ActionDescription = 'De-Link User' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID =(SELECT TOP 1 CC.UserID FROM ContactDetails CC WHERE CC.Email = M.Email)) 
			 when M.ActionDescription = 'Delink' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID = (SELECT TOP 1 CC.UserID FROM ContactDetails CC WHERE CC.Email = M.Email)) 
			  when M.ActionDescription = 'Created' then (select top 1 convert(varchar, UL.TokenCreatedDateTime, 20) from UserLogin UL where UL.UserID = M.TargetUserId)
			 else '' end) AS 'Last Login'
      ,(STUFF((SELECT ', ' + CAST([Name] AS VARCHAR(max)) [text()]
         FROM UserRole 
         WHERE RoleID in (select value from SPLIT_DELIMITED_STRING(RoleDetailsID,','))
         FOR XML PATH(''), TYPE)
        .value('.','NVARCHAR(MAX)'),1,2,' ')) Roles
      ,(select top 1 os.Name  from MDGovernmentType os where M.TargetOosId = os.GovernmentTypeID) AS 'Organ of state'
      ,(select top 1 ab.Email  from ContactDetails ab where M.UserID = ab.UserID) AS ActionedBy
     
    
  FROM [dbo].[ManageUserRoleLog] M
 -- left join ContactDetails C ON C.UserID = M.UserID
 -- left join UserLogin UL ON UL.UserID = M.UserID
 WHERE  (M.Email LIKE '%' + @EmailAddress + '%' OR @EmailAddress = '')
 AND ((select top 1 COALESCE ( C.SAIDNumber , C.ForeignIDNumber, C.ForeignPassportNumber ) from ContactDetails C where c.UserID = M.TargetUserId) LIKE '%' + @IdNumber + '%' OR @IdNumber = '')
 AND (																												    
    (    convert(date,M.CreatedDate , 103) >= convert(date,@CreateDateFrom , 103)																				
        AND convert(date,m.CreatedDate , 103) <= convert(date,@CreateDateTO , 103) )																				
        OR  COALESCE(@CreateDateFrom,@CreateDateTO) IS NULL																
	)
 AND (M.DeLinkOosOrganID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
	OR @OoSIds = null or @OoSIds = '')) A
  ORDER BY CreatedDate DESC

	

END
GO
