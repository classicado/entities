USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOosLastLogin]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--EXEC [dbo].[RPTOosLastLogin]

-- =======================================================================


CREATE PROCEDURE [dbo].[RPTOosLastLogin]
 @organOfState int,
 @loggedUser int,
 @OoSIds varchar(max)
,@CreateDateFrom DATETIME= NULL
,@CreateDateTo DATETIME= NULL
,@LLDateFrom DATETIME= NULL
,@LLDateTo DATETIME= NULL

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;




--declare @loggedUser int  = 65

;with cte as (

		SELECT  c.Name + c.Surname AS OrganOfStateUser
					,c.Email
					,r.[Description] AS [Role]
					,u.UserID
					,CASE WHEN u.LoginTime = '1900-01-01 00:00:00.000' then null else CONVERT(VARCHAR, u.LoginTime, 113) end  AS LastLoggedIn
					
					,a.name AS OrganOfState 
					,a.GovernmentTypeID as  OrganOfStateID
					,convert(varchar,u.CreateDate,113) as [User Creation Date]
		
					,b.UserID as [Internal User Identifier]
					,u.LoginTime
					,u.CreateDate
		FROM MDGovernmentType A 
		INNER JOIN LinkOrganOfStateUser B ON A.GovernmentTypeID = B.OrganOfStateID
		INNER JOIN ContactDetails C ON C.UserID = B.UserID
		inner join LinkUserRole rr on rr.UserID=b.UserID
		INNER JOIN UserRole r on r.RoleID = rr.RoleID
		inner join [user] u on u.UserID= c.UserID
		where  (
			(    convert(date,u.CreateDate , 103) >= convert(date,@CreateDateFrom , 103) 
				AND convert(date,u.CreateDate , 103) <= convert(date,@CreateDateTo , 103) )
				OR  COALESCE(@CreateDateFrom,@CreateDateTo) IS NULL
			)
		AND (
			(    convert(date,u.LoginTime , 103) >= convert(date,@LLDateFrom , 103) 
				AND convert(date,u.LoginTime  , 103) <= convert(date,@LLDateTo , 103) )
				OR  COALESCE(@LLDateFrom,@LLDateTo) IS NULL
			)
union


		SELECT  c.Name + c.Surname AS OrganOfStateUser
					,c.Email
					,r.[Description] AS [Role]
					,u.UserID
				,CASE WHEN u.LoginTime = '1900-01-01 00:00:00.000' then null else CONVERT(VARCHAR, u.LoginTime, 113) end  AS LastLoggedIn
					
					,a.name AS OrganOfState 
					,a.GovernmentTypeID as  OrganOfStateID
					,convert(varchar,u.CreateDate,113) as [User Creation Date]
		
					,us.UserID as [Internal User Identifier]
					,u.LoginTime
					,u.CreateDate
	from [ContactDetails] c
		INNER JOIN  [LinkOrganOfStateUser] us ON us.UserID = c.userid 
		AND c.UserID NOT IN (SELECT top 1  USERID FROM LinkUserRole d)
		inner join linkuserrole rr on rr.UserID = c.UserID
		INNER JOIN  UserRole r ON r.RoleID = rr.RoleID 
		INNER JOIN  [dbo].[MDGovernmentType] a ON a.GovernmentTypeID = us.OrganOfStateID
		INNER JOIN  [User] u ON u.UserID = c.UserID
	
		--WHERE c.UserID <> @loggedUser

		) select * from cte where (OrganOfStateID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
		 AND (
			(    convert(date,CreateDate , 103) >= convert(date,@CreateDateFrom , 103) 
				AND convert(date,CreateDate , 103) <= convert(date,@CreateDateTo , 103) )
				OR  COALESCE(@CreateDateFrom,@CreateDateTo) IS NULL
			)
		AND (
			(    convert(date,LoginTime , 103) >= convert(date,@LLDateFrom , 103) 
				AND convert(date,LoginTime  , 103) <= convert(date,@LLDateTo , 103) )
				OR  COALESCE(@LLDateFrom,@LLDateTo) IS NULL
			)

		union

		 select * from cte where (OrganOfStateID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
		 		 AND (
			(    convert(date,CreateDate , 103) >= convert(date,@CreateDateFrom , 103) 
				AND convert(date,CreateDate , 103) <= convert(date,@CreateDateTo , 103) )
				OR  COALESCE(@CreateDateFrom,@CreateDateTo) IS NULL
			)
		AND (
			(    convert(date,LoginTime , 103) >= convert(date,@LLDateFrom , 103) 
				AND convert(date,LoginTime  , 103) <= convert(date,@LLDateTo , 103) )
				OR  COALESCE(@LLDateFrom,@LLDateTo) IS NULL
			)

	END
GO
