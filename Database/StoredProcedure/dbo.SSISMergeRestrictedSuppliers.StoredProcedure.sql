USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SSISMergeRestrictedSuppliers]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,> EXEC [dbo].[SSISMergeRestrictedSuppliers]
-- =============================================
CREATE PROCEDURE [dbo].[SSISMergeRestrictedSuppliers]

AS
BEGIN
SET NOCOUNT ON;
BEGIN TRANSACTION;
BEGIN TRY


					IF OBJECT_ID('tempdb..#AlreadyExist') IS NOT NULL
					DROP TABLE #AlreadyExist;
					IF OBJECT_ID('tempdb..#NewlyRestricted') IS NOT NULL
					DROP TABLE #NewlyRestricted;


UPDATE [MDRestrictedSuppliers] SET ISACTIVE = 0 WHERE [IdentificationNumber] NOT IN (SELECT [IdentificationNumber] FROM [SSISRestrictedSuppliers] )



SELECT Name,IdentificationNumber,Reason,CAST(PeriodFrom as date) AS PeriodFrom,CAST(PeriodTo AS DATE) AS PeriodTo ,AuthorisedBy
INTO #AlreadyExist
FROM [SSISRestrictedSuppliers]
WHERE IdentificationNumber  IN ( SELECT IdentificationNumber FROM [MDRestrictedSuppliers])
AND PeriodFrom IS NOT NULL
AND PeriodTo IS NOT NULL


UPDATE A SET
			 A.[Name] = B.[Name]
			,A.[Reason] = B.[Reason]
			,A.[AuthorisedBy] = B.[AuthorisedBy]
			,A.PeriodFrom = B.PeriodFrom 
			,A.PeriodTo = B.PeriodTo
			,A.[IsActive] = 1
			,A.[EffectiveDate] = GETDATE()
FROM [MDRestrictedSuppliers] A 
INNER JOIN #AlreadyExist B 
ON A.[IdentificationNumber] = B.IdentificationNumber


SELECT ROW_NUMBER()  OVER (ORDER BY IdentificationNumber) AS RowID,Name,IdentificationNumber,Reason,CAST(PeriodFrom AS DATE) AS PeriodFrom,CAST(PeriodTo AS DATE) AS PeriodTo ,AuthorisedBy
INTO #NewlyRestricted
FROM [SSISRestrictedSuppliers]
WHERE IdentificationNumber NOT IN ( SELECT IdentificationNumber FROM [MDRestrictedSuppliers])
AND PeriodFrom IS NOT NULL
AND PeriodTo IS NOT NULL

Declare @MaxID INT = (select max(RestrictedSupplierID)  from MDRestrictedSuppliers)

INSERT INTO  MDRestrictedSuppliers (RestrictedSupplierID,Name,Code,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,IsActive,EffectiveDate)
SELECT @MaxID+RowID,Name,@MaxID+RowID,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,1,GETDATE() FROM #NewlyRestricted


					IF OBJECT_ID('tempdb..#AlreadyExist') IS NOT NULL
					DROP TABLE #AlreadyExist;
					IF OBJECT_ID('tempdb..#NewlyRestricted') IS NOT NULL
					DROP TABLE #NewlyRestricted;


	COMMIT TRANSACTION;
	PRINT '--------------------------------------------------------------------------------------------';
	PRINT '-- SUCCESS ---------------------------------------------------------------------------------';
	PRINT '--------------------------------------------------------------------------------------------';
END TRY
BEGIN CATCH
	ROLLBACK TRANSACTION;
	PRINT '--------------------------------------------------------------------------------------------';
	PRINT '-- ERROR -----------------------------------------------------------------------------------';
	PRINT '--------------------------------------------------------------------------------------------';
	PRINT '-- ERROR TYPE :	' + CAST(ERROR_NUMBER() AS VARCHAR(50));
	PRINT '-- LINE :		' + CAST(ERROR_LINE() AS VARCHAR(2000));
	PRINT '-- ERROR:		' + ERROR_MESSAGE();
	PRINT '--------------------------------------------------------------------------------------------';
END CATCH


END

GO
