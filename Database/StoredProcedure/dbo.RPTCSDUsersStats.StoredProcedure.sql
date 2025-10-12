USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDUsersStats]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDUsersStats]
	

AS
	BEGIN
				SET transaction isolation level read uncommitted;
			
			IF OBJECT_ID('tempdb..#AllUsers') IS NOT NULL
			DROP TABLE #AllUsers;

SELECT  b.UserID,b.MasterSupplierID,b.ProvinceID,b.Province,seq,NULL AS OrganOfState
		INTO    #AllUsers
		FROM  (
				SELECT   DISTINCT dbo.[User] .UserID
								 ,dbo.LinkMasterSupplierContact.MasterSupplierID
								 ,dbo.MasterAddress.ProvinceID
								 ,dbo.MDProvince.Name AS Province
								 ,row_number() 
								 OVER(PARTITION BY dbo.[User] .UserID ORDER BY dbo.[User] .UserID,dbo.MasterAddress.ProvinceID ) AS seq

				FROM            dbo.[User] 
				INNER JOIN		dbo.LinkMasterContactUser ON dbo.[User].UserID = dbo.LinkMasterContactUser.UserID 
				INNER JOIN		dbo.MasterContact 
						ON		dbo.LinkMasterContactUser.MasterContactID = dbo.MasterContact.MasterContactID 
				INNER JOIN		dbo.LinkMasterSupplierContact 
						ON		dbo.MasterContact.MasterContactID = dbo.LinkMasterSupplierContact.MasterContactID 
				INNER JOIN		dbo.LinkMasterSupplierAddress 
						ON		dbo.LinkMasterSupplierContact.MasterSupplierID = dbo.LinkMasterSupplierAddress.MasterSupplierID 
				INNER JOIN		dbo.MasterAddress 
						ON		dbo.LinkMasterSupplierAddress.MasterAddressID = dbo.MasterAddress.MasterAddressID
					   AND		dbo.MasterAddress.IsPreferred =1
				INNER JOIN		dbo.MDProvince 
						ON dbo.MasterAddress.ProvinceID = dbo.MDProvince.ProvinceID
						and dbo.[User].IsActive = 1
						) B
		WHERE  B.seq = 1
			
		UNION

		SELECT DISTINCT dbo.[User] .UserID,NULL AS MasterSupplierID,NULL AS ProvinceID,NULL AS Province,null  as seq,NULL AS OrganOfState
		FROM            dbo.[User] 
		WHERE userid not in (SELECT UserID FROM LinkMasterContactUser)
		and isactive = 1;
		
		insert into #AllUsers (UserID, MasterSupplierID, ProvinceID, Province,seq,OrganOfState)
		select UserID, null, null, null,null,null
		from dbo.[user] 
		where userid not in (select userid from #AllUsers )
		and isactive = 1


		UPDATE     a 
		   SET     a.OrganOfState = 1
	      FROM     #AllUsers a 
    INNER JOIN     LinkOrganOfStateUser b 
			ON     a.UserID = b.UserID;

		 WITH CALC AS
		 (

		  SELECT	COUNT(UserID) AS [USERS], 
					OrganOfStateUser = (SELECT SUM(ISNULL(OrganOfState ,0))),
					[Registered Users] =(SELECT COUNT(UserID) FROM #AllUsers) ,
					PROVINCEID,
					PROVINCE
		    FROM    #AllUsers
		GROUP BY    ProvinceID,PROVINCE

		 ),CALCTOLAST  AS 
		 (
		 SELECT		PROVINCEID, 
					PROVINCE, 
					[Users],
					OrganOfStateUser,
					[Registered Users]
		 FROM       CALC
	 GROUP BY       ProvinceID,PROVINCE,users,OrganOfStateUser,[Registered Users]
		), BowOut AS 
		(
		SELECT		PROVINCEID, 
					PROVINCE,
					[Users] -  OrganOfStateUser as [Users] ,
					OrganOfStateUser,
					[Registered Users], 
					[Users]  as overallusers
					FROM CALCTOLAST
					GROUP BY  ProvinceID,PROVINCE,users,OrganOfStateUser,[Registered Users]
		)
		SELECT		PROVINCEID,  
					CASE WHEN Province IS NULL THEN'Unknown' ELSE Province END AS PROVINCE,
					[Users],
					OrganOfStateUser as [Organ Of State User],
					[Registered Users],
					CONVERT(varchar, CONVERT(decimal(18,2),
					 100.0 *(cast(overallusers AS NUMERIC(18,0))/cast([Registered Users] AS NUMERIC(18,0))))) + '%' AS Percentage,  
					 overallusers AS [Users Combined]
					FROM BowOut
					GROUP BY  ProvinceID,PROVINCE,users,OrganOfStateUser,[Registered Users],overallusers
					ORDER BY ProvinceID DESC;

    END
GO
