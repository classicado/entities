USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierFlagBulkSI]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 1 Dec 2016
-- Description:	exec [dbo].[AddUpdateMasterSupplierFlagBulk]
-- Perform bulk update of flags based on imported DPSA and GOVEMP uploaded data
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierFlagBulkSI]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
--SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

BEGIN TRY
    BEGIN TRANSACTION merge_GovEmp_flag;

-----------------------------------------------------------------------------------------------
-- UPDATE ALL FLAGS THAT ARE SUPPOSED TO BE 1, UPDATE EDIT AND LASTVAL DATES, CREATE DEPT
-----------------------------------------------------------------------------------------------
-- Create a temporary table variable to hold the output actions.  
DECLARE @SummaryOfChanges TABLE(
								Change VARCHAR(20)
								,MasterSupplierFlagID INT
								,MasterSupplierIdentificationID INT
								);  

DECLARE @IDTYPE INT
DECLARE @SUBSETSIID INT
DECLARE @SUBSETDIRID INT
DECLARE @SUPPLIERFLAGTYPEID INT
DECLARE @REVERUSERID INT
DECLARE @MAXGOVEMPRECORDCOUNT INT = 50000

SELECT @IDTYPE = IDT.IDTypeID FROM MDIDType IDT WHERE IDT.[Name]='South African Identification Number'
SELECT @SUBSETSIID = SS.SubsetID FROM MDSubset SS WHERE SS.[Name]='Supplier Identification'
SELECT @SUBSETDIRID = SS.SubsetID FROM MDSubset SS WHERE SS.[Name]='Members/Directors'
SELECT @SUPPLIERFLAGTYPEID = MDF.SupplierFlagID FROM MDSupplierFlag MDF WHERE MDF.[Name]='DPSA'
SELECT @REVERUSERID = CD.UserID FROM ContactDetails CD WHERE Email = 'csd.reverifybatch@treasury.gov.za'

IF OBJECT_ID('tempdb..#T1') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #T1
	
--POPULATE FOR THOSE THAT SHOULD BE 1
SELECT DISTINCT --TOP 100 
	MSI.MasterSupplierIdentificationID
	,GOVEMP.DepartmentName
		INTO #T1
	FROM MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
											AND MSD.IDTypeID=@IDTYPE AND MSD.SAIDNumber <>'' -- ONLY SA ID NUMBERS NOT BLANK
	INNER JOIN GovernmentEmployeeVerification GOVEMP ON MSD.SAIDNumber=GOVEMP.IdentificationNumber 
	--WHERE MSI.MasterSupplierIdentificationID IN (352403,184559,133769,146718,186306,181591,353539,187211,277859,195328,252861,199183,19727,78867,338550)
	ORDER BY MSI.MasterSupplierIdentificationID
	
--MERGE INTO FLAG TABLE
MERGE
	MasterSupplierFlag AS [TARGET]
	USING 
		(
			SELECT DISTINCT MasterSupplierIdentificationID FROM #T1
		) AS [SOURCE]
	--MATCH ON APPROPRIATE FLAG
	ON [SOURCE].MasterSupplierIdentificationID = [TARGET].MasterSubsetID
		AND [TARGET].SubsetID=@SUBSETSIID
		AND [TARGET].SupplierFlagTypeID=@SUPPLIERFLAGTYPEID
	-- WHEN 0, SET TO 1 AND UPDATE DATES
	-- IF 1, THEN UPDATE LVD
	WHEN MATCHED AND [TARGET].[Value]=0 THEN -- THOSE THAT NEED TO BE SET
		UPDATE SET 
			[TARGET].[Value] =  1  -- IF 0 SET TO 1, ELSE SAME
			,[TARGET].EditDate = GETDATE()
			,[TARGET].EditUser = @REVERUSERID -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	WHEN NOT MATCHED BY TARGET THEN
		INSERT (SupplierFlagTypeID,[Value],MasterSubsetID,SubsetID,IsActive,EditDate,EditUser,CreatedDate,CreatedUserID,LastValidationDate)
		VALUES (@SUPPLIERFLAGTYPEID,1,MasterSupplierIdentificationID,@SUBSETSIID,1,GETDATE(),@REVERUSERID,GETDATE(),@REVERUSERID,GETDATE()) -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	OUTPUT
		$action, inserted.MasterSupplierFlagID,inserted.MasterSubsetID INTO @SummaryOfChanges;

		--SELECT * FROM @SummaryOfChanges;
		
	--INSERT THE LINK TABLE ENTRIES
	MERGE LinkMasterSupplierSupplierFlag t
		USING @SummaryOfChanges s
		ON t.MasterSupplierFlagID = s.MasterSupplierFlagID
			AND t.MasterSupplierIdentificationID=s.MasterSupplierIdentificationID
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (MasterSupplierFlagID,MasterSupplierIdentificationID)
			VALUES (MasterSupplierFlagID,MasterSupplierIdentificationID);

	-- Create a temporary table variable to hold the output actions.  
	DECLARE @SummaryOfChangesDept TABLE(
								Change VARCHAR(20)
								,InsertedMasterSupplierFlagID INT
								,DeletedMasterSupplierFlagID INT
								);  

	--INSERT THE DEPARTMENTS (THOSE THAT HAD NO FLAG OF 1, THOSE THAT CHANGED TO 1, THOSE THAT HAD FLAG AND DEPT BUT DEPT CHANGED
	WITH CTE_trgt AS 
	(

		SELECT DISTINCT F.MasterSupplierFlagID, TEMP.DepartmentName
		FROM #T1 TEMP
		INNER JOIN MasterSupplierFlag F ON F.MasterSubsetID=TEMP.MasterSupplierIdentificationID AND F.SubsetID=@SUBSETSIID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID

	)
	MERGE MasterGovEmployeeDepartment t
		USING CTE_trgt s
		ON t.MasterSupplierFlagID = s.MasterSupplierFlagID
			AND t.Department=s.DepartmentName
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (MasterSupplierFlagID,Department)
			VALUES (MasterSupplierFlagID,DepartmentName)
		WHEN NOT MATCHED BY SOURCE AND t.MasterSupplierFlagID IN (SELECT MasterSupplierFlagID FROM CTE_trgt) THEN
			DELETE
		OUTPUT
			$action, INSERTED.MasterSupplierFlagID,DELETED.MasterSupplierFlagID INTO @SummaryOfChangesDept;
			;

			--SELECT * FROM @SummaryOfChangesDept

	--UPDATE THE FLAG EDIT DATES FOR THOSE THAT WAS EITHER INSERTED OR DELETED (A DEPT CHANGE IS HANDLED THROUGH A DROP AND INSERT AND NOT UPDATE)
	UPDATE F
		SET EditDate=GETDATE()
		FROM MasterSupplierFlag F
		INNER JOIN @SummaryOfChangesDept C ON C.InsertedMasterSupplierFlagID=F.MasterSupplierFlagID OR C.DeletedMasterSupplierFlagID=F.MasterSupplierFlagID

	--UPDATE SI EDIT DATE FOR THE ADDED DEPT
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN LinkMasterSupplierSupplierFlag LF ON LF.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
		INNER JOIN @SummaryOfChangesDept C ON C.InsertedMasterSupplierFlagID=LF.MasterSupplierFlagID

	--PRINT 'SI AND LVD FOR ->1'
	--UPDATE SI EDIT DATE FOR THE INSERTED AND UPDATED FLAGS
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN @SummaryOfChanges C ON C.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID;

	--UPDATE THE LVD FOR THE SET
	UPDATE F
	SET LastValidationDate=GETDATE()
	FROM MasterSupplierFlag F
	INNER JOIN #T1 T1 ON T1.MasterSupplierIdentificationID=F.MasterSubsetID AND SubsetID=@SUBSETSIID AND SupplierFlagTypeID=@SUPPLIERFLAGTYPEID;

IF OBJECT_ID('tempdb..#T1') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #T1

-----------------------------------------------------------------------------------------------
-- UPDATE ALL FLAGS THAT ARE SUPPOSED TO BE 0, UPDATE EDIT AND LASTVAL DATES, REMOVE DEPT
-----------------------------------------------------------------------------------------------

DELETE FROM @SummaryOfChanges

IF OBJECT_ID('tempdb..#T3') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #T3

--COLLECTION THAT DO NOT OVERLAP WHERE FLAGS ARE SUPPOSED TO BE 0
SELECT DISTINCT --TOP 100
		MSI.MasterSupplierIdentificationID
		INTO #T3
	FROM MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
									AND MSD.IDTypeID=@IDTYPE AND MSD.SAIDNumber <> '' -- ONLY SA ID NUMBERS
	LEFT JOIN GovernmentEmployeeVerification GOVEMP ON MSD.SAIDNumber=GOVEMP.IdentificationNumber 
	WHERE GOVEMP.IdentificationNumber IS NULL
		--AND MSI.MasterSupplierIdentificationID IN (352403,184559,133769,146718,186306,181591,353539,187211,277859,195328,252861,199183,19727,78867,338550)
	--ORDER BY MSI.MasterSupplierIdentificationID


-- ALL FLAGS THAT ARE SUPPOSED TO BE 0
MERGE
	MasterSupplierFlag AS [TARGET]
	USING (
			SELECT DISTINCT MasterSupplierIdentificationID FROM #T3
			) AS [SOURCE]
	--match on the id nr, dept code and the source - thus dpsa does not influence govemp upload data
	ON [SOURCE].MasterSupplierIdentificationID = [TARGET].MasterSubsetID
		AND [TARGET].SubsetID=@SUBSETSIID
		AND [TARGET].SupplierFlagTypeID=@SUPPLIERFLAGTYPEID
		--AND [SOURCE].MasterSupplierIdentificationID=76
	-- WHEN 1, SET TO 0 AND UPDATE DATES
	-- IF 0, THEN NO ACTION
	WHEN MATCHED AND [TARGET].[Value] = 1 THEN
		UPDATE SET 
			[TARGET].[Value] = 0
			,[TARGET].EditDate = GETDATE()
			,[TARGET].EditUser = @REVERUSERID
	WHEN NOT MATCHED BY TARGET THEN
		INSERT (SupplierFlagTypeID,[Value],MasterSubsetID,SubsetID,IsActive,EditDate,EditUser,CreatedDate,CreatedUserID,LastValidationDate)
		VALUES (@SUPPLIERFLAGTYPEID,0,MasterSupplierIdentificationID,@SUBSETSIID,1,GETDATE(),@REVERUSERID,GETDATE(),@REVERUSERID,GETDATE()) -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	OUTPUT
		$action, INSERTED.MasterSupplierFlagID,INSERTED.MasterSubsetID INTO @SummaryOfChanges;

		--SELECT * FROM @SummaryOfChanges;

	--INSERT THE LINK TABLE ENTRIES
	MERGE LinkMasterSupplierSupplierFlag t
		USING @SummaryOfChanges s
		ON t.MasterSupplierFlagID = s.MasterSupplierFlagID
			AND t.MasterSupplierIdentificationID=s.MasterSupplierIdentificationID
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (MasterSupplierFlagID,MasterSupplierIdentificationID)
			VALUES (MasterSupplierFlagID,MasterSupplierIdentificationID);

	-- Create a temporary table variable to hold the output actions.  
	DECLARE @SummaryOfChangesDeptRemoved TABLE(
								MasterSupplierFlagID INT
								);  

	--REMOVE DEPT IF FLAG HAD BECAUSE 0 FLAG SHOULD NOT HAVE
	DELETE  MasterGovEmployeeDepartment
		OUTPUT DELETED.MasterSupplierFlagID INTO @SummaryOfChangesDeptRemoved
		WHERE MasterSupplierFlagID IN 
			(
				SELECT DISTINCT F.MasterSupplierFlagID FROM MasterSupplierFlag F
				INNER JOIN #T3 T3 ON F.MasterSubsetID=T3.MasterSupplierIdentificationID AND F.SubsetID=@SUBSETSIID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID
			--SELECT MasterSupplierFlagID 
			--	FROM @SummaryOfChanges
			);

	--UPDATE THE FLAG EDIT DATES FOR THOSE WHERE DEPT WAS REMOVED
	UPDATE F
		SET EditDate=GETDATE()
		FROM MasterSupplierFlag F
		INNER JOIN @SummaryOfChangesDeptRemoved C ON C.MasterSupplierFlagID=F.MasterSupplierFlagID;

	--UPDATE THE SI EDIT DATES FOR THOSE WHERE DEPT WAS REMOVED
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN LinkMasterSupplierSupplierFlag LF ON LF.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
		INNER JOIN @SummaryOfChangesDeptRemoved C ON C.MasterSupplierFlagID=LF.MasterSupplierFlagID;

	--PRINT 'SI AND LVD FOR ->0'
	--UPDATE SI EDIT DATE FOR THE UPDATED FLAGS
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN @SummaryOfChanges C ON C.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID;

	--UPDATE THE LVD FOR THE SET
	UPDATE F
	SET LastValidationDate=GETDATE()
	FROM MasterSupplierFlag F
	INNER JOIN #T3 T3 ON T3.MasterSupplierIdentificationID=F.MasterSubsetID AND SubsetID=@SUBSETSIID AND SupplierFlagTypeID=@SUPPLIERFLAGTYPEID

IF OBJECT_ID('tempdb..#T3') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #T3

	--CHECK THAT IF TOO MANY FLAGS ARE SET TO 1, THE TRANSACTION IS ABORTED
	DECLARE @COUNTOWNERS INT
	DECLARE @COUNTSI INT
	DECLARE @SICHANGES INT

	SELECT @COUNTOWNERS = COUNT(*) FROM MasterOwnership MO
	INNER JOIN MasterSupplierFlag F ON F.MasterSubsetID=MO.MasterOwnershipID AND f.SubsetID=@SUBSETDIRID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID and F.Value=1

	SELECT @COUNTSI = COUNT(*) FROM MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierFlag F ON F.MasterSubsetID=MSI.MasterSupplierIdentificationID AND F.SubsetID=@SUBSETSIID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID AND F.Value=1

	IF (@COUNTOWNERS + @COUNTSI)>@MAXGOVEMPRECORDCOUNT
		THROW 80002, N'Bulk update (AddUpdateMasterSupplierFlagBulk) of flags set over 50 000 flags to Value=1 and was aborted.', 1

	SELECT @SICHANGES = COUNT(*) FROM MasterSupplierIdentification MSI
	WHERE CONVERT(DATE,MSI.EditDate)=CONVERT(DATE,GETDATE())

	IF (@SICHANGES)>@MAXGOVEMPRECORDCOUNT
		THROW 80003, N'Bulk update (AddUpdateMasterSupplierFlagBulk) of flags affected over 50 000 suppliers and was aborted.', 1

	COMMIT TRANSACTION merge_GovEmp_flag;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION merge_GovEmp_flag;
    THROW
END CATCH;

END


GO
