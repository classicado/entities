USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[BulkFileStatsNotification_Monthly]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 

-- Author:		Ntokozo Ngwenya
-- Create date: 22-01-2024
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 
--EXEC [dbo].[BulkFileStatsNotification_Monthly] 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[BulkFileStatsNotification_Monthly]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 
 
	SET NOCOUNT ON;
	  
		 -- To allow advanced options to be changed.
	EXEC sp_configure 'show advanced options', 1
 
	-- To update the currently configured value for advanced options.
	RECONFIGURE
	 
	-- To enable the feature.
	EXEC sp_configure 'xp_cmdshell', 1
	 
	-- To update the currently configured value for this feature.
	RECONFIGURE
	 


	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
 
	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @body2 NVARCHAR(MAX)
	DECLARE @body3 NVARCHAR(MAX)

 

	DECLARE @filesV2 TABLE (ID INT IDENTITY, col VARCHAR(100),FileName VARCHAR(100), DateCreated VARCHAR(100))
	DECLARE @filesV3 TABLE (ID INT IDENTITY, col VARCHAR(100),FileName VARCHAR(100), DateCreated VARCHAR(100))
	

	DECLARE @DateCreatedFirstFileV2 VARCHAR(100) = '';
	DECLARE @DateCreatedFirstFileV3 VARCHAR(100) = '';



	DECLARE @DateCreatedLastFileV2 VARCHAR(100) = ''; 
	DECLARE @DateCreatedLastFileV3 VARCHAR(100) = ''; 


	--DECLARE @currentYear  VARCHAR(100) =  DATEPART(yyyy, GETDATE())
	--DECLARE @previousMonthDate  DATE =  DATEADD(month, -1, GETDATE())  --DATEADD(month, -1, cast('2021-11-13' as date)) 
	--DECLARE @StartDate  DATE =  DATEADD(DAY, 1, EOMONTH(DATEADD(MONTH, -1, @previousMonthDate)))
	--DECLARE @CutoffDate   DATE =  DATEADD(DAY, -(DAY(DATEADD(MONTH, 1, @previousMonthDate))),DATEADD(MONTH, 1, @previousMonthDate))  


	DECLARE @currentYear  VARCHAR(100) =  DATEPART(yyyy, GETDATE())
	DECLARE @previousMonthDate  DATE =  DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE())-1, 0)  --DATEADD(month, -1, cast('2021-11-13' as date)) 
	DECLARE @StartDate  DATE =  DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE())-1, 0) --First day of previous month
	DECLARE @CutoffDate   DATE =  DATEADD(DAY, -(DAY(DATEADD(MONTH, 1, @previousMonthDate))),DATEADD(MONTH, 1, @previousMonthDate))  




	DECLARE @Stats TABLE(d VARCHAR(100), v2 INT ,v3 INT, newWriter INT, newUpdate INT, newWriterC INT )   
	DECLARE @newWriter TABLE(d VARCHAR(100), cnt INT )  
	DECLARE @newUpdate TABLE(d VARCHAR(100), cnt INT )
	DECLARE @newWriterC TABLE(d VARCHAR(100), cnt INT )
	
 

	declare @PathFilesV2 VARCHAR(100) = '';
	declare @PathFilesV3 VARCHAR(100) = '';
	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za; ntokozo.ngwenya@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za;Jpatterson@npa.gov.za'
		WHEN 'prodcsdsqlv5\sql2012'	THEN 'CSD.Support@treasury.gov.za;Jpatterson@npa.gov.za'
	END

	SET @PathFilesV2 =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'dir \\DEVCSDSQLV1\BulkXML Generation 2.0\\Ver2'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'dir \\testcsdsqlv1\BulkXML\Data\CSD\BulkXML Generation 2.0\Ver2'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'dir \\uatcsdsqlv1\Files\BulkXML Generation 2.0\Ver2'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'dir \\uatcsdsqlv1\Files\BulkXML Generation 2.0\Ver2'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer2'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer2'
		WHEN 'prodcsdsqlv5\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer2'
	END 

	SET @PathFilesV3 =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'dir \\DEVCSDSQLV1\BulkXML Generation 2.0\\Ver3'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'dir \\testcsdsqlv1\BulkXML\Data\CSD\BulkXML Generation 2.0\Ver3'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'dir \\uatcsdsqlv1\Files\BulkXML Generation 2.0\Ver3'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'dir \\uatcsdsqlv1\Files\BulkXML Generation 2.0\Ver3'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer3'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer3'
		WHEN 'prodcsdsqlv5\sql2012'	THEN 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer3'
	END
	
	DELETE FROM @filesV2 WHERE col NOT LIKE ('monthly_'+ @currentYear  +'_%') 
	DELETE FROM @filesV3 WHERE col NOT LIKE ('monthly_'+ @currentYear  +'_%')

	INSERT INTO @filesV2(col) EXECUTE xp_cmdshell @PathFilesV2  
	INSERT INTO @filesV3(col) EXECUTE xp_cmdshell @PathFilesV3  


	/*
	INSERT INTO @filesV1(col) EXECUTE xp_cmdshell 'dir \\ProdCSDDocV1.csd.gov.za\BulkXML'   
	INSERT INTO @filesV2(col) EXECUTE xp_cmdshell 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer2' 
	INSERT INTO @filesV3(col) EXECUTE xp_cmdshell 'dir \\ProdCSDDocV1.csd.gov.za\BulkXMLVer3' 
	*/

	DELETE FROM @filesV2 WHERE col NOT LIKE ('monthly_'+ @currentYear  +'_%') 
	DELETE FROM @filesV3 WHERE col NOT LIKE ('monthly_'+ @currentYear  +'_%')
		
	UPDATE @filesV2 SET DateCreated =  substring(col, 1, PATINDEX('%   %', col)) , FileName= RIGHT(col  ,PATINDEX('% %', REVERSE(col)) -1  )
	UPDATE @filesV3 SET DateCreated =  substring(col, 1, PATINDEX('%   %', col)) , FileName= RIGHT(col  ,PATINDEX('% %', REVERSE(col)) -1  )
	
	UPDATE @filesV2 SET col =  FileName
	UPDATE @filesV3 SET col =  FileName

	select @DateCreatedFirstFileV2 = min(DateCreated)    from @filesV2   where   (col like 'monthly_'+ @currentYear  +'_%')   and ISDATE(DateCreated) = 1   and   cast(DateCreated as Date) >= @CutoffDate 
	select @DateCreatedFirstFileV3 = min(DateCreated)    from @filesV3   where   (col like 'monthly_'+ @currentYear  +'_%')   and ISDATE(DateCreated) = 1   and   cast(DateCreated as Date) >= @CutoffDate 
	
	select @DateCreatedLastFileV2 = max(DateCreated)    from @filesV2   where   (col like 'monthly_'+ @currentYear  +'_%')   and ISDATE(DateCreated) = 1   and   cast(DateCreated as Date) >= @CutoffDate 
	select @DateCreatedLastFileV3 = max(DateCreated)    from @filesV3   where   (col like 'monthly_'+ @currentYear  +'_%')   and ISDATE(DateCreated) = 1   and   cast(DateCreated as Date) >= @CutoffDate 
	

	--Generate dates for the specified period and store into variable table @Stats
	;WITH seq(n) AS 
	(
	  SELECT 0 UNION ALL SELECT n + 1 as n FROM seq
	  WHERE n < DATEDIFF(DAY, @StartDate, @CutoffDate)
	)

	, d(d) AS 
	(
	  SELECT DATEADD(DAY, n, @StartDate) FROM seq
	)
	---Populate dates 
	INSERT INTO @Stats(d,v2,v3,newWriter,newUpdate, newWriterC)
	SELECT FORMAT ( d , 'yyyy_MM_dd') ,0,0,0,0,0
	FROM d
	ORDER BY d
	OPTION (MAXRECURSION 0);
 

	---Populate version2  
	;WITH cteV2   AS 
	(
		SELECT col as FullNamePath , 
			SUBSTRING(col, LEN(LEFT(col, CHARINDEX ('_', col))) + 1, LEN(col) - LEN(LEFT(col, 
			CHARINDEX ('_', col))) - LEN(RIGHT(col, LEN(col) - CHARINDEX ('.', col))) - 1) as FullName 
			,substring(col, 12, PATINDEX('% %', col)) as DateCreated
		FROM @filesV2
		where col like 'monthly_'+ @currentYear  +'_%'   --'monthly_2021_%' 
	) 

	UPDATE  @Stats SET     v2 = Cnt
	FROM    @Stats s 
	INNER JOIN 
			(
				Select SUBSTRING(cteV2.FullName,1,10) as d, count(*) as Cnt
				from cteV2  
				group by SUBSTRING(cteV2.FullName,1,10)
			)AS v
			ON s.d = v.d  

	---Populate version3 
	;WITH cteV3   AS 
	(
		SELECT col as FullNamePath , 
			SUBSTRING(col, LEN(LEFT(col, CHARINDEX ('_', col))) + 1, LEN(col) - LEN(LEFT(col, 
			CHARINDEX ('_', col))) - LEN(RIGHT(col, LEN(col) - CHARINDEX ('.', col))) - 1) as FullName 
			,substring(col, 12, PATINDEX('% %', col)) as DateCreated
		FROM @filesV3
		where col like 'monthly_'+ @currentYear  +'_%'   --'monthly_2021_%' 
	) 
 
	UPDATE  @Stats SET     v3 = Cnt
	FROM    @Stats s 
	INNER JOIN 
		(
			Select SUBSTRING(cteV3.FullName,1,10) as d, count(*) as Cnt
			from cteV3  
			group by SUBSTRING(cteV3.FullName,1,10)
		)AS v
		ON s.d = v.d  


	---Populate supplier added on days  

	INSERT INTO @newWriter (d,cnt)
	SELECT FORMAT (msi.CreatedDate, 'yyyy_MM_dd') as d, count(*)  as Cnt
				FROM MasterSupplierIdentification msi WITH(nolock)
				where msi.CreatedDate > @StartDate   
				group by FORMAT ( msi.CreatedDate, 'yyyy_MM_dd')

	UPDATE @Stats SET  s.newWriter = ss.cnt
	FROM @Stats s
	INNER JOIN @newWriter ss ON ss.d = s.d


	---Populate supplier added and updated on days   
	INSERT INTO @newUpdate (d,cnt)
	SELECT FORMAT ( msi.SupplierEditDate, 'yyyy_MM_dd') as d, count(*)  as Cnt
				FROM  DailySupplierData msi WITH(nolock)
				where msi.SupplierEditDate > @StartDate   
				group by FORMAT ( msi.SupplierEditDate, 'yyyy_MM_dd')
 
	UPDATE @Stats SET  s.newUpdate = ss.cnt
	FROM @Stats s
	INNER JOIN @newUpdate ss ON ss.d = s.d


	---Populate supplier added and updated on days   
	INSERT INTO @newWriterC (d,cnt)
	SELECT FORMAT ( msi.CreatedDate, 'yyyy_MM_dd') as d, count(*)  as Cnt
				FROM MasterCommodity msi WITH(nolock)
				where msi.CreatedDate > @StartDate   
				group by FORMAT ( msi.CreatedDate, 'yyyy_MM_dd')
 
	UPDATE @Stats SET  s.newWriterC = ss.cnt
	FROM @Stats s
	INNER JOIN @newWriterC ss ON ss.d = s.d


	--------------------------------------------------------------------------
	--select * from @Stats
 
 
	SET @xml = CAST(( SELECT 
		d AS 'td'
		,'' , newUpdate AS 'td'
		,'' , newWriter AS 'td'
		,'' , v2 AS 'td'
		
		,'' , newUpdate AS 'td'
		,'' , newWriter AS 'td'
		,'' , v3 AS 'td'
	
		,'' , newUpdate AS 'td'
		,'' , newWriterC AS 'td'
		,'' , v3 AS 'td'

	FROM @Stats  
	 order by d DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body ='<html><body> 
	<table style="width:100%;margin:5;" border =1>  
	<tr><th></th><th colspan="3"> Version 2</th> <th colspan="3"> Version 3</th> <th colspan="3"> Version 3 Commodities</th></tr>  
	<tr><td>Date</td><td>Updated</td><td>Writer</td><td>Generated</td><td>Updated</td><td>Writer</td><td>Generated</td><td>Updated</td><td>Writer</td><td>Generated</td></tr>'
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	 '

	DECLARE @totV2 int = (SELECT COUNT(DISTINCT SupplierNumber) FROM MasterSupplierCommodityBulkFileXMLV2FailedLog
	 WHERE CreatedDate >= DATEADD(DAY, -1, CONVERT(DATE, GETDATE())) 
	 AND  CreatedDate < convert(DATE, GETDATE()));

	 DECLARE @totV3 INT = (SELECT COUNT(DISTINCT SupplierNumber) FROM MasterSupplierCommodityBulkFileXMLV3FailedLog
	 WHERE CreatedDate >= DATEADD(DAY, -1, CONVERT(DATE, GETDATE())) 
	 AND  CreatedDate < convert(DATE, GETDATE()));


	 ------------ The MasterSupplierCommodityBulkFileXMLV2FailedLog 
	SET @xml = CAST(( SELECT 
		CreatedDate AS 'td' 
		,'' , SupplierNumber AS 'td'
		,'' , ErrorMessage AS 'td' 
		FROM MasterSupplierCommodityBulkFileXMLV2FailedLog 
		 WHERE CreatedDate >= DATEADD(DAY, -1, CONVERT(DATE, GETDATE())) 
		AND  CreatedDate < convert(DATE, GETDATE())
		 ORDER BY CreatedDate DESC 
		FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
  
	SET @body2 ='
	<p>
	   <b> Failed Bulk File Supplier Records V2 - Total : '+ CAST( isnull(@totV2,0) as varchar(10))  +'<b> <br>
	   <b> Failed Bulk File Supplier Records V3 - Total : '+ CAST( isnull(@totV3,0) as varchar(10))  +'<b> <br> 
	   <b> Failed Bulk File Commodity Records V3 Commodities - Total : '+ CAST( isnull(@totV3,0) as varchar(10))  +'<b> <br> 
	</p>
	<p>
	 	<b> Date Created First File V2 : '+ isnull(@DateCreatedFirstFileV2,'') +'<b> <br> 
	 	<b> Date Created First File V3 : '+ isnull(@DateCreatedFirstFileV3,'')  +'<b> <br> 
		<b> Date Created First File V3 Commodities : '+ isnull(@DateCreatedFirstFileV3,'')  +'<b> <br> 
	</p> 	
	<p>
	 	<b> Date Created Last File V2 : '+ isnull(@DateCreatedLastFileV2,'')   +'<b> <br> 
	 	<b> Date Created Last File V3 : '+ isnull(@DateCreatedLastFileV3,'')   +'<b> <br> 
		<b> Date Created Last File V3 Commodities : '+ isnull(@DateCreatedLastFileV3,'')   +'<b> <br> 
	</p> 
	<table border = 1>  
	<tr><td colspan="3" style="text-align:center;"> Version 2 </td></tr> 
	<tr>
		<th> CreatedDate </th>
		<th> SupplierNumber </th> 
		<th> ErrorMessage </th>  
	</tr>'     

	IF @xml is null
	BEGIN  
	  SET @xml = '<tr><td colspan="3" style="text-align:center;"> No records </td></tr>';
	END 
	SET @body2 = @body2 + isnull(@xml,'') +'</table> 
	<br><br>'

	-------- The MasterSupplierCommodityBulkFileXMLV3FailedLog
 SET @xml = CAST(( SELECT 
	CreatedDate AS 'td' 
	,'' , SupplierNumber AS 'td'
	,'' , ErrorMessage AS 'td' 
	FROM MasterSupplierCommodityBulkFileXMLV3FailedLog  
	where CreatedDate >= DATEADD(MONTH, -1, convert(date, GETDATE())) 
	 and   CreatedDate < convert(date, GETDATE())
	 order by CreatedDate DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
  
	SET @body3 ='
	<br>
	<table border = 1> 
	<tr><td colspan="3" style="text-align:center;"> Version 3 </td></tr> 
	<tr>
		<th> CreatedDate </th>
		<th> SupplierNumber </th> 
		<th> ErrorMessage </th>  
	</tr>'   
	IF @xml is null
	BEGIN  
	  SET @xml = '<tr><td colspan="3" style="text-align:center;"> No records </td></tr>';
	END 
	 
	SET @body3 = @body3 + isnull(@xml,'') +'</table> 
	<br><br>'

		SET @body = @body + ' <br><br>' 
		+ isnull(@body2,'') 
		+' ' 
		+ isnull(@body3,'') 
		+' ' 
		--+ isnull(@body4,'') 
		+'</body></html>'

	-- SETUP MAIL
 
		DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTML nvarchar(max)
		SET @subject = 'Bulk Files Monthly Stats for '+ FORMAT ( dateadd(MONTH,datediff(day,0,GETDATE()),-1) , 'dd-MM-yyyy')  
 
	--SEND MAIL 
		EXEC msdb.dbo.sp_send_dbmail 
		@profile_name ='DBMail', 
		@recipients= @emailRecipients,
		@subject = @subject,
		@body = @body,
		@body_format = 'HTML' ;

 
		---Disable xp_cmdshell with sp_configure
		-- this turns on advanced options and is needed to configure xp_cmdshell
	EXEC sp_configure 'show advanced options', '1'
	RECONFIGURE
	-- this disables xp_cmdshell
	EXEC sp_configure 'xp_cmdshell', '0' 
	RECONFIGURE
GO
