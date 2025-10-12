USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[CheckDirectPossibleDirectorCollusion]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [dbo].[CheckDirectPossibleDirectorCollusion] (@SupplierNumber varchar(50), @RFQId int)
RETURNS int
AS
BEGIN
/*
                 Declare @collusions int = 0;
      Declare @CollidingSupplierIdentificationID int;

                 declare @CollidingSupplierIdentificationIDs table 
     (CollidingRowNo int null)

                 --Get supplier identification id
                 Declare @MasterSupplierIdentificationID int;
                 select top 1 @MasterSupplierIdentificationID = MasterSupplierIdentificationID from MasterSupplierIdentification
                 where SupplierNumber = @SupplierNumber

                 declare @CurrentSupplierMembers table 
                 (MasterOwnershipID int, 
                 SupplierIdenticficationID int, 
                 SAIDNumber varchar(50) null,
                 ForeignIDNUmber varchar(50) null,
                 ForeignPassportNumber varchar(50) null,
                 IDTypeID int null)


  --Get current supplier members ids
                              insert into @CurrentSupplierMembers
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
                              and        A.IsActive = 1
                              and d.IsActive = 1

  --Get all members of suppliers for this RFQ
        declare @CurrentRFQSupplierMembers table 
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

                              INSERT INTO @CurrentRFQSupplierMembers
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
                                             and        A.IsActive = 1
                                             and d.IsActive = 1

--

               declare @MasterSupplierIdentificationIDs table (RowID int, MasterSupplierIdentificationId int)
               INSERT INTO @MasterSupplierIdentificationIDs
               SELECT ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,MasterSupplierIdentificationId AS MasterSupplierIdentificationId 
               FROM [MasterSupplierIdentification]
               where IsActive = 1
               and MasterSupplierIdentificationID IN (  SELECT E.[MasterSupplierID]
                                                                                                                                                                                    FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
                                                                                                                                                                                    INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
                                                                                                                                                                                    INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
                                                                                                                                                                                    INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
                                                                                                                                                                                    INNER JOIN [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
                                                                                                                                                                                    INNER JOIN [dbo].[LinkSupplierRFQ] lsr WITH (NOLOCK) ON lsr.SupplierNumber = msi.SupplierNumber
                                                                                                                                                                                    INNER JOIN [dbo].[MasterSupplierDetail] msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID

                                                                                                                                                                                    WHERE 
                                                                                                                                                                                                   lsr.RFQID = @RFQId
                                                                                                                                                                                                   and        A.IsActive = 1
                                                                                                                                                                                                   and d.IsActive = 1)


               DECLARE @RowID INT = 1;
               DECLARE @RowCnt BIGINT = 0;
               -- get a count of total rows to process 
               SELECT @RowCnt = COUNT(0) FROM @MasterSupplierIdentificationIDs;

               WHILE @RowID <= @RowCnt
               BEGIN
                              
                              Declare @SupplierIdentificationID int;
                              select top 1 @SupplierIdentificationID = MasterSupplierIdentificationId from @MasterSupplierIdentificationIDs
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
          IDTypeDesc varchar(60))
                              
                               delete from @SupplierIdentificationIDs

                                INSERT INTO @SupplierIdentificationIDs
                                SELECT
                                             ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID, msi.MasterSupplierIdentificationID ,A.SAIDNumber, A.ForeignIDNUmber, A.ForeignPassportNumber, A.IDTypeID, A.[MasterOwnershipID] as MasterOwnershipID, msi.SupplierNumber, A.Name +' '+ A.Surname as 'Name', msd.LegalName, B.Name as IDType
                              FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
                              INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
                              INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
                              INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
                              INNER JOIN [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
                              INNER JOIN [dbo].[MasterSupplierDetail] msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
                              WHERE 
                                             E.[MasterSupplierID] = @SupplierIdentificationID
                                             and A.IsActive = 1
                                             and d.IsActive = 1
                 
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
   IDTypeDesc varchar(60))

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
                                                                                          AND (s.SAIDNumber in (select r.SAIDNumber from @CurrentSupplierMembers r where (r.SAIDNumber <> '') and s.IDTypeID = 1 and r.IDTypeID = 1)
                                                                                          OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from @CurrentSupplierMembers r where (r.ForeignIDNUmber <> '') and s.IDTypeID = 2 and r.IDTypeID = 2)
                                                                                          OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from @CurrentSupplierMembers r where (r.ForeignPassportNumber <> '') and s.IDTypeID = 3 and r.IDTypeID = 3)))
                                                            BEGIN
                                                                           SET @SupplierMemeberExist = 1;
                                                                                          INSERT INTO @CollidingSupplierIdentificationIDs (CollidingRowNo)
                                                                                          VALUES (@Row2ID)
                                                            END

                                                            IF Exists(SELECT s.SupplierNumber
                                                                                          from @SupplierIdentificationIDs s
                                                                                          where s.RowID = @Row2ID
                                                                                          AND (s.SAIDNumber in (select r.SAIDNumber from @CurrentRFQSupplierMembers r where (r.SAIDNumber <> '') and s.IDTypeID = 1 and r.IDTypeID = 1)
                                                                                          OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from @CurrentRFQSupplierMembers r where (r.ForeignIDNUmber <> '') and s.IDTypeID = 2 and r.IDTypeID = 2)
                                                                                          OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from @CurrentRFQSupplierMembers r where (r.ForeignPassportNumber <> '') and s.IDTypeID = 3 and r.IDTypeID = 3)))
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

               --Same RFQ possible collution
                   declare @SameSupplierIdentificationIDss table 
                  (RowID int, 
                  SupplierIdenticficationID int,
                  SAIDNumber varchar(50) null, 
                  ForeignIDNUmber varchar(50) null,
                  ForeignPassportNumber varchar(50) null,
                  IDTypeID int null,
                  MasterOwnershipID int, 
                  SupplierNumber varchar(50) null,
                  [Name] varchar(600) null,
                  LegalName varchar(500) null,
                  IDTypeDesc varchar(60))

                              INSERT INTO @SameSupplierIdentificationIDss
                              select  s.MasterOwnershipID, s.SupplierIdenticficationID, s.SAIDNumber, s.ForeignIDNUmber, s.ForeignPassportNumber, s.IDTypeID, s.MasterOwnershipID,s.SupplierNumber, s.Name, s.LegalName, s.IDTypeDesc from @CurrentRFQSupplierMembers s
                                             where (s.SAIDNumber in (select r.SAIDNumber from @CurrentSupplierMembers r where (r.SAIDNumber <> '') and r.IDTypeID = 1 and s.IDTypeID = 1)
                                                            OR s.ForeignIDNUmber in (select r.ForeignIDNUmber from @CurrentSupplierMembers r where (r.ForeignIDNUmber <> '') and r.IDTypeID = 2 and s.IDTypeID = 2)
                                                            OR s.ForeignPassportNumber in (select r.ForeignPassportNumber from @CurrentSupplierMembers r where (r.ForeignPassportNumber <> '') and r.IDTypeID = 3 and s.IDTypeID = 3))



               
   select @collusions = count(*)
                              From (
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
                                                                           END [IDNumber]
                                             from @SameSupplierIdentificationIDss ss
                                             --where (SELECT count(E.MasterSupplierID) 
                                                            --FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
                                                            --INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
                                                            --INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
                                                            --INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
                                                            --WHERE 
                                                            --            E.[MasterSupplierID] = ss.SupplierIdenticficationID
                                                            --and     A.IsActive = 1
                                                            --and d.IsActive = 1) > 1

                                             -- UNION
                              --                           select 
                                                            --IDTypeID,
                                                            --MasterOwnershipID, 
                                                            --SupplierNumber,
                                                            --[Name],
                                                            --LegalName,
                                                            --IDTypeDesc,
                                                            --CASE WHEN [IDTypeID] = 1 THEN [SAIDNumber]
                                                            --                           WHEN [IDTypeID] = 2 THEN [ForeignIDNUmber]
                                                            --                           WHEN [IDTypeID] = 3 THEN [ForeignPassportNumber]
                                                            --            END [IDNumber]
                                             --from @SupplierIdentificationIDss
                              ) as collusions

                              RETURN @collusions */
                              Return 0
END
GO
