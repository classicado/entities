USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckIndirectPossibleDirectorCollusion_Test]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Abram Mmako
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE PROCEDURE [dbo].[CheckIndirectPossibleDirectorCollusion_Test]
AS
BEGIN

	SET NOCOUNT ON
	BEGIN TRANSACTION [Tran1]

		BEGIN TRY


	declare @RFQs table 
	(RowID int, RFQId int, SupplierNumber varchar(100)

	unique clustered(RowID,SupplierNumber)
	)

	INSERT INTO @RFQs
	SELECT ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,A.RFQID, B.SupplierNumber
	FROM RFQ A WITH(NOLOCK)
	INNER JOIN LinkSupplierRFQ B WITH(NOLOCK) on B.RFQID = A.RFQID
	where A.MDRFQStatusID in (4,5)
	and A.ValidityDate >= GETDATE()
	and B.MDRFQItemDetailQuotationStatusID = 2
	order by A.IndirectPossibleCollusionLastCheckedDate desc

	DECLARE @RFQRowID INT = 1;
	DECLARE @RFQRowCnt BIGINT = 0;
	-- get a count of total rows to process 
	SELECT @RFQRowCnt = COUNT(0) FROM @RFQs;
 
		WHILE @RFQRowID <= @RFQRowCnt
		BEGIN
		
			Declare @RFQId int;
			Declare @SupplierNumber varchar(100);
			select top 1 
					@RFQId = RFQId,
					@SupplierNumber = SupplierNumber 
			from @RFQs
			where RowID = @RFQRowID
			order by RowID

			-----------------------------------------------Now check for indirect collusion-----------------------------------------------------
      Declare @CollidingSupplierIdentificationID int;

	  declare @CollidingSupplierIdentificationIDs table 
     (CollidingRowNo int null
	 )

	  --Get supplier identification id
	  Declare @MasterSupplierIdentificationID int;
	  select top 1 @MasterSupplierIdentificationID = MasterSupplierIdentificationID 
	  from MasterSupplierIdentification WITH(NOLOCK)
	  where SupplierNumber = @SupplierNumber
	  order by MasterSupplierIdentificationID

	  IF OBJECT_ID('tempdb..#CurrentSupplierMembers') IS NOT NULL DROP TABLE #CurrentSupplierMembers
	  CREATE TABLE #CurrentSupplierMembers
	  (RowID int,
	  MasterOwnershipID int, 
	  SupplierIdenticficationID int, 
	  SAIDNumber varchar(50) null,
	  ForeignIDNUmber varchar(50) null,
	  ForeignPassportNumber varchar(50) null,
	  IDTypeID int null
	  
	   unique clustered(RowId)
	   )


  --Get current supplier members ids
		insert into #CurrentSupplierMembers
  		SELECT
		     ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID
			,A.[MasterOwnershipID]
			,E.[MasterSupplierID] [SupplierIdenticficationID]
			,A.SAIDNumber
			,A.ForeignIDNUmber
			,A.ForeignPassportNumber
			,A.IDTypeID
		FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
		INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
		INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
		INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
		WHERE 
			E.[MasterSupplierID] = @MasterSupplierIdentificationID
		and	A.IsActive = 1
		and d.IsActive = 1

  --Get all members of suppliers for this RFQ
  	  IF OBJECT_ID('tempdb..#CurrentRFQSupplierMembers') IS NOT NULL DROP TABLE #CurrentRFQSupplierMembers
        CREATE TABLE #CurrentRFQSupplierMembers
		(RowID int,
		MasterOwnershipID int, 
		SupplierIdenticficationID int, 
		SAIDNumber varchar(50) null,
		ForeignIDNUmber varchar(50) null,
        ForeignPassportNumber varchar(50) null,
        IDTypeID int null,
		SupplierNumber varchar(50) null,
        [Name] varchar(600) null,
        LegalName varchar(500) null,
        IDTypeDesc varchar(60)
		
	   unique clustered(RowID)
	   )

		INSERT INTO #CurrentRFQSupplierMembers
  		SELECT
	         ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID
			,A.[MasterOwnershipID]
			,E.[MasterSupplierID] [SupplierIdenticficationID]
			,A.SAIDNumber
			,A.ForeignIDNUmber
			,A.ForeignPassportNumber
			,A.IDTypeID
			,msi.SupplierNumber
			, A.Name +' '+ A.Surname as 'Name'
			,msd.LegalName
			,B.Name as IDType
		FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
		INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
		INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
		INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
		INNER JOIN [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
		INNER JOIN [dbo].[LinkSupplierRFQ] lsr WITH (NOLOCK) ON lsr.SupplierNumber = msi.SupplierNumber
		INNER JOIN [dbo].[MasterSupplierDetail] msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID

		WHERE 
			lsr.RFQID = @RFQId
			--and lsr.MDRFQItemDetailQuotationStatusID = 2
			and e.MasterSupplierID != @MasterSupplierIdentificationID
			and	A.IsActive = 1
			and d.IsActive = 1

--
  	IF OBJECT_ID('tempdb..#MasterSupplierIdentificationIDs') IS NOT NULL DROP TABLE #MasterSupplierIdentificationIDs
	CREATE TABLE #MasterSupplierIdentificationIDs 
	(RowID int, MasterSupplierIdentificationId int
	   unique clustered(RowID)
	)

	INSERT INTO #MasterSupplierIdentificationIDs
	SELECT ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,MasterSupplierIdentificationId AS MasterSupplierIdentificationId 
	FROM [MasterSupplierIdentification] WITH(NOLOCK)
	where IsActive = 1
	and MasterSupplierIdentificationID NOT IN (  SELECT E.[MasterSupplierID]
												FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
												INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
												INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
												INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
												INNER JOIN [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
												INNER JOIN [dbo].[LinkSupplierRFQ] lsr WITH (NOLOCK) ON lsr.SupplierNumber = msi.SupplierNumber
												INNER JOIN [dbo].[MasterSupplierDetail] msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID

												WHERE 
													lsr.RFQID = @RFQId
													and	A.IsActive = 1
													and d.IsActive = 1)


	DECLARE @RowID INT = 1;
	DECLARE @RowCnt BIGINT = 0;
	-- get a count of total rows to process 
	SELECT @RowCnt = COUNT(0) FROM #MasterSupplierIdentificationIDs;
 
	WHILE @RowID <= @RowCnt
	BEGIN
		
		Declare @SupplierIdentificationID int;
		select top 1 @SupplierIdentificationID = MasterSupplierIdentificationId from #MasterSupplierIdentificationIDs
		where RowID = @RowID

		--get supplier members
		  declare @SupplierIdentificationIDs table 
		  (RowID int, 
		  MasterSupplierIdentificationID int null,
		  SAIDNumber varchar(50) null, 
		  ForeignIDNUmber varchar(50) null,
		  ForeignPassportNumber varchar(50) null,
		  IDTypeID int null,
		  MasterOwnershipID int, 
		  SupplierNumber varchar(50) null,
          [Name] varchar(600) null,
          LegalName varchar(500) null,
          IDTypeDesc varchar(60)
		  )
		 
		 delete from @SupplierIdentificationIDs

		 ;WITH SupplierData AS (
    SELECT  
        ROW_NUMBER() OVER (ORDER BY (SELECT '2')) AS RowID,
        msi.MasterSupplierIdentificationID,
        A.SAIDNumber,
        A.ForeignIDNUmber,
        A.ForeignPassportNumber,
        A.IDTypeID,
        A.[MasterOwnershipID] AS MasterOwnershipID,
        msi.SupplierNumber,
        A.Name + ' ' + A.Surname AS Name,
        msd.LegalName,
        B.Name AS IDType  
    FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)  
    INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]  
    INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = A.[IDTypeID]  
    INNER JOIN [dbo].[MDDirectorStatus] D WITH (NOLOCK) ON D.[DirectorStatusID] = A.[DirectorStatusID]  
    INNER JOIN [dbo].[MasterSupplierIdentification] MSI WITH (NOLOCK) ON MSI.MasterSupplierIdentificationID = E.MasterSupplierID  
    INNER JOIN [dbo].[MasterSupplierDetail] MSD WITH (NOLOCK) ON MSI.MasterSupplierIdentificationID = MSD.MasterSupplierIdentificationID  
    WHERE   
        E.[MasterSupplierID] = @SupplierIdentificationID  
        AND A.IsActive = 1  
        AND D.IsActive = 1  
)

INSERT INTO @SupplierIdentificationIDs
SELECT * FROM SupplierData;
	  
	  --Check possible collusion
	  	DECLARE @Row2ID INT = 1;
		DECLARE @Row2Cnt BIGINT = 0;
		-- get a count of total rows to process 
		SELECT @Row2Cnt = COUNT(0) FROM @SupplierIdentificationIDs;
   
   declare @SupplierIdentificationIDss table 
   (RowID int, 
   MasterSupplierIdentificationID int null,
   SAIDNumber varchar(50) null, 
   ForeignIDNUmber varchar(50) null,
   ForeignPassportNumber varchar(50) null,
   IDTypeID int null,
   MasterOwnershipID int, 
   SupplierNumber varchar(50) null,
   [Name] varchar(600) null,
   LegalName varchar(500) null,
   IDTypeDesc varchar(60)
   )

   Declare @SupplierMemeberExist bit;
   Declare @RFQSupplierMemeberExist bit;

     SET @SupplierMemeberExist = 0;
	 SET @RFQSupplierMemeberExist = 0;
	 Delete from @CollidingSupplierIdentificationIDs;
   
   IF @Row2Cnt > 1
   BEGIN
			WHILE @Row2ID <= @Row2Cnt
			begin
							
				IF Exists(SELECT s.SupplierNumber
						from @SupplierIdentificationIDs s
						where s.RowID = @Row2ID
						AND (s.SAIDNumber in (select r.SAIDNumber from #CurrentSupplierMembers r where (r.SAIDNumber <> '') and s.IDTypeID = 1 and r.IDTypeID = 1)
						OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from #CurrentSupplierMembers r where (r.ForeignIDNUmber <> '') and s.IDTypeID = 2 and r.IDTypeID = 2)
						OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from #CurrentSupplierMembers r where (r.ForeignPassportNumber <> '') and s.IDTypeID = 3 and r.IDTypeID = 3)))
				BEGIN
					SET @SupplierMemeberExist = 1;
						INSERT INTO @CollidingSupplierIdentificationIDs (CollidingRowNo)
						VALUES (@Row2ID)
				END

				IF Exists(SELECT s.SupplierNumber
						from @SupplierIdentificationIDs s
						where s.RowID = @Row2ID
						AND (s.SAIDNumber in (select r.SAIDNumber from #CurrentRFQSupplierMembers r where (r.SAIDNumber <> '') and s.IDTypeID = 1 and r.IDTypeID = 1)
						OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from #CurrentRFQSupplierMembers r where (r.ForeignIDNUmber <> '') and s.IDTypeID = 2 and r.IDTypeID = 2)
						OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from #CurrentRFQSupplierMembers r where (r.ForeignPassportNumber <> '') and s.IDTypeID = 3 and r.IDTypeID = 3)))
				BEGIN
					SET @RFQSupplierMemeberExist = 1
						INSERT INTO @CollidingSupplierIdentificationIDs (CollidingRowNo)
						VALUES (@Row2ID)
				END

			  SET @Row2ID = @Row2ID + 1
			end
   END

		IF (@RFQSupplierMemeberExist = 1 AND @SupplierMemeberExist = 1)
		BEGIN
		        INSERT INTO @SupplierIdentificationIDss
				select  s.MasterOwnershipID,s.MasterSupplierIdentificationID, s.SAIDNumber, s.ForeignIDNUmber, s.ForeignPassportNumber, s.IDTypeID, s.MasterOwnershipID,s.SupplierNumber, s.Name, s.LegalName, s.IDTypeDesc from @SupplierIdentificationIDs s
						inner join @CollidingSupplierIdentificationIDs c on c.CollidingRowNo = s.RowID
		END

	  SET @RowID = @RowID + 1
    END

	 --Delete exist current collusion for this RFQ and LinkSupplier
	 Delete from IndirectPossibleCollusion
	 where RFQId = @RFQId
	 and MasterSupplierIdentificationID = @MasterSupplierIdentificationID

	INSERT INTO IndirectPossibleCollusion (
		IDTypeID,
		MasterOwnershipID, 
		SupplierNumber,
		[Name],
		LegalName,
		IDTypeDesc,
		IDNumber,
		Deleted,
		IsActive,
		CreateDate,
		RFQId,
		MasterSupplierIdentificationID
		)
	select 
		IDTypeID,
		MasterOwnershipID, 
		SupplierNumber,
		[Name],
		LegalName,
		IDTypeDesc,
		CASE WHEN [IDTypeID] = 1 THEN [SAIDNumber]
				WHEN [IDTypeID] = 2 THEN [ForeignIDNUmber]
				WHEN [IDTypeID] = 3 THEN [ForeignPassportNumber]
			END [IDNumber],
		0,
		1,
		GETDATE(),
		@RFQId,
		@MasterSupplierIdentificationID
		from @SupplierIdentificationIDss	
		
		Delete from @SupplierIdentificationIDss
	--------------------------------------------------------------------------------------------

		    SET @RFQRowID = @RFQRowID + 1

			
			IF (@RFQID  <>  (select top 1 RFQId from @RFQs where RowID = @RFQRowID))
			BEGIN
					--Update RFQ indiret possible collusion
					Update RFQ
					set IndirectPossibleCollusionLastCheckedDate = GETDATE(),
						IndirectPossibleCollusionChecked = 1
					Where RFQID = @RFQId

					print 'updated'
			END

		END
		
		--Update the last RFQ in a Loop
		--Update RFQ indiret possible collusion
		Update RFQ
		set IndirectPossibleCollusionLastCheckedDate = GETDATE(),
			IndirectPossibleCollusionChecked = 1
		Where RFQID = @RFQId

			 COMMIT TRANSACTION [Tran1]

	  END TRY
	  BEGIN CATCH
		
		 Print 'Roll back'

		 declare @err varchar(max) = ERROR_MESSAGE()
		 print @err

		  ROLLBACK TRANSACTION [Tran1]

	  END CATCH
	  
END
GO
