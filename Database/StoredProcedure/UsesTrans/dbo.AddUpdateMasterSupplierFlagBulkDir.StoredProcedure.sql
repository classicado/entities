USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierFlagBulkDir]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 1 Dec 2016
-- Description:	exec [dbo].[AddUpdateMasterSupplierFlagBulkDir]
-- Perform bulk update of flags based on imported DPSA and GOVEMP uploaded data
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierFlagBulkDir]
AS
BEGIN

SET NOCOUNT ON; -- Do not return rowcount
--SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;


BEGIN TRY
    BEGIN TRANSACTION merge_GovEmp_flag;

---------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- DIRECTORS
-----------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------
-- UPDATE ALL FLAGS THAT ARE SUPPOSED TO BE 1, UPDATE EDIT AND LASTVAL DATES, CREATE DEPT
-----------------------------------------------------------------------------------------------
-- Create a temporary table variable to hold the output actions.  
DECLARE @SummaryOfChangesDIR TABLE(
								Change VARCHAR(20)
								,MasterSupplierFlagID INT
								,MasterOwnershipID INT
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
	MO.MasterOwnershipID
	,MSI.MasterSupplierIdentificationID
	,GOVEMP.DepartmentName
		INTO #T1
	FROM MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
	INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID=LO.MasterOwnershipID
									AND MO.IDTypeID=@IDTYPE AND MO.SAIDNumber <> '' -- ONLY SA ID NUMBERS NOT BLANK
	INNER JOIN GovernmentEmployeeVerification GOVEMP ON MO.SAIDNumber=GOVEMP.IdentificationNumber 
	--WHERE MSI.MasterSupplierIdentificationID IN (352403,184559,133769,146718,186306,181591,353539,187211,277859,195328,252861,199183,19727,78867,338550)
	--WHERE MSI.MasterSupplierIdentificationID IN (76,366679,366681)
	--ORDER BY MSI.MasterSupplierIdentificationID
	
--MERGE INTO FLAG TABLE
MERGE
	MasterSupplierFlag AS [TARGET]
	USING 
		(
			SELECT DISTINCT MasterOwnershipID FROM #T1
		) AS [SOURCE]
	--MATCH ON APPROPRIATE FLAG
	ON [SOURCE].MasterOwnershipID = [TARGET].MasterSubsetID
		AND [TARGET].SubsetID=@SUBSETDIRID
		AND [TARGET].SupplierFlagTypeID=@SUPPLIERFLAGTYPEID
	-- WHEN 0, SET TO 1 AND UPDATE DATES
	-- IF 1, THEN UPDATE LVD
	WHEN MATCHED AND [TARGET].[Value] = 0 THEN -- THOSE THAT NEED TO BE SET
		UPDATE SET 
			[TARGET].[Value] = 1 -- IF 0 SET TO 1, ELSE SAME
			,[TARGET].EditDate = GETDATE()
			,[TARGET].EditUser = @REVERUSERID -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	WHEN NOT MATCHED BY TARGET THEN
		INSERT (SupplierFlagTypeID,[Value],MasterSubsetID,SubsetID,IsActive,EditDate,EditUser,CreatedDate,CreatedUserID,LastValidationDate)
		VALUES (@SUPPLIERFLAGTYPEID,1,MasterOwnershipID,@SUBSETDIRID,1,GETDATE(),@REVERUSERID,GETDATE(),@REVERUSERID,GETDATE()) -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	OUTPUT
		$action, inserted.MasterSupplierFlagID,inserted.MasterSubsetID INTO @SummaryOfChangesDIR;

		--SELECT * FROM @SummaryOfChangesDIR;

	--INSERT THE LINK TABLE ENTRIES FOR THOSE THAT WAS UPDATED OR INSERTED WITH THE MERGE
	MERGE LinkMasterSupplierSupplierFlag t
		USING 
		(
			SELECT DISTINCT LO.MasterSupplierID, LO.MasterOwnershipID,sumchanges.MasterSupplierFlagID  FROM @SummaryOfChangesDIR sumchanges
			INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID=sumchanges.MasterOwnershipID
			INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterOwnershipID=MO.MasterOwnershipID
		) AS [SOURCE]
		ON t.MasterSupplierFlagID = [SOURCE].MasterSupplierFlagID
			AND t.MasterSupplierIdentificationID=[SOURCE].MasterSupplierID
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (MasterSupplierFlagID,MasterSupplierIdentificationID)
			VALUES (MasterSupplierFlagID,MasterSupplierID);

	-- Create a temporary table variable to hold the output actions.  
	DECLARE @SummaryOfChangesDept TABLE(
								Change VARCHAR(20)
								,InsertedMasterSupplierFlagID INT
								,DeletedMasterSupplierFlagID INT
								);  

	--INSERT THE DEPARTMENTS
	WITH CTE_trgt AS 
	(
		SELECT DISTINCT F.MasterSupplierFlagID, TEMP.DepartmentName
		FROM #T1 TEMP
		INNER JOIN MasterSupplierFlag F ON F.MasterSubsetID=TEMP.MasterOwnershipID AND F.SubsetID=@SUBSETDIRID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID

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
			$action, INSERTED.MasterSupplierFlagID, DELETED.MasterSupplierFlagID INTO @SummaryOfChangesDept;
			;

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

	--PRINT 'DIR AND LVD FOR ->1'
	--UPDATE SI EDIT DATE FOR THE INSERTED AND UPDATED FLAGS
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
		INNER JOIN @SummaryOfChangesDIR C ON C.MasterOwnershipID = LO.MasterOwnershipID;

	--UPDATE THE LVD FOR THE SET
	UPDATE F
	SET LastValidationDate=GETDATE()
	FROM MasterSupplierFlag F
	INNER JOIN #T1 T1 ON T1.MasterOwnershipID=F.MasterSubsetID AND SubsetID=@SUBSETDIRID AND SupplierFlagTypeID=@SUPPLIERFLAGTYPEID;

-----------------------------------------------------------------------------------------------
-- UPDATE ALL FLAGS THAT ARE SUPPOSED TO BE 0, UPDATE EDIT AND LASTVAL DATES, REMOVE DEPT
-----------------------------------------------------------------------------------------------

DELETE FROM @SummaryOfChangesDIR

IF OBJECT_ID('tempdb..#T3') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #T3

--COLLECTION THAT DO NOT OVERLAP WHERE FLAGS ARE SUPPOSED TO BE 0
SELECT DISTINCT --TOP 100
		MSI.MasterSupplierIdentificationID
		,MO.MasterOwnershipID
		INTO #T3
	FROM MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
	INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID=LO.MasterOwnershipID
						AND MO.IDTypeID=@IDTYPE AND MO.SAIDNumber <> '' -- ONLY SA ID NUMBERS NOT BLANK
	LEFT JOIN GovernmentEmployeeVerification GOVEMP ON MO.SAIDNumber=GOVEMP.IdentificationNumber 
	WHERE GOVEMP.IdentificationNumber IS NULL
		--AND MSI.MasterSupplierIdentificationID IN (352403,184559,133769,146718,186306,181591,353539,187211,277859,195328,252861,199183,19727,78867,338550)
	--ORDER BY MSI.MasterSupplierIdentificationID

-- ALL FLAGS THAT ARE SUPPOSED TO BE 0
MERGE
	MasterSupplierFlag AS [TARGET]
	USING (
			SELECT DISTINCT MasterSupplierIdentificationID, MasterOwnershipID FROM #T3
			) AS [SOURCE]
	--match on the id nr, dept code and the source - thus dpsa does not influence govemp upload data
	ON [SOURCE].MasterOwnershipID = [TARGET].MasterSubsetID
		AND [TARGET].SubsetID=@SUBSETDIRID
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
		VALUES (@SUPPLIERFLAGTYPEID,0,MasterOwnershipID,@SUBSETDIRID,1,GETDATE(),@REVERUSERID,GETDATE(),@REVERUSERID,GETDATE()) -- USERID=119235 IS THE REVERIFY USER - COULD FIND ID BASED ON EMAIL ON FUTURE - HARDCODED FOR NOW
	OUTPUT
		$action, INSERTED.MasterSupplierFlagID,INSERTED.MasterSubsetID INTO @SummaryOfChangesDIR;

		--SELECT * FROM @SummaryOfChangesDIR;

	--INSERT THE LINK TABLE ENTRIES FOR THOSE THAT WAS UPDATED OR INSERTED WITH THE MERGE
	MERGE LinkMasterSupplierSupplierFlag t
		USING 
		(
			SELECT DISTINCT LO.MasterSupplierID, LO.MasterOwnershipID,sumchanges.MasterSupplierFlagID  FROM @SummaryOfChangesDIR sumchanges
			INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID=sumchanges.MasterOwnershipID
			INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterOwnershipID=MO.MasterOwnershipID
		) AS [SOURCE]
		ON t.MasterSupplierFlagID = [SOURCE].MasterSupplierFlagID
			AND t.MasterSupplierIdentificationID=[SOURCE].MasterSupplierID
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (MasterSupplierFlagID,MasterSupplierIdentificationID)
			VALUES (MasterSupplierFlagID,MasterSupplierID);

	-- Create a temporary table variable to hold the output actions.  
	DECLARE @SummaryOfChangesDeptRemoved TABLE(
								MasterSupplierFlagID INT
								);  

	DELETE  MasterGovEmployeeDepartment
		OUTPUT DELETED.MasterSupplierFlagID INTO @SummaryOfChangesDeptRemoved
		WHERE MasterSupplierFlagID IN 
			(
				SELECT DISTINCT F.MasterSupplierFlagID FROM MasterSupplierFlag F
				INNER JOIN #T3 T3 ON F.MasterSubsetID=T3.MasterOwnershipID AND F.SubsetID=@SUBSETDIRID AND F.SupplierFlagTypeID=@SUPPLIERFLAGTYPEID
			--SELECT MasterSupplierFlagID 
			--	FROM @SummaryOfChangesDIR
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

	--PRINT 'DIR AND LVD FOR ->0'
	--UPDATE SI EDIT DATE FOR THE UPDATED FLAGS
	UPDATE MSI
		SET EditDate=GETDATE()
		FROM MasterSupplierIdentification MSI
		INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
		INNER JOIN @SummaryOfChangesDIR C ON C.MasterOwnershipID = LO.MasterOwnershipID;

	--UPDATE THE LVD FOR THE SET
	UPDATE F
	SET LastValidationDate=GETDATE()
	FROM MasterSupplierFlag F
	INNER JOIN #T3 T3 ON T3.MasterOwnershipID=F.MasterSubsetID AND SubsetID=@SUBSETDIRID AND SupplierFlagTypeID=@SUPPLIERFLAGTYPEID;

IF OBJECT_ID('tempdb..#t1') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #t1
IF OBJECT_ID('tempdb..#t2') IS NOT NULL
	/*Then it exists*/
	DROP TABLE #t2



---------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- FINAL CHECKS AND TRX
-----------------------------------------------------------------------------------------------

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
