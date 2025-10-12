USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTHourlySupplierLoginPreviousday]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTHourlySupplierLoginPreviousday]  
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
   
	DECLARE @xml NVARCHAR(MAX) 
	DECLARE @body NVARCHAR(MAX)
	DECLARE @ContentsEmail NVARCHAR(MAX)

  
	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za; adolf.mapadimeng@treasury.gov.za; ntokozo.ngwenya@treasury.gov.za ;' 
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za;'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END


	DECLARE @OrganOfStateLogin table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	OptionID int ,
	HourLogged int,
	OrganOfSate VARCHAR(MAX),
	LoginTime DateTime)

	DECLARE @OrganOfStateLoginResults table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	OrganOfStare VARCHAR(MAX),
	Hourss decimal(18,2) ,
	Total decimal(18,2),
	Failled decimal(18,2),
	FailedPerc decimal(18,2),
	Success decimal(18,2),
	SuccessPerc decimal(18,2))
	 
	INSERT INTO @OrganOfStateLogin (OptionID, HourLogged, LoginTime) 	
	SELECT  1, datepart(hour,l.Date) as HourLogged, l.Date
	FROM MasterSupplierDetail msd 
		INNER JOIN [dbo].[LinkMasterSupplierUser] lmsu ON lmsu.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
		INNER JOIN ContactDetails C ON C.UserID = lmsu.UserID
		INNER join LinkUserRole rr on rr.UserID= lmsu.UserID
		INNER JOIN UserRole r on r.RoleID = rr.RoleID
		INNER JOIN [user] u on u.UserID=  C.UserID
		INNER JOIN [Log] l ON l.Email = c.Email   
	WHERE	
	(
		( l.Thread = 'ERROR' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:AutenticateUser'
		) 
	OR
		( l.Thread = 'Warning' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:ValidateOTP'
		)  
	OR
		( l.Thread = 'Warning' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:AutenticateUser'
		)
	OR
		( l.Thread = 'Success' 
		  AND l.Logger = 'CentralSupplierDataBase.Web.Helpers.EMail.SendEmail'
		)
	)   AND CAST(l.Date AS DATE) = DATEADD(day, -1, CAST(GETDATE() AS date))
		AND  u.UserID NOT IN (SELECT   
								u.UserID 
								FROM MDGovernmentType A 
									INNER JOIN LinkOrganOfStateUser B ON A.GovernmentTypeID = B.OrganOfStateID
									INNER JOIN ContactDetails C ON C.UserID = B.UserID
									inner join LinkUserRole rr on rr.UserID=b.UserID
									INNER JOIN UserRole r on r.RoleID = rr.RoleID
									INNER JOIN [user] u on u.UserID =  C.UserID)


	INSERT INTO @OrganOfStateLogin (OptionID, HourLogged, LoginTime) 	
	SELECT   
	DISTINCT 2, datepart(hour, l.Date) as HourLogged, l.Date
	FROM MasterSupplierDetail msd 
		INNER JOIN [dbo].[LinkMasterSupplierUser] lmsu ON lmsu.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
		INNER JOIN ContactDetails C ON C.UserID = lmsu.UserID
		INNER join LinkUserRole rr on rr.UserID= lmsu.UserID
		INNER JOIN UserRole r on r.RoleID = rr.RoleID
		INNER JOIN [user] u on u.UserID=  C.UserID
		INNER JOIN [Log] l ON l.Email = c.Email   
	WHERE	
	(	  
		 l.Thread = 'Success' 
		 AND l.Logger = 'CentralSupplierDatabase.Business::Authorization:AutenticateUser'
		 AND L.Message LIKE '%Logged-in successfully%'
    )    AND CAST(l.Date AS DATE) = DATEADD(day, -1, CAST(GETDATE() AS date))
	    AND u.UserID NOT IN (SELECT   
								u.UserID 
								FROM MDGovernmentType A 
									INNER JOIN LinkOrganOfStateUser B ON A.GovernmentTypeID = B.OrganOfStateID
									INNER JOIN ContactDetails C ON C.UserID = B.UserID
									inner join LinkUserRole rr on rr.UserID=b.UserID
									INNER JOIN UserRole r on r.RoleID = rr.RoleID
									INNER JOIN [user] u on u.UserID =  C.UserID)

	

	INSERT INTO @OrganOfStateLoginResults (Hourss, Total, Failled,
	FailedPerc ,Success , SuccessPerc)
	SELECT 
		    HourLogged,
			(SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END))  
			+
			SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END))) AS Total, 
			SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END)) AS FailedLoggin,

			(CASE WHEN

			((SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END))  
			+
			SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END)))) > 0

			THEN 
			SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END)) /
			((SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END))  
			+
			SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END)))) --) * 100
			ELSE
			0
			END),

			SUM(	(CASE WHEN OptionID = 2 THEN 1 ELSE 0 END)) AS PassedLoggin	,

			(CASE WHEN

			((SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END))  
			+
			SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END)))) > 0

			THEN 
			(SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END)) /
			((SUM (	(CASE WHEN (OptionID = 1) THEN 1 ELSE 0 END))  
			+
			SUM (	(CASE WHEN (OptionID = 2) THEN 1 ELSE 0 END)))) ) * 100
			ELSE
			0
			END)
	FROM @OrganOfStateLogin 
	GROUP BY HourLogged ORDER BY HourLogged DESC

	DECLARE @AfterOfficeHour as int
	DECLARE @DuringOfficeHour as int
	DECLARE @TotalHours as int


	 DECLARE @Header NVARCHAR(MAX) 

	DECLARE @RESULTS NVARCHAR(MAX)

	
IF EXISTS(SELECT 1 FROM @OrganOfStateLoginResults)
	BEGIN


	SET @RESULTS = CAST(( SELECT cast(Hourss as int) as 'td'
			   ,'' , cast(Total as int) as 'td'
			   ,'' , cast(Failled as int)  as 'td'
			   ,'' , cast(CONVERT(DECIMAL(10, 2), (Failled/Total) * 100) as int) as 'td'	 
			   ,'' , cast(Success as int) as 'td'
			   ,'' , cast(CONVERT(DECIMAL(10, 2), (Success/Total) * 100) as int)  as 'td'	
	FROM @OrganOfStateLoginResults b
	FOR XML PATH('tr'), ELEMENTS) AS NVARCHAR(MAX))


	SELECT @AfterOfficeHour  = SUM( cast(Total as int))  FROM @OrganOfStateLoginResults WHERE Hourss BETWEEN 7 AND 17

	SELECT @TotalHours  = SUM(cast(Total as int)) FROM @OrganOfStateLoginResults 

	SELECT @DuringOfficeHour  = SUM(cast(Total as int))  FROM @OrganOfStateLoginResults WHERE Hourss NOT BETWEEN 7 AND 17
	   	

		
	SET @ContentsEmail = '<div>
						  <strong>Office hours Total: &nbsp;</strong> '+ cast(CASE WHEN @AfterOfficeHour IS NULL THEN 0 ELSE @AfterOfficeHour END  as nvarchar(max)) +' <br/>
						  <strong>After hours Total	: &nbsp;</strong> '+ cast(CASE WHEN @DuringOfficeHour IS NULL THEN 0 ELSE @DuringOfficeHour END  as nvarchar(max)) +' <br/>
						  <strong>Total for the day	: &nbsp;</strong> '+ cast(CASE WHEN @TotalHours IS NULL THEN 0 ELSE @TotalHours END  as nvarchar(max)) +' <br/>
						  </div>
						  <br/>'
	SET @ContentsEmail = @ContentsEmail +
			'<table border=1>  
			<tr> 
			<th>Hour</th> 
			<th>Total</th>
			<th>Failed</th> 
			<th>FailedPerc %</th>
			<th>Success</th>
			<th>SuccessPerc %</th>
			</tr>
			'    
	SET @ContentsEmail = @ContentsEmail + @Results +'</table>'

	
	DECLARE @bodyMsg nvarchar(max)
	DECLARE @subject nvarchar(max)
	DECLARE @tableHTML nvarchar(max)
 
	SET @subject = 'Hourly Supplier Login Stats for previous day -  '+ FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') 
   
	EXEC msdb.dbo.sp_send_dbmail 			
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,		 
	@subject = @subject,
	@body = @ContentsEmail,
	@body_format = 'HTML'

	END
ELSE 
	BEGIN

		-- Generate email body
			SET @body = N'<html><body><H2> No Record Found for the Previous Day... </H2><table style="border-collapse: collapse; border: 1px solid black;">';

			SET @body += N'</body></html>';

			SET @subject = 'Hourly Supplier Login Stats for previous day -   '+ FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') 
	 
			EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail', 
			@recipients= @emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;

	END



END
GO
