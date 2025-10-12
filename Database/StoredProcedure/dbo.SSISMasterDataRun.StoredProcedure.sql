USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SSISMasterDataRun]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name> Thuli Chamane
-- Create date: <Create Date,,>2016-08-18
-- Description:	<Description,,>Determine if master data should be created 
-- exec SSISMasterDataRun 'Daily'
-- =============================================
CREATE PROCEDURE [dbo].[SSISMasterDataRun]
	-- Add the parameters for the stored procedure here
	@FileType varchar(30)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
					IF OBJECT_ID('tempdb..#CheckValidityOfMD') IS NOT NULL
					DROP TABLE #CheckValidityOfMD;

	DECLARE	 @RunProcessFlag INT


		IF  upper(@FileType) = 'FULL'
		BEGIN 
	
			SET @RunProcessFlag = 1
			SELECT @RunProcessFlag as RunProcessFlag

		END 
		IF  upper(@FileType) = 'DAILY'
		BEGIN



									SELECT OBJECT_NAME(OBJECT_ID) AS TableName, COUNT(OBJECT_NAME(OBJECT_ID))AS COUNTING
									INTO #CheckValidityOfMD
									FROM sys.dm_db_index_usage_stats
									WHERE OBJECT_NAME(OBJECT_ID) is not null
									AND  OBJECT_NAME(OBJECT_ID) LIKE 'MD%'
									AND CONVERT(VARCHAR,last_user_update, 23) = CONVERT(VARCHAR, GETDATE()-1, 23)
									AND OBJECT_NAME(OBJECT_ID)IN (SELECT NAME FROM [dbo].[SSISMasterDataShare])
									GROUP BY OBJECT_NAME(OBJECT_ID)

			DECLARE @AnyChanges INT = (SELECT count(COUNTING)
										FROM #CheckValidityOfMD)

			SET @RunProcessFlag = ( SELECT CASE WHEN @AnyChanges > 0 THEN 1 WHEN  @AnyChanges = 0 THEN 0 END ) 
			SELECT @RunProcessFlag as RunProcessFlag

					IF OBJECT_ID('tempdb..#CheckValidityOfMD') IS NOT NULL
					DROP TABLE #CheckValidityOfMD;

		END
END

GO
