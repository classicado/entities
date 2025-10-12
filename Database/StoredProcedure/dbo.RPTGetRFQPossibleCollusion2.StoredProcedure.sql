USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQPossibleCollusion2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Chesa Mmako
-- Create date:
-- Description:	
-- [dbo].[GetRFQAwardingSuppliers] '{53dac9e4-07e3-400e-a613-c18a1f6a809b}', 'MAAA'
-- =============================================
-- [dbo].[RPTGetRFQPossibleCollusion2]'NMNTTESTRFQ001'

Create   PROCEDURE [dbo].[RPTGetRFQPossibleCollusion2]
(
    --@RFQId int
	@RFQ_Number varchar(50) =NULL
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and Deleted = 0 )  -- Newly implimented varibale.....

	  IF OBJECT_ID('tempdb..#SameSupplierIdentificationIDss') IS NOT NULL DROP TABLE #SameSupplierIdentificationIDss
	   create table #SameSupplierIdentificationIDss 
	   (
	   SupplierIdenticficationID int,
	   SAIDNumber varchar(50) null, 
	   ForeignIDNUmber varchar(50) null,
	   ForeignPassportNumber varchar(50) null,
	   IDTypeID int null,
	   MasterOwnershipID int, 
	   SupplierNumber varchar(50) null,
	   [Name] varchar(600) null,
	   LegalName varchar(500) null,
	   IDTypeDesc varchar(60),
	   MasterSupplierIdentificationID int)

	  IF OBJECT_ID('tempdb..#RFQInvitedSupplierNumbers') IS NOT NULL DROP TABLE #RFQInvitedSupplierNumbers
	  CREATE TABLE #RFQInvitedSupplierNumbers
	  (RowID int,
	  SupplierNumber varchar(50) null)

	  insert into #RFQInvitedSupplierNumbers
	  select 
			ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,
			SupplierNumber 
	  from RFQ r inner join LinkSupplierRFQ l on r.RFQID = l.RFQID
	  where r.RFQID = @RFQId

	 DECLARE @RowID INT = 1;
	 DECLARE @RowCnt BIGINT = 0;
	-- get a count of total rows to process 
	 SELECT @RowCnt = COUNT(0) FROM #RFQInvitedSupplierNumbers;
 
	 WHILE @RowID <= @RowCnt
	 BEGIN

		Declare @SupplierNo varchar(50);
		select top 1 @SupplierNo = SupplierNumber from #RFQInvitedSupplierNumbers
		where RowID = @RowID

	 ---------Repeat

	  --Get supplier identification id
	  Declare @MasterSupplierIdentificationID int;
	  select top 1 @MasterSupplierIdentificationID = MasterSupplierIdentificationID from MasterSupplierIdentification
	  where SupplierNumber = @SupplierNo

	  IF OBJECT_ID('tempdb..#CurrentSupplierMembers') IS NOT NULL DROP TABLE #CurrentSupplierMembers
	  create table #CurrentSupplierMembers 
	  (MasterOwnershipID int, 
	  SupplierIdenticficationID int, 
	  SAIDNumber varchar(50) null,
	  ForeignIDNUmber varchar(50) null,
	  ForeignPassportNumber varchar(50) null,
	  IDTypeID int null)


  --Get current supplier members ids
		insert into #CurrentSupplierMembers
  		SELECT
			 A.[MasterOwnershipID]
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
        create table #CurrentRFQSupplierMembers 
		(MasterOwnershipID int, 
		SupplierIdenticficationID int, 
		SAIDNumber varchar(50) null,
		ForeignIDNUmber varchar(50) null,
        ForeignPassportNumber varchar(50) null,
        IDTypeID int null,
		SupplierNumber varchar(50) null,
        [Name] varchar(600) null,
        LegalName varchar(500) null,
        IDTypeDesc varchar(60))

		INSERT INTO #CurrentRFQSupplierMembers
  		SELECT
			 A.[MasterOwnershipID]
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

   		INSERT INTO #SameSupplierIdentificationIDss
		select s.SupplierIdenticficationID, s.SAIDNumber, s.ForeignIDNUmber, s.ForeignPassportNumber, s.IDTypeID, s.MasterOwnershipID,s.SupplierNumber, s.Name, s.LegalName, s.IDTypeDesc, @MasterSupplierIdentificationID
		from #CurrentRFQSupplierMembers s
			where (s.SAIDNumber in (select r.SAIDNumber from #CurrentSupplierMembers r where (r.SAIDNumber <> '') and r.IDTypeID = 1 and s.IDTypeID = 1)
				OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from #CurrentSupplierMembers r where (r.ForeignIDNUmber <> '') and r.IDTypeID = 2 and s.IDTypeID = 2)
				OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from #CurrentSupplierMembers r where (r.ForeignPassportNumber <> '') and r.IDTypeID = 3 and s.IDTypeID = 3))

	 --------Repeat


	  SET @RowID = @RowID + 1
	 END




		 select distinct
		IDTypeID,
		MasterOwnershipID, 
		ss.SupplierNumber,
		[Name],
		LegalName,
		IDTypeDesc,
		CASE WHEN [IDTypeID] = 1 THEN [SAIDNumber]
				WHEN [IDTypeID] = 2 THEN [ForeignIDNUmber]
				WHEN [IDTypeID] = 3 THEN [ForeignPassportNumber]
			END [IDNumber],
		'Direct' as Direction,
		(select top 1 m.SupplierNumber from MasterSupplierIdentification m where m.MasterSupplierIdentificationID = ss.MasterSupplierIdentificationID order by SupplierNumber)
		as CollusionForSupplier
	 from #SameSupplierIdentificationIDss ss
	 UNION
	 Select distinct
		IDTypeID,
		MasterOwnershipID, 
		i.SupplierNumber,
		[Name],
		LegalName,
		IDTypeDesc,
		[IDNumber],
		'Indirect' as Direction,
		(select top 1 m.SupplierNumber from MasterSupplierIdentification m where m.MasterSupplierIdentificationID = i.MasterSupplierIdentificationID order by SupplierNumber)
		as CollusionForSupplier
	 from IndirectPossibleCollusion i
	 where RFQId = @RFQId

END
GO
