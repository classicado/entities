USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTResponseAndAwardInformation2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTResponseAndAwardInformation] 3227, 265, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTResponseAndAwardInformation2] @RFQ_Number = 'TESTSIZE0004'
-- =============================================
Create   PROCEDURE [dbo].[RPTResponseAndAwardInformation2]  
	 @LoggedUser INT = NULL
	 ,@RFQ_Number varchar(50) =NULL
	--,@RFQID  INT = NULL
	,@StartDate DATETIME= NULL
	,@EndDate   DATETIME= NULL 
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and Deleted = 0  )  -- Newly implimented varibale.....
	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 

	 
SELECT 
        l.[LinkSupplierRFQID],
        l.[RFQID],
        l.[MasterSupplierIdentificationID],
        l.[MDSupplierRFQStatusID],
--		l.[EmailAddress],
       (select (STUFF((select ', ' + EmailAddress from MasterContact MC inner join LinkRFQInvitationRecipient LSM on LSM.MasterContactID = MC.MasterContactID where LSM.RFQID = l.RFQID and LSM.SupplierNumber = msi.SupplierNumber
        FOR XML PATH('')
        ), 1, 2, '')
       ) )AS 'EmailAddress',          
        l.[CreatedUserID],
        l.[EditUserID],
        convert(varchar, l.[EditDate], 20) as 'EditDate',
        l.[Deleted],
				( Case 
			when l.[RFQAwarded] = 1 then 'Yes'
			when l.[RFQAwarded] = 0 then 'No'
			ELSE ''
		   END
		) as 'RFQAwarded',
		( Case 
			when l.[Awarded] = 1 then 'Yes'
			when l.[Awarded] = 0 then 'No'
			ELSE ''
		   END
		) as 'Awarded',
		( Case 
			when l.[ResponseReceived] = 1 then 'Yes'
			when l.[ResponseReceived] = 0 then 'No'
			ELSE ''
		   END
		) as 'ResponseReceived',
        'R' + cast(format(l.[PriceQuoted], 'N', 'en-US') as varchar(20)) as 'PriceQuoted', 
		l.SupplierNumber,
		l.TradingName,
		l.LegalName,
		--c.Email as 'EditedUser'
		( Case 
		when l.[Awarded] = 1 THEN
		(select top 1 cdd.Email
		FROM [RFQLog]  rl
		inner join ContactDetails cdd on cdd.UserID = rl.EditUserID 
		WHERE 	rl.RFQID =@RFQID and rl.Deleted= 0 AND l.[Awarded] =1
		ORDER BY rl.[EditDate] DESC--r.RFQID
		)ELSE
		c.Email 
		END
		) as 'EditedUser'
	FROM
        [LinkSupplierRFQLog] l 
		INNER JOIN MDSupplierRFQStatus s on s.MDSupplierRFQStatusID = l.MDSupplierRFQStatusID 
		INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = l.MasterSupplierIdentificationID
		INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		LEFT JOIN MDMyRFQNoResponseReason r on r.ReasonID = l.ReasonForNoResponseID
		inner join ContactDetails c on c.UserID = l.EditUserID 
	 WHERE
		l.RFQID = @RFQID and l.Deleted = 0
	ORDER BY
		l.[EditDate] DESC
	  
	  
END

--select * from LinkSupplierRFQLog l where l.RFQID =3397  order by l.EditDate desc
GO
