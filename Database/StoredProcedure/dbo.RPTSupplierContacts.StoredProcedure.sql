USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierContacts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Contacts Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierContacts]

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

			IF OBJECT_ID('tempdb..#SupplierCont') IS NOT NULL
				DROP TABLE #SupplierCont;
			IF OBJECT_ID('tempdb..#SupplierContPvt') IS NOT NULL
				DROP TABLE #SupplierContPvt;

		-- Get Data --
				-- Get Data --
  SELECT  mc.MasterContactID,
			   CAST((SELECT STUFF(
									 (SELECT ',' + mdcontype.Name
						                FROM LinkMasterContactType mascontype
						                JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = mascontype.ContactTypeID
						               WHERE mascontype.MasterContactID = MC.MasterContactID
						               GROUP BY mdcontype.Name
						               ORDER BY mdcontype.Name
					                 FOR XML PATH('')), 1, 1, '')) AS VARCHAR(800)
					) 
					ContactType,
						              
					               
				
				 CASE WHEN mc.IsPreferred = 0 THEN 'No'  
					WHEN mc.IsPreferred ='' THEN NULL 
					ELSE 'Yes' END AS IsPreferred,
				 case when mc.Name = '' then null else mc.name end as  Name,
				 case when mc.Surname = '' then null else mc.surname end as Surname,
				 case when mdidt.Name = 'Not Applicable' then null else mdidt.Name end as   IDType,
				  CASE WHEN  mc.SAIDNumber = '' 
					THEN NULL ELSE mc.SAIDNumber END AS SAIDNumber,
				 CASE WHEN  mc.ForeignIDNumber = '' 
					THEN NULL ELSE mc.ForeignIDNumber END AS ForeignIDNumber,
				 CASE WHEN  mc.ForeignPassportNumber = '' 
					THEN NULL ELSE mc.ForeignPassportNumber END AS ForeignPassportNumber,
				 CASE WHEN  mc.WorkPermit = '' 
					THEN NULL ELSE mc.WorkPermit END AS WorkPermit,
				 CASE WHEN mc.[IsActive]= 0 THEN 'Inactive' 
					  WHEN mc.[IsActive]= '' THEN NULL 
					   WHEN mc.[IsActive]= 1 THEN 'Active' END AS [Status],
				 mdpc.Name AS PreferredCommunicationMethod ,
				 CASE WHEN  mc.PreferCellphone  = 0 
					THEN NULL  WHEN mc.PreferCellphone ='' 
					THEN NULL ELSE 'Yes' END AS PreferCellphone,
				 CASE WHEN  mc.PreferEmail  = 0 
					THEN NULL  WHEN  mc.PreferEmail='' 
					THEN NULL ELSE 'Yes' END AS PreferEmail,
				 CASE WHEN  mc.PreferFax  = 0 
					 THEN NULL  WHEN mc.PreferFax = '' 
					 THEN NULL ELSE 'Yes' END AS PreferFax,
				 CASE WHEN  mc.PreferPostal  = 0 
					THEN NULL  WHEN  mc.PreferPostal='' 
					THEN NULL ELSE 'Yes' END AS PreferPostal,
				 CASE WHEN  mc.PreferSMS  = 0 
					THEN NULL  WHEN mc.PreferSMS='' 
					THEN NULL ELSE 'Yes' END AS PreferSMS,
				 CASE WHEN  mc.PreferTelephone  = 0 
				 THEN NULL  WHEN mc.PreferTelephone='' 
					THEN NULL ELSE 'Yes' END AS PreferTelephone,
				 CASE WHEN  mc.EmailAddress  = '' 
					THEN NULL ELSE mc.EmailAddress END AS EmailAddress,
				 CASE WHEN mc.TelephoneNumber  = '' 
					THEN NULL ELSE mc.TelephoneNumber END AS TelephoneNumber,
				 CASE WHEN mc.CellphoneNumber = '' 
					THEN NULL ELSE mc.CellphoneNumber END AS CellphoneNumber,
				 CASE WHEN mc.FaxNumber = '' 
					THEN NULL ELSE mc.FaxNumber END AS FaxNumber,
				 CASE WHEN mc.TollFreeNumber = '' 
					THEN NULL ELSE mc.TollFreeNumber END AS TollFreeNumber, 
				 CASE WHEN mc.WebsiteAddress = '' 
					THEN NULL ELSE mc.WebsiteAddress END AS WebsiteAddress,
				CASE WHEN lmst.ContactTypeID = 4 then mc.FundingPartnerLegalName
					 ELSE NULL END AS LegalName,
				 CASE WHEN mc.CSDUser = 0 THEN 'No'  
					  WHEN mc.CSDUser ='' THEN NULL 
					  WHEN mc.CSDUser =1 THEN 'Yes' END AS CSDUser,
				 cdc.Email AS CreatedUser,
				 convert(varchar, mc.CreatedDate,113) AS CreatedDate,
				 cde.Email AS EditUser,
				convert(varchar,  mc.EditDate,113) AS EditDate
				,mc.IsPrivate 
			
		     
			INTO #SupplierCont
			   FROM  [dbo].[MasterContact] mc  (nolock)
		 INNER JOIN  [dbo].[LinkMasterSupplierContact] lmsc
				ON   mc.MasterContactID = lmsc.MasterContactID
		 INNER JOIN   (SELECT
                             [MasterSupplierIdentificationID], SupplierNumber
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                       MasterSupplierIdentificationID = @SupplierIdentificationID
                       AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
					  and	
					   SupplierNumber = @SupplierNumber

                   ) msi ON msi.[MasterSupplierIdentificationID] = lmsc.MasterSupplierID
		INNER JOIN MasterSupplierDetail msd 
				ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK)
				ON   cdc.UserID = mc.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK)
				ON   cde.UserID = mc.EditUserID
		 INNER JOIN  [dbo].[MDIDType] mdidt WITH (NOLOCK)
				ON   mdidt.IDTypeID = mc.IDTypeID
		 LEFT JOIN  [dbo].[MDPreferredCommunicationMethod] mdpc WITH (NOLOCK)
				ON   mdpc.PreferredCommunicationMethodID = mc.PreferredCommunicationMethodID
		 LEFT JOIN   LinkMasterContactType lmst 
				ON   lmst.MasterContactID = mc.MasterContactID
				AND  LMST.ContactTypeID = 4
				where  mc.IsPrivate<> 1 
				and mc.[IsActive] = 1
			


		-- Pivot Data --
			SELECT   
			  [MasterContactID], TempPivot.Property, TempPivot.Value 
			INTO  #SupplierContPvt
			FROM   
			  (SELECT   [MasterContactID],
			            CONVERT(SQL_VARIANT,ContactType) AS [Contact type],
						CONVERT(SQL_VARIANT,[IsPreferred]) AS [Is this your preferred Contact?],
						CONVERT(SQL_VARIANT,[Name]) AS [Name(s)],
						CONVERT(SQL_VARIANT,[Surname]) AS [Surname] ,
						CONVERT(SQL_VARIANT,[IDType]) AS [Identification type] ,
						CONVERT(SQL_VARIANT,SAIDNumber) AS [South African identification number] ,
						CONVERT(SQL_VARIANT,ForeignIDNumber) AS [Foreign identification number],
						CONVERT(SQL_VARIANT,ForeignPassportNumber) AS  [Foreign passport number],
						CONVERT(SQL_VARIANT,WorkPermit) AS [Work Permit Number],
						CONVERT(SQL_VARIANT,PreferredCommunicationMethod) AS [Preferred communication method] ,
						CONVERT(SQL_VARIANT,PreferCellphone) AS [Prefer communication via cellphone],
						CONVERT(SQL_VARIANT,PreferEmail ) AS [Prefer communication via email ],
						CONVERT(SQL_VARIANT,PreferFax ) AS [Prefer communication via fax],
						CONVERT(SQL_VARIANT,PreferPostal ) AS [Prefer communication via postal],
						CONVERT(SQL_VARIANT,PreferSMS ) AS [Prefer communication via sms],
						CONVERT(SQL_VARIANT,PreferTelephone ) AS [Prefer communication via telephone],
						CONVERT(SQL_VARIANT,[EmailAddress]) AS [Email address],
						CONVERT(SQL_VARIANT,TelephoneNumber) AS [Telephone number]  ,
						CONVERT(SQL_VARIANT,CellphoneNumber) AS [Cellphone number] ,
						CONVERT(SQL_VARIANT,FaxNumber) AS [Fax number],
						CONVERT(SQL_VARIANT,TollFreeNumber) AS [Toll free number] ,
						CONVERT(SQL_VARIANT,WebsiteAddress) AS [Website address],
						CONVERT(SQL_VARIANT,LegalName) AS [Supplier legal name],
						CONVERT(SQL_VARIANT,CSDUser) AS [Do you want this contact to also be a CSD user ?],
						--CONVERT(SQL_VARIANT,[Status]) AS  [Status],
						CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
						CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
						CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
						CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
			   FROM #SupplierCont) Person
			  UNPIVOT (Value For Property In (
						[Contact Type],
						[Is this your preferred Contact?],
						[Name(s)],
						[Surname] ,
						[Identification Type] ,
						--[South African Identification Number] ,
						--[Foreign Identification Number],
						--[Foreign Passport Number],
						--[Work Permit Number],
						[Preferred Communication Method] ,
						[Prefer communication via cellphone],
						[Prefer communication via email ],
						[Prefer communication via fax],
						[Prefer communication via postal],
						[Prefer communication via sms],
						[Prefer communication via telephone],
						[Email Address],
						[Telephone Number]  ,
						[Cellphone Number] ,
						[Fax Number],
						[Toll Free Number] ,
						[Website Address],
						[Do you want this contact to also be a CSD user ?],
						[Supplier legal name],
						--[Status],
						[Created by],
						[Created Date],
						[Edit by],
						[Edit Date])) AS TempPivot;

		-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterContactID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterContactID]) AS B,
					  [MasterContactID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterContactID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterContactID] ORDER BY (SELECT 0)) AS SR,
										  [MasterContactID],
										  Property,
										  Value
								   FROM
										  #SupplierContPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS (
			SELECT 
						CTE1.MasterContactID, 
						CTE1.B,
						CTE1.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			LEFT JOIN   CTE AS CTE2
						ON     CTE2.C = 2
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.MasterContactID,
						CTE2.B,
						CTE2.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			RIGHT JOIN   CTE AS CTE2
						ON     CTE1.C = 1
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE2.C = 2
			UNION
			SELECT DISTINCT CTE.MasterContactID,
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),
		CTEContType AS (
			SELECT   sct.[MasterContactID], 
			        'CONTACT ' + CAST(CTEWITHBLANKS.B AS varchar)  AS [CONTACTTYPE] , 
					'' AS Col2, 
					'' AS Col3, 
					'' AS Col4, 
					'' AS Col5, 
					'' AS Col6, 
					'' AS Col7 
			FROM	#SupplierCont sct 
		INNER JOIN CTEWITHBLANKS 
				ON sct.MasterContactID = CTEWITHBLANKS.MasterContactID
		),
		FinalCTE AS (
		SELECT DISTINCT
					CTEContType.[MasterContactID],
					0 AS B,
					0 AS R,
					[ContactType] AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEContType
		INNER JOIN CTEWITHBLANKS
				ON CTEContType.[MasterContactID] = CTEWITHBLANKS.[MasterContactID]
		UNION
		SELECT	[MasterContactID],
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
		)
	
		SELECT
			Col1Property,	
			 Ba,
			Col1Val,
			Blank,
			Col2Property,
			Bi,
			Col2Val
		FROM	FinalCTE


		ORDER BY	[MasterContactID],B,R




			-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#SupplierCont') IS NOT NULL
				DROP TABLE #SupplierCont;
			IF OBJECT_ID('tempdb..#SupplierContPvt') IS NOT NULL
				DROP TABLE #SupplierContPvt;



			-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#SupplierCont') IS NOT NULL
				DROP TABLE #SupplierCont;
			IF OBJECT_ID('tempdb..#SupplierContPvt') IS NOT NULL
				DROP TABLE #SupplierContPvt;

    END
GO
