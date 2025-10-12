USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SSISMasterDataAutomation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ======================================================
-- Author:		Thuli Chamane
-- Create date: 2016-08-10
-- Description:	
-- Usage:		EXEC  [dbo].[SSISMasterDataAutomation] 'Daily','G:\DatabaseScripts\MDXML\'


-- Altered by:		Hlayiseka Makaringi
-- Create date: 2022-04-28
-- Description:	To exclude TFS Number for MD tables
-- Usage:		EXEC  [dbo].[SSISMasterDataAutomation] 'Daily','G:\DatabaseScripts\MDXML\'
-- =======================================================
CREATE PROCEDURE [dbo].[SSISMasterDataAutomation]
  @FileType varchar(30),@CreatePath varchar(400)
AS
BEGIN
	-- To allow advanced options to be changed.
EXEC sp_configure 'show advanced options', 1
 
-- To update the currently configured value for advanced options.
RECONFIGURE

-- To enable the feature.
EXEC sp_configure 'xp_cmdshell', 1

-- To update the currently configured value for this feature.
RECONFIGURE



SET NOCOUNT ON;
SET transaction isolation level read uncommitted;


	TRUNCATE TABLE [SSISMasterDataStaging]

	Declare @TempMD table
	(
	TableName varchar(100) null
	)


	IF  upper(@FileType) = 'DAILY'
	BEGIN

				Insert into @TempMD (TableName)
				SELECT OBJECT_NAME(OBJECT_ID) AS TableName
				FROM sys.dm_db_index_usage_stats
				WHERE OBJECT_NAME(OBJECT_ID) is not null
				AND  OBJECT_NAME(OBJECT_ID) LIKE 'MD%'
				AND CONVERT(VARCHAR,last_user_update, 23) = CONVERT(VARCHAR, GETDATE()-1, 23)--CONVERT(VARCHAR, GETDATE()-1, 23)

				DELETE FROM @TempMD WHERE TableName not in (SELECT name FROM [dbo].[SSISMasterDataShare])
	

	 END 
	 IF  upper(@FileType) = 'FULL'
	 BEGIN

					Insert into @TempMD (TableName)
					SELECT table_name AS TableName
					FROM information_schema.tables 
					WHERE table_name LIKE'MD%'

			 DELETE FROM @TempMD WHERE TableName NOT IN (SELECT name FROM [dbo].[SSISMasterDataShare])

	 END


	  Declare @Date DATE = (select CONVERT(VARCHAR, GETDATE(), 23))
	 Declare @DateChange VARCHAR(500) = (SELECT replace(@Date,'-','_'))

	 Insert into [dbo].[SSISMasterDataStaging] ([MasterDataStagingID],[Name])
	 select ROW_NUMBER()  OVER (ORDER BY TableName) AS RowID,TableName from @TempMD


	 ------------============================  Continue from here


	BEGIN
			 DECLARE @cola INT = (SELECT MIN(MasterDataStagingID) FROM SSISMasterDataStaging)
			 DECLARE @maxrow INT = (SELECT MAX(MasterDataStagingID)+1 FROM SSISMasterDataStaging)
			 DECLARE @TableName varchar(300)
			 DECLARE @colaRawName varchar(300)

			WHILE (@cola < @maxrow)
			BEGIN
			 BEGIN


				
 DECLARE @FileName VARCHAR(500)
 DECLARE @MDTableName VARCHAR(500)
 DECLARE @DatabaseName VARCHAR(500) = (SELECT DB_NAME() AS [Current Database])   

set @MDTableName = (select Name from SSISMasterDataStaging where MasterDataStagingID = @cola);

 DECLARE @SQLCmd   VARCHAR(4000)
 DECLARE @MDTableNameA VARCHAR(500) = (select @MDTableName+'XML')
 Declare @DateUse VARCHAR(500) = (select  @CreatePath + @MDTableNameA+ '_'+ @DateChange+'_01.xml')



 select @Date
 select @DateChange
 select @DateUse


SELECT  @FileName = @DateUse
 SELECT  @DateUse

 -- in this command, we are making sure there is only one ROOT node
 --SELECT * FROM MDBBBEECodeType  FOR XML PATH('MDBBBEECodeType'), ROOT('CSD'), ELEMENTS XSINIL, TYPE
 IF @MDTableName = 'MDBBBEESANASVerificationAgencies'
 BEGIN
    SELECT  @SQLCmd = 'bcp ' +
                          '"SELECT SanasVerificationAgencyID,Name,Code,Status,IsActive,EffectiveDate  ' +
                         ' FROM '+@DatabaseName+'.dbo.'+ @MDTableName +
                         ' FOR XML PATH('''+@MDTableName+'''), ROOT(''CSDMasterData''), ELEMENTS XSINIL, TYPE"' +
                   ' queryout '  +
                   @FileName +
                   ' -w -T -S' + @@SERVERNAME ;
 END
 ELSE
 IF @MDTableName = 'MDAccreditationBody'
 BEGIN
    SELECT  @SQLCmd = 'bcp ' +
 '"SELECT ParentAccreditationBodyID,Name,Description,ServiceURL,IsVerificationNeeded,IsActive,Selectable,Code,AccreditationNumberLabel,AccreditationBodyID ' +
    ' FROM '+@DatabaseName+'.dbo.'+ @MDTableName +
                         ' FOR XML PATH('''+@MDTableName+'''), ROOT(''CSDMasterData''), ELEMENTS XSINIL, TYPE"' +
                   ' queryout '  +
                   @FileName +
                   ' -w -T -S' + @@SERVERNAME ;
 END
 ELSE
 IF @MDTableName = 'MDSANASBBBEEVerificationAgency'
 BEGIN
    SELECT  @SQLCmd = 'bcp ' +
 '"SELECT SANASBBBEEVerificationAgencyID,Name,Code,VerificationRegulator,PracticeNumber,IsActive,EffectiveDate ' +
    ' FROM '+@DatabaseName+'.dbo.'+ @MDTableName +
                         ' FOR XML PATH('''+@MDTableName+'''), ROOT(''CSDMasterData''), ELEMENTS XSINIL, TYPE"' +
                   ' queryout '  +
                   @FileName +
                   ' -w -T -S' + @@SERVERNAME ;
 END	

 ELSE
 IF @MDTableName = 'MDRestrictedSuppliers'
 BEGIN
    SELECT  @SQLCmd = 'bcp ' +
 '"SELECT Name,Code,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,IsActive,EffectiveDate,DataIssue,EDitDate,RestrictedSupplierID ' +
    ' FROM '+@DatabaseName+'.dbo.'+ @MDTableName +
                         ' FOR XML PATH('''+@MDTableName+'''), ROOT(''CSDMasterData''), ELEMENTS XSINIL, TYPE"' +
                   ' queryout '  +
                   @FileName +
                   ' -w -T -S' + @@SERVERNAME ;
 END	

 ELSE
 BEGIN
  SELECT  @SQLCmd = 'bcp ' +
                          '"SELECT *  ' +
                         ' FROM '+@DatabaseName+'.dbo.'+ @MDTableName +
                         ' FOR XML PATH('''+@MDTableName+'''), ROOT(''CSDMasterData''), ELEMENTS XSINIL, TYPE"' +
                   ' queryout '  +
                   @FileName +
                   ' -w -T -S' + @@SERVERNAME ;
 
 END

 -- display command, for visual  check
 SELECT @SQLCmd AS 'Command to execute'

 -- create the XML file
 EXECUTE master..xp_cmdshell @SQLCmd



				SET @cola = @cola + 1

				END
				IF(@cola = @maxrow)
				BREAK
				 ELSE
				 CONTINUE
				 END


	END



		EXEC sp_configure 'show advanced options', '1'
	RECONFIGURE
-- this disables xp_cmdshell
	EXEC sp_configure 'xp_cmdshell', '0'
	RECONFIGURE


	END
GO
