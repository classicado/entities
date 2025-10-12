USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CopyAndCreateSupplierRecordFromUAT_12_incident]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- =============================================
CREATE   PROCEDURE [dbo].[CopyAndCreateSupplierRecordFromUAT_12_incident]
 
@NewUserEmailAddress VARCHAR(200) = 'ntando.mndawe@gmail.com',
@SupplierNumber VARCHAR(11) = 'MAAA0001024',
@SupplierNumber_Old VARCHAR(11) = 'MAAA0000775' --MAAA0000518  
AS
BEGIN



    /*
    Action Items
    ==========================================
    A -Create new user accounts  IN-PROGRESS
    B -create mapping table between new and old accounts TODO
    C -Cleanup the script , update references and connection strings., turn the script into a stored proc TODO
    D -Run the script for every old supplier, given oldSupplierNumber and newUserID  TODO   

    E - Copying if supplier record  -> Ntando to test
    ========================================================
    1  -Supplier Identification    =>DONE
    2  -Contacts                   =>DONE
    3  -Addresses                  =>DONE           
    4  -Tax                        =>DONE 
    5  -Bank Account               =>DONE           
    6  -Members/Directors          =>DONE  
    66 -MasterOwnershipNonNatural  =>DONE
    7  -Commodities                =>DONE  
    8  -Associations               =>DONE           
    9  -Notifications              =>DONE
    10 -Accreditations             =>DONE
    11 -Users                      =>DONE 
    12 -ClassificationOverview     =>DONE
    13 -Industry                   =>DONE
       -BBBEE                      =>DONE 
     
    */




/*
    --Required
    DECLARE @NewUserEmailAddress VARCHAR(200) = 'ntando.mndawe@gmail.com'  
    DECLARE @SupplierNumber VARCHAR(11) = 'MAAA0001024'
    DECLARE @SupplierNumber_Old VARCHAR(11) = 'MAAA0000775' --MAAA0000518  
*/
    ---Autopopulated
    DECLARE @MasterSupplierIdentificationID int = null
    DECLARE @MasterSupplierIdentificationID_Old int = null
    DECLARE @NewUserID int = null
     

    select  @MasterSupplierIdentificationID = MasterSupplierIdentificationID 
    From MasterSupplierIdentification msi where msi.SupplierNumber = @SupplierNumber

    select @MasterSupplierIdentificationID_Old = MasterSupplierIdentificationID 
    from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterSupplierIdentification msi where SupplierNumber = @SupplierNumber_Old 

    select @NewUserID = u.UserID 
    from ContactDetails c 
    INNER JOIN [User] u on u.UserID = c.UserID
    where c.Email = @NewUserEmailAddress 
     


    IF @NewUserID IS  not null   
        BEGIN



            --****************************************************************************************
            --****************** 1  -Supplier Identification  
            --****************************************************************************************
             
            IF @MasterSupplierIdentificationID IS NULL 
                            BEGIN
                                            print 'Supplier Not Found.Will be created'
                                            print @SupplierNumber 
                                              
                                            INSERT INTO [dbo].[MasterSupplierIdentification]
                                                            ([SupplierNumber],[SupplierInactiveReason],[IsAssociated],[IsActive],[SupplierInactiveDate],[CreateUserID],[CreatedDate],[EditUserID],[EditDate],[SupplierRegistrationSecurityNumber],[HaveBankAccount],[SupplierStateID],[TmpExpiryDate],[TmpExtendReason],[PMGSupplierStatus])
                                            select @SupplierNumber,[SupplierInactiveReason],[IsAssociated],[IsActive],[SupplierInactiveDate],@NewUserID,[CreatedDate],@NewUserID,[EditDate],[SupplierRegistrationSecurityNumber],[HaveBankAccount],[SupplierStateID],[TmpExpiryDate],[TmpExtendReason],[PMGSupplierStatus]
                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterSupplierIdentification EXT_msi
                                            WHERE 
                                            -- EXT_msi.SupplierNumber = @SupplierNumber
                                                            EXT_msi.SupplierNumber = @SupplierNumber_Old

                                            SET @MasterSupplierIdentificationID = SCOPE_IDENTITY();           
                              
                            END
                            ELSE 
                              BEGIN
                                            print 'Supplier was found' 
                                            print @MasterSupplierIdentificationID
                              END










            --*****************************************************************
            --*************   11 -Users 
            --*****************************************************************
            --*****************************************************************
            --*************   
            --*****************************************************************
            --select  @MasterSupplierIdentificationID = MasterSupplierIdentificationID From MasterSupplierIdentification msi where msi.SupplierNumber = 'MAAA0000615'
            --select  @MasterSupplierIdentificationID = MasterSupplierIdentificationID From MasterSupplierIdentification msi where msi.SupplierNumber = 'MAAA0001000'

            --select  * From MasterSupplierIdentification msi where msi.SupplierNumber = 'MAAA0000615'
            --select  * From MasterSupplierIdentification msi where msi.SupplierNumber = 'MAAA0001000'

            --select @MasterSupplierIdentificationID


            --****************************************************************************************
            --****************** 11 -User
            --****************************************************************************************
            IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterSupplierUser] WITH (NOLOCK) WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
                BEGIN
                                   /*
                                    INSERT  INTO [dbo].[LinkMasterSupplierUser] (  [UserID] ,MasterSupplierIdentificationID,[RoleID] ,[IsActive])
                                    select 
                                                            ( select top 1 NewUserID from  newAndOldUserIDmapping where OldUserID = [UserID] )  --User all users must be mapped 
                                                            ,@MasterSupplierIdentificationID,[RoleID] ,[IsActive] 
                                    from [dbo].[LinkMasterSupplierUser] EXT_lmsu     --FROM EXT 
                                    WHERE EXT_lmsu.MasterSupplierIdentificationID =  @MasterSupplierIdentificationID_Old
                                                            print 'Linked user to supplier'
                                    */

                                    INSERT  INTO [dbo].[LinkMasterSupplierUser] (  [UserID] ,MasterSupplierIdentificationID,[RoleID] ,[IsActive])
                                    select   INT_c.[UserID] ,@MasterSupplierIdentificationID, [RoleID] ,[IsActive] 
                                    from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierUser] EXT_lmsu     --FROM EXT 
                                    INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[ContactDetails] EXT_c on EXT_c.UserID = EXT_lmsu.UserID 
                                    INNER JOIN ContactDetails INT_c on INT_c.Email = EXT_c.Email 
                                    WHERE EXT_lmsu.MasterSupplierIdentificationID =  @MasterSupplierIdentificationID_Old
                                    print 'Linked user to supplier profile'

                                 --   INSERT INTO LinkMasterSupplierUser (  [UserID] ,MasterSupplierIdentificationID,[RoleID] ,[IsActive]) 
                                 --                               values ( @NewUserID, @MasterSupplierIdentificationID,3,1 )                            
                                 --   print 'Linked new user to supplier profile'
                            END
                            ELSE 
                             print 'Link user to supplier already exists'


                            /*
                            CREATE TABLE newAndOldUserIDmapping (
                                OldUserID int,
                                NewUserID int,
                            );
                            GO

                            INSERT INTO newAndOldUserIDmapping values(3281 , 3227)

                            */




            --****************************************************************************************
            --****************** 1  -Supplier  Detail
            --****************************************************************************************
            IF NOT EXISTS (SELECT 1 FROM [dbo].[MasterSupplierDetail] WITH (NOLOCK) WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
                BEGIN
                                            INSERT INTO [dbo].[MasterSupplierDetail]
                                                                                                            ([MasterSupplierIdentificationID]
                                                                                                            ,[SupplierClassificationID]
                                                                                                            ,[SupplierSubClassificationID]
                                                                                                            ,[GovernmentTypeID]
                                                                                                            ,[IDTypeID]
                                                                                                            ,[CountryOfOriginID]
                                                                                                            ,[BusinessStatusID]
                                                                                                            ,[IndustryClassificationID]
                                                                                                            ,[LegalName]
                                                                                                            ,[TradingName]
                                                                                                            ,[SAIDNumber]
                                                                                                            ,[ForeignIDNumber]
                                                                                                            ,[ForeignPassportNumber]
                                                                                                            ,[WorkPermitNumber]
                                                                                                            ,[SACompanyNumber]
                                                                                                            ,[ForeignCompanyRegistrationNumber]
                                                                                                            ,[InternationalSecuritiesIdentificationNumber]
                                                                                                            ,[SATrustRegistrationNumber]
                                                                                                            ,[ForeignTrustRegistrationNumber]
                                                                                                            ,[AccountingOfficerInternalIdentificationNumber]
                                                                                                            ,[NonProfitOrganisationNumber]
                                                                                                            ,[RegistrationDate]
                                                                                                            ,[CreatedUserID]
                                                                                                            ,[CreatedDate]
                                                                                                            ,[EditUserID]
                                                                                                            ,[EditDate]
                                                                                                            ,[CIPCSuppliedTradingName]
                                                                                                            ,[LastValidationDate]
                                                                                                            ,[IsListedOnStockExchange]
                                                                                                            ,[IsOwnedByNaturalSAPerson]
                                                                                                            ,[TotalAnnualTurnoverID]
                                                                                                            ,[FinancialYearStartDate]
                                                                                                            ,[OoSIDNumber])
                                            Select 

                                                                                                            @MasterSupplierIdentificationID --[MasterSupplierIdentificationID]
                                                                                                            ,[SupplierClassificationID]
                                                                                                            ,[SupplierSubClassificationID]
                                                                                                            ,[GovernmentTypeID]
                                                                                                            ,[IDTypeID]
                                                                                                            ,[CountryOfOriginID]
                                                                                                            ,[BusinessStatusID]
                                                                                                            ,[IndustryClassificationID]
                                                                                                            ,[LegalName]
                                                                                                            ,[TradingName]
                                                                                                            ,[SAIDNumber]
                                                                                                            ,[ForeignIDNumber]
                                                                                                            ,[ForeignPassportNumber]
                                                                                                            ,[WorkPermitNumber]
                                                                                                            ,[SACompanyNumber]
                                                                                                            ,[ForeignCompanyRegistrationNumber]
                                                                                                            ,[InternationalSecuritiesIdentificationNumber]
                                                                                                            ,[SATrustRegistrationNumber]
                                                                                                            ,[ForeignTrustRegistrationNumber]
                                                                                                            ,[AccountingOfficerInternalIdentificationNumber]
                                                                                                            ,[NonProfitOrganisationNumber]
                                                                                                            ,[RegistrationDate]
                                                                                                            ,@NewUserID --,[CreatedUserID]
                                                                                                            ,[CreatedDate]
                                                                                                            ,@NewUserID --,[EditUserID]
                                                                                                            ,[EditDate]
                                                                                                            ,[CIPCSuppliedTradingName]
                                                                                                            ,[LastValidationDate]
                                                                                                            ,[IsListedOnStockExchange]
                                                                                                            ,[IsOwnedByNaturalSAPerson]
                                                                                                            ,[TotalAnnualTurnoverID]
                                                                                                            ,[FinancialYearStartDate]
                                                                                                            ,[OoSIDNumber]
                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterSupplierDetail] EXT_msd WITH (NOLOCK)                                                    
                                            WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID_Old 
                                            print 'created supplier details'

                                            INSERT LinkMasterSupplierIdentification VALUES( @MasterSupplierIdentificationID,SCOPE_IDENTITY())
                                            print 'created link supplier details'

                            END
                            ELSE  print 'supplier and link supplier details already exists'



            --****************************************************************************************
            --****************** 2  -Contacts
            --****************************************************************************************
            IF NOT EXISTS (SELECT 1  
                                                                            --SELECT  c.MasterContactID 
                                                                            FROM [dbo].[MasterContact] c WITH (NOLOCK) 
                                                                            INNER JOIN LinkMasterSupplierContact l WITH (NOLOCK) on l.MasterContactID = c.MasterContactID
                                                                            WHERE MasterSupplierID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableMasterContact TABLE (
                                                                    [MasterContactID] [int]  NOT NULL,
                                                                    [ContactTypeID] [int] NULL,
                                                                    [PreferredCommunicationMethodID] [int] NOT NULL,
                                                                    [IsPreferred] [bit] NOT NULL,
                                                                    [Name] [varchar](500) NULL,
                                                                    [Surname] [varchar](500) NULL,
                                                                    [EmailAddress] [varchar](500) NULL,
                                                                    [TelephoneNumber] [varchar](50) NULL,
                                                                    [CellphoneNumber] [varchar](50) NULL,
                                                                    [FaxNumber] [varchar](50) NULL,
                                                                    [TollFreeNumber] [varchar](50) NULL,
                                                                    [WebsiteAddress] [varchar](50) NULL,
                                                                    [CreatedUserID] [int] NOT NULL,
                                                                    [CreatedDate] [datetime] NOT NULL,
                                                                    [EditUserID] [int] NOT NULL,
                                                                    [EditDate] [datetime] NOT NULL,
                                                                    [IsActive] [bit] NOT NULL,
                                                                    [IDTypeID] [int] NULL,
                                                                    [SAIDNumber] [varchar](50) NULL,
                                                                    [ForeignIDNumber] [varchar](50) NULL,
                                                                    [ForeignPassportNumber] [varchar](50) NULL,
                                                                    [WorkPermit] [varchar](50) NULL,
                                                                    [PreferCellphone] [bit] NOT NULL,
                                                                    [PreferEmail] [bit] NOT NULL,
                                                                    [PreferTelephone] [bit] NOT NULL,
                                                                    [PreferFax] [bit] NOT NULL,
                                                                    [PreferPostal] [bit] NOT NULL,
                                                                    [PreferSMS] [bit] NOT NULL,
                                                                    [CSDUser] [bit] NULL,
                                                                    [FundingPartnerLegalName] [varchar](120) NULL,
                                                                    [IsPrivate] [bit] NOT NULL,
                                                                        MasterContactID_Old int
                                                                    );

                                            INSERT INTO [dbo].[MasterContact]
                                                            (
                                                                [ContactTypeID],
                                                                [PreferredCommunicationMethodID],
                                                                [IsPreferred],
                                                                [Name],
                                                                [Surname],
                                                                [EmailAddress],
                                                                [TelephoneNumber],
                                                                [CellphoneNumber],
                                                                [FaxNumber],
                                                                [TollFreeNumber],
                                                                [WebsiteAddress],
                                                                [CreatedUserID],
                                                                [CreatedDate],
                                                                [EditUserID],
                                                                [EditDate],
                                                                [IsActive],
                                                                [IDTypeID],
                                                                [SAIDNumber],
                                                                [ForeignIDNumber],
                                                                [ForeignPassportNumber],
                                                                [WorkPermit],
                                                                [PreferCellphone],
                                                                [PreferEmail],
                                                                [PreferTelephone],
                                                                [PreferFax],
                                                                [PreferPostal],
                                                                [PreferSMS],
                                                                [CSDUser],
                                                                [FundingPartnerLegalName],
                                                                [IsPrivate]
                                                            )
                                                            OUTPUT INSERTED.* INTO @MyTempTableMasterContact([MasterContactID],[ContactTypeID],[PreferredCommunicationMethodID],[IsPreferred],[Name],[Surname],[EmailAddress],[TelephoneNumber],[CellphoneNumber],[FaxNumber],[TollFreeNumber],[WebsiteAddress],[CreatedUserID],[CreatedDate],[EditUserID],[EditDate],[IsActive],[IDTypeID],[SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[WorkPermit],[PreferCellphone],[PreferEmail],[PreferTelephone],[PreferFax],[PreferPostal],[PreferSMS],[CSDUser],[FundingPartnerLegalName],[IsPrivate])
                                                            select 
                                                                [ContactTypeID],
                                                                [PreferredCommunicationMethodID],
                                                                [IsPreferred],
                                                                [Name],
                                                                [Surname],
                                                                [EmailAddress],
                                                                [TelephoneNumber],
                                                                [CellphoneNumber],
                                                                [FaxNumber],
                                                                [TollFreeNumber],
                                                                [WebsiteAddress],
                                                                 @NewUserID, --[CreatedUserID],
                                                                [CreatedDate],
                                                                 @NewUserID, --[EditUserID],
                                                                [EditDate],
                                                                [IsActive],
                                                                [IDTypeID],
                                                                [SAIDNumber],
                                                                [ForeignIDNumber],
                                                                [ForeignPassportNumber],
                                                                [WorkPermit],
                                                                [PreferCellphone],
                                                                [PreferEmail],
                                                                [PreferTelephone],
                                                                [PreferFax],
                                                                [PreferPostal],
                                                                [PreferSMS],
                                                                [CSDUser],
                                                                [FundingPartnerLegalName],
                                                                [IsPrivate]      
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterContact]
                                                            WHERE MasterContactID in ( 
                                                                                            SELECT  EXT_c.MasterContactID 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterContact] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].LinkMasterSupplierContact l WITH (NOLOCK) on l.MasterContactID = EXT_c.MasterContactID
                                                                                            WHERE MasterSupplierID = @MasterSupplierIdentificationID_Old  
                                                                            )

                                                                            /*                                                           
                                                                            print 'created supplier contacts'

                                                                            DECLARE @MasterContactID int = SCOPE_IDENTITY()
                                                                            
                                                                            INSERT LinkMasterSupplierContact VALUES( @MasterContactID, @MasterSupplierIdentificationID )
                                                                            print 'created link supplier contacts'

                                                                            INSERT LinkMasterContactUser VALUES( @MasterContactID , @NewUserID)
                                                                            print 'created link supplier user' 

                                                                            */


                                                                            UPDATE @MyTempTableMasterContact set MasterContactID_Old = EXT_Table_B.MasterContactID
                                                                            FROM @MyTempTableMasterContact AS Table_A
                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterContact AS EXT_Table_B 
                                                                            ON 
                                                                            EXT_Table_B.[IsPreferred] = Table_A.[IsPreferred] AND 
                                                                            EXT_Table_B.[IsPrivate] = Table_A.[IsPrivate] AND 
                                                                            EXT_Table_B.[Name] = Table_A.[Name] AND 
                                                                            EXT_Table_B.[Surname] = Table_A.[Surname] AND 
                                                                            EXT_Table_B.[IsActive] = Table_A.[IsActive] AND 
                                                                            EXT_Table_B.[IDTypeID] = Table_A.[IDTypeID] AND 
                                                                            EXT_Table_B.[ContactTypeId] = Table_A.[ContactTypeId] AND 
                                                                            EXT_Table_B.[SAIDNumber] = Table_A.[SAIDNumber] AND 
                                                                            EXT_Table_B.[ForeignIDNumber] = Table_A.[ForeignIDNumber] AND 
                                                                            EXT_Table_B.[ForeignPassportNumber] = Table_A.[ForeignPassportNumber] AND 
                                                                            EXT_Table_B.[WorkPermit] = Table_A.[WorkPermit] AND 
                                                                            EXT_Table_B.[EmailAddress] = Table_A.[EmailAddress] AND 
                                                                            EXT_Table_B.[TelephoneNumber] = Table_A.[TelephoneNumber] AND 
                                                                            EXT_Table_B.[CellphoneNumber] = Table_A.[CellphoneNumber] AND 
                                                                            EXT_Table_B.[FaxNumber] = Table_A.[FaxNumber] AND 
                                                                            EXT_Table_B.[PreferCellphone] = Table_A.[PreferCellphone] AND 
                                                                            EXT_Table_B.[PreferEmail] = Table_A.[PreferEmail] AND 
                                                                            EXT_Table_B.[PreferTelephone] = Table_A.[PreferTelephone] AND 
                                                                            EXT_Table_B.[PreferFax] = Table_A.[PreferFax] AND 
                                                                            EXT_Table_B.[PreferPostal] = Table_A.[PreferPostal] AND 
                                                                            EXT_Table_B.[PreferSMS] = Table_A.[PreferSMS] AND 
                                                                            EXT_Table_B.[TollFreeNumber] = Table_A.[TollFreeNumber] AND 
                                                                            EXT_Table_B.[WebsiteAddress] = Table_A.[WebsiteAddress] AND 
                                                                          --  EXT_Table_B.[CreatedUserID] = Table_A.[CreatedUserID] AND 
                                                                            EXT_Table_B.[CreatedDate] = Table_A.[CreatedDate] AND 
                                                                          --  EXT_Table_B.[EditUserID] = Table_A.[EditUserID] AND 
                                                                            EXT_Table_B.[EditDate] = Table_A.[EditDate] AND 
                                                                            EXT_Table_B.[CSDUser] = Table_A.[CSDUser] AND  
                                                                            EXT_Table_B.[FundingPartnerLegalName] = Table_A.[FundingPartnerLegalName]



                                                                            DECLARE @MasterContactID int = SCOPE_IDENTITY()
                                                                            IF @MasterContactID  IS NOT NULL
                                                                                            BEGIN
                                                                                                print 'created supplier contacts'


                                                                                                INSERT INTO [LinkMasterSupplierContact](MasterSupplierID                ,MasterContactID) 
                                                                                                SELECT @MasterSupplierIdentificationID, MasterContactID 
                                                                                                FROM   @MyTempTableMasterContact  
                                                                                                print 'created all links for supplier contacts'


                                                                                                INSERT INTO [LinkMasterContactUser](UserID    ,MasterContactID) 
                                                                                                SELECT @NewUserID, MasterContactID 
                                                                                                FROM   @MyTempTableMasterContact  
                                                                                                print 'created all links for supplier contact users'
    /*
                                                                                                INSERT INTO [LinkMasterContactUser](UserID    ,MasterContactID) 
                                                                                                SELECT top 1 CreatedUserID, MasterContactID 
                                                                                                FROM   @MyTempTableMasterContact   
                                                                                                print 'created all links for supplier contact users'
    */
                                                                                                --************************** Insert into LinkMasterContactType *****************
                                                                                                --*****************************************************************************  
                                                                                                INSERT INTO [LinkMasterContactType]( ContactTypeID,MasterContactID,CreatedUserID,CreatedDate,EditUserID,EditDate) 
                                                                                                SELECT 
                                                                                                Ext_lmct.ContactTypeID
                                                                                                ,t_2.MasterContactID
                                                                                                ,@NewUserID --,Ext_lmct.CreatedUserID
                                                                                                ,Ext_lmct.CreatedDate
                                                                                                ,@NewUserID --,Ext_lmct.EditUserID
                                                                                                ,Ext_lmct.EditDate
                                                                                                FROM  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].LinkMasterContactType Ext_lmct 
                                                                                                INNER JOIN @MyTempTableMasterContact t_2 on t_2.MasterContactID_Old =  Ext_lmct.MasterContactID

                                                                                                print 'created all links for supplier contact types for the users'
                                                                                                --*****************************************************************************
                                                                                                --*****************************************************************************      
                                                                                            END
                                                                           ELSE 
                                                                                            print 'contacts was not found for this supplier'


                                            END
                                            ELSE  print 'supplier and link supplier contacts already exists'




            --****************************************************************************************
            --****************** 4   -Tax  --Contains single insert
            --****************************************************************************************
 begin try 

            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterTax] c WITH (NOLOCK) 
                                                                            INNER JOIN LinkMasterSupplierTax l WITH (NOLOCK) on l.MasterTaxID = c.MasterTaxID
                                                                            WHERE MasterSupplierID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN



                                            DECLARE @IncomeTaxStatusID_Old int = null
                                            DECLARE @PAYEStatusID_Old int = null
                                            DECLARE @VATStatusID_Old int = null

                                            DECLARE @IncomeTaxStatusID_new int = null
                                            DECLARE @PAYEStatusID_new int = null
                                            DECLARE @VATStatusID_new int = null

                                            SELECT  
                                             @IncomeTaxStatusID_Old = EXT_c.IncomeTaxStatusID  
                                            ,@PAYEStatusID_Old = EXT_c.PAYEStatusID  
                                            ,@VATStatusID_Old = EXT_c.VATStatusID 
                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTax] EXT_c WITH (NOLOCK) 
                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierTax] l WITH (NOLOCK) on l.[MasterTaxID] = EXT_c.[MasterTaxID] AND MasterSupplierID = @MasterSupplierIdentificationID_Old 


                                            IF @IncomeTaxStatusID_Old is not null
                                                BEGIN 


                                                    INSERT INTO [MasterTaxStatus] 
                                                        ( TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse)
                                                    select 
                                                        TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse
                                                    FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTaxStatus] EXT_s
                                                    where  EXT_s.MasterTaxStatusID  =@IncomeTaxStatusID_Old

                                                    SET @IncomeTaxStatusID_new = SCOPE_IDENTITY()

                                            END

                                            IF @PAYEStatusID_Old is not null
                                                BEGIN 


                                                    INSERT INTO [MasterTaxStatus] 
                                                        ( TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse)
                                                    select 
                                                        TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse
                                                    FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTaxStatus] EXT_s
                                                    where  EXT_s.MasterTaxStatusID  =@PAYEStatusID_Old

                                                    SET @PAYEStatusID_new = SCOPE_IDENTITY()

                                            END


                                            IF @VATStatusID_Old is not null
                                                BEGIN 


                                                    INSERT INTO [MasterTaxStatus] 
                                                        ( TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse)
                                                    select 
                                                        TaxClearanceCertificateExpiryDate,IsValidCertificate,ValidationResponse
                                                    FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTaxStatus] EXT_s
                                                    where  EXT_s.MasterTaxStatusID  =@VATStatusID_Old

                                                    SET @VATStatusID_new = SCOPE_IDENTITY()

                                            END




                                            INSERT INTO [dbo].[MasterTax]
                                                                                                            (
                                                                                                            [IsRegistered]
                                                                                                            ,[IncomeTaxStatusID]
                                                                                                            ,[IncomeTaxNumber]
                                                                                                            ,[PAYEStatusID]
                                                                                                            ,[PAYENumber]
                                                                                                            ,[VATStatusID]
                                                                                                            ,[VATNumber]
                                                                                                            ,[LastValidationDate]
                                                                                                            ,[NextValidationDate]
                                                                                                            ,[TaxClearanceCertificateExpiryDate]
                                                                                                            ,[CreatedUserID]
                                                                                                            ,[CreatedDate]
                                                                                                            ,[EditUserID]
                                                                                                            ,[EditDate]
                                                                                                            ,[IsValidCertificate]
                                                                                                            ,[ValidationResponse]
                                                                                                            ,[IsVATVendor]
                                                                                                            ,[TaxPinNumber]
                                                                                                            )
                                                            select 
                                                                                                            [IsRegistered]
                                                                                                            ,@IncomeTaxStatusID_new -- [IncomeTaxStatusID]
                                                                                                            ,[IncomeTaxNumber]
                                                                                                            ,@PAYEStatusID_new -- [PAYEStatusID]
                                                                                                            ,[PAYENumber]
                                                                                                            ,@VATStatusID_new -- [VATStatusID]
                                                                                                            ,[VATNumber]
                                                                                                            ,[LastValidationDate]
                                                                                                            ,[NextValidationDate]
                                                                                                            ,[TaxClearanceCertificateExpiryDate]
                                                                                                            ,@NewUserID --,[CreatedUserID]
                                                                                                            ,[CreatedDate]
                                                                                                            ,@NewUserID --,[EditUserID]
                                                                                                            ,[EditDate]
                                                                                                            ,[IsValidCertificate]
                                                                                                            ,[ValidationResponse]
                                                                                                            ,[IsVATVendor]
                                                                                                            ,[TaxPinNumber]

                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTax]
                                                            WHERE MasterTaxID in ( 
                                                                                            SELECT  EXT_c.[MasterTaxID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterTax] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierTax] l WITH (NOLOCK) on l.[MasterTaxID] = EXT_c.[MasterTaxID] AND MasterSupplierID = @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            print 'created supplier tax'

                                                                            DECLARE @MasterTaxID int = SCOPE_IDENTITY()
                                                                            INSERT [LinkMasterSupplierTax] VALUES( @MasterTaxID, @MasterSupplierIdentificationID )
                                                                            print 'created link supplier tax'
                                                           
                                            END
                                            ELSE  print 'supplier and link supplier tax already exists'

end try 
     begin catch
          print 'Failed to create subet '
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 5   -BankAccount
            --****************************************************************************************
begin try             
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterBankAccount] c WITH (NOLOCK) 
                                                                            INNER JOIN LinkMasterBankAccount l WITH (NOLOCK) on l.MasterBankAccountID = c.MasterBankAccountID
                                                                            WHERE MasterSupplierIdentificationID= @MasterSupplierIdentificationID
                                                                            )
                BEGIN
                            DECLARE @MyTempTableVar5 TABLE (NewlyInsertedID int );

                                            INSERT INTO [dbo].[MasterBankAccount]
                                                                                                            (
                                                                                                                            [BankAccountTypeID]
                                                                                                                            ,[BankName]
                                                                                                                            ,[BranchNumber]
                                                                                                                            ,[BranchName]
                                                                                                                            ,[AccountNumber]
                                                                                                                            ,[AccountHolder]
                                                                                                                            ,[IsPreferredAccount]
                                                                                                                            ,[ActiveStartDate]
                                                                                                                            ,[ActiveEndDate]
                                                                                                                            ,[IsActive]
                                                                                                                            ,[CreatedUserID]
                                                                                                                            ,[CreatedDate]
                                                                                                                            ,[EditUserID]
                                                                                                                            ,[EditDate]
                                                                                                                            --,[MasterBankAccountID]
                                                                                                                            ,[BankID]
                                                                                                                            ,[IsForeignBankAccount]
                                                                                                                            ,[AddressLine1]
                                                                                                                            ,[AddressLine2]
                                                                                                                            ,[CountryID]
                                                                                                                            ,[PostalCode]
                                                                                                                            ,[Title]
                                                                                                                            ,[Initials]
                                                                                                                            ,[FirstName]
                                                                                                                            ,[LastName]
                                                                                                                            ,[IsIdentifierLinkedAtBank]
                                                                                                                            ,[IsSharedFundingAccount]
                                                                                                                            ,[IsSIImport]
                                                                                                                            ,[BankVerificationStatusID2]
                                                                                                                            ,[BankVerificationStatusID]
                                                                                                                            ,[IsPersonalAccount]
                                                                                                                            ,[BankAccountStateID]
                                                                                                            )
                                                            OUTPUT INSERTED.MasterBankAccountID INTO @MyTempTableVar5(NewlyInsertedID) 
                                                            select 
                                                                            [BankAccountTypeID]
                                                                            ,[BankName]
                                                                            ,[BranchNumber]
                                                                            ,[BranchName]
                                                                            ,[AccountNumber]
                                                                            ,[AccountHolder]
                                                                            ,[IsPreferredAccount]
                                                                            ,[ActiveStartDate]
                                                                            ,[ActiveEndDate]
                                                                            ,[IsActive]
                                                                            ,@NewUserID --,[CreatedUserID]
                                                                            ,[CreatedDate]
                                                                            ,@NewUserID --,[EditUserID]
                                                                            ,[EditDate]
                                                                            --,[MasterBankAccountID]
                                                                            ,[BankID]
                                                                            ,[IsForeignBankAccount]
                                                                            ,[AddressLine1]
                                                                            ,[AddressLine2]
                                                                            ,[CountryID]
                                                                            ,[PostalCode]
                                                                            ,[Title]
                                                                            ,[Initials]
                                                                            ,[FirstName]
                                                                            ,[LastName]
                                                                            ,[IsIdentifierLinkedAtBank]
                                                                            ,[IsSharedFundingAccount]
                                                                            ,[IsSIImport]
                                                                            ,[BankVerificationStatusID2]
                                                                            ,[BankVerificationStatusID]
                                                                            ,[IsPersonalAccount]
                                                                            ,[BankAccountStateID]

                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterBankAccount]
                                                            WHERE MasterBankAccountID in ( 
                                                                                            SELECT  EXT_c.[MasterBankAccountID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterBankAccount] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterBankAccount] l WITH (NOLOCK) on l.[MasterBankAccountID] = EXT_c.[MasterBankAccountID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                                            --WHERE IsPreferredAccount = 1 
                                                                            )
                                                                            

                                                                            DECLARE @MasterBankAccountID int = SCOPE_IDENTITY()
                                                                            IF @MasterBankAccountID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier bank'
                                                                                            --INSERT [LinkMasterBankAccount] VALUES( @MasterSupplierIdentificationID ,@MasterBankAccountID)
                                                                                            --print 'created link supplier bank'
                                                                                            INSERT INTO [LinkMasterBankAccount](MasterSupplierIdentificationID  ,MasterBankAccountID) 
                                                                                            SELECT @MasterSupplierIdentificationID, NewlyInsertedID 
                                                                                            FROM   @MyTempTableVar5  
                                                                                            print 'created all links for supplier bank'


                                                                                            INSERT INTO [LinkMasterBankAccountContacts](MasterBankAccountID  ,MasterContactID,[ReceiveFundingPartnerOTP] ) 
                                                                                            SELECT   NewlyInsertedID , (select top 1 MasterContactID from @MyTempTableMasterContact where ContactTypeID = 5 ) , 1
                                                                                            FROM   @MyTempTableVar5  
                                                                                            print 'created all links for supplier bank'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'bank account was not found for this supplier'
                                            END
                                            ELSE  print 'supplier and link supplier bank already exists'


end try 
     begin catch
          print 'Failed to create subet '
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 3   -Address
            --****************************************************************************************
begin try             
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterAddress] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierAddress] l WITH (NOLOCK) on l.MasterAddressID = c.MasterAddressID AND MasterSupplierID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableVar3 TABLE ( NewlyInsertedID int );

                                            INSERT INTO [dbo].[MasterAddress]
                                                                                                            (
                                                                                                                [AddressTypeID],
                                                                                                                [CountryID],
                                                                                                                [ProvinceID],
                                                                                                                [MunicipalityID],
                                                                                                                [SuburbID],
                                                                                                                [SameAsDelivery],
                                                                                                                [SameAsPayment],
                                                                                                                [SameAsPhysical],
                                                                                                                [SameAsPostal],
                                                                                                                [IsPreferred],
                                                                                                                [IsActive],
                                                                                                                [AddressLine1],
                                                                                                                [AddressLine2],
                                                                                                                [PostalCode],
                                                                                                                [CreatedUserID],
                                                                                                                [CreatedDate],
                                                                                                                [EditUserID],
                                                                                                                [EditDate],
                                                                                                                [CityID],
                                                                                                                [WardID],
                                                                                                                            [DistrictID]
                                                                                            
                                                                                                            )
                                                            OUTPUT INSERTED.MasterAddressID INTO @MyTempTableVar3(NewlyInsertedID)
                                                            select 
                                                                                [AddressTypeID],
                                                                                [CountryID],
                                                                                [ProvinceID],
                                                                                [MunicipalityID],
                                                                                [SuburbID],
                                                                                [SameAsDelivery],
                                                                                [SameAsPayment],
                                                                                [SameAsPhysical],
                                                                                [SameAsPostal],
                                                                                [IsPreferred],
                                                                                [IsActive],
                                                                                [AddressLine1],
                                                                                [AddressLine2],
                                                                                [PostalCode],
                                                                               @NewUserID,-- [CreatedUserID],
                                                                                [CreatedDate],
                                                                               @NewUserID, -- [EditUserID],
                                                                                [EditDate],
                                                                                [CityID],
                                                                                [WardID],
                                                                                            [DistrictID]

                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterAddress]
                                                            WHERE MasterAddressID in ( 
                                                                                            SELECT  EXT_c.[MasterAddressID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterAddress] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierAddress] l WITH (NOLOCK) on l.[MasterAddressID] = EXT_c.[MasterAddressID] AND MasterSupplierID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            DECLARE @MasterAddressID int = SCOPE_IDENTITY()
                                                                            IF @MasterAddressID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier address'
                                                                            --             INSERT [LinkMasterSupplierAddress] VALUES( @MasterSupplierIdentificationID ,@MasterAddressID)
                                                                            --             print 'created link supplier address'

                                                                                            INSERT INTO [LinkMasterSupplierAddress](MasterSupplierID                ,MasterAddressID) 
                                                                                            SELECT @MasterSupplierIdentificationID, NewlyInsertedID 
                                                                                            FROM   @MyTempTableVar3  
                                                                                            print 'created all links for supplier address'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'address was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier address already exists'



end try 
     begin catch
          print 'Failed to create subet MasterAddress'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 8  -Supplier Association
            --****************************************************************************************
begin try              
            IF NOT EXISTS (SELECT 1 FROM [dbo].[MasterSupplierAssociation] WITH (NOLOCK) WHERE [MasterSupplierIdentificationIDRequestor] = @MasterSupplierIdentificationID)
                BEGIN

                            IF @MasterSupplierIdentificationID_Old = 1347105  --ONce off hardcoded because there is only one record with Association
                                            BEGIN
                                                            INSERT INTO [dbo].[MasterSupplierAssociation](
                                                                                                            MasterSupplierIdentificationIDRequestor,
                                                                                                            MasterSupplierIdentificationIDRequested,
                                                                                                            AssociationTypeID,
                                                                                                            AssociationStatusID,
                                                                                                            CreatedUserID,
                                                                                                            CreatedDate,
                                                                                                            EditUserID,
                                                                                                            EditDate
                                                                            )
                                                            SELECT 
                                                                                            MasterSupplierIdentificationIDRequestor,
                                                                                            MasterSupplierIdentificationIDRequested,
                                                                                            AssociationTypeID,
                                                                                            AssociationStatusID,
                                                                                            @NewUserID, --,CreatedUserID,
                                                                                            CreatedDate,
                                                                                            @NewUserID, --, EditUserID,
                                                                                            EditDate 
                                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterSupplierAssociation]
                                                                                            WHERE MasterSupplierIdentificationIDRequestor = 1347105

                                            END
                END

end try 
     begin catch
          print 'Failed to create subet Association'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 9   -Notifications
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterNotification] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierNotification] l WITH (NOLOCK) on l.MasterNotificationID = c.MasterNotificationID AND MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableVar TABLE (
                                            NewlyInsertedID int 
                                            );

                                            INSERT INTO [dbo].[MasterNotification]
                                                                                                            (
                                                                                                                            [NotificationTypeID]
                                                                                                                            ,[NoticationCategoryID]
                                                                                                                            ,[IsActive]
                                                                                                                            ,[EditDate]
                                                                                                                            ,[EditUserID]
                                                                                                                            ,[CreatedDate]
                                                                                                                            ,[CreatedUserID]
                                                                                                            )
                                                            OUTPUT INSERTED.MasterNotificationID INTO @MyTempTableVar(NewlyInsertedID)

                                                            select 
                                                                                            [NotificationTypeID]
                                                                                            ,[NoticationCategoryID]
                                                                                            ,[IsActive]
                                                                                            ,[EditDate]
                                                                                            ,@NewUserID --,[EditUserID]
                                                                                            ,[CreatedDate]
                                                                                            ,@NewUserID --,[CreatedUserID]
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterNotification]
                                                            WHERE MasterNotificationID in ( 
                                                                                            SELECT  EXT_c.[MasterNotificationID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterNotification] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [LinkMasterSupplierNotification] EXT_l WITH (NOLOCK) on EXT_l.[MasterNotificationID] = EXT_c.[MasterNotificationID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            DECLARE @MasterNotificationID int = SCOPE_IDENTITY()
                                                                            IF @MasterNotificationID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier Notifications'
                                                                                            INSERT INTO [LinkMasterSupplierNotification](MasterSupplierIdentificationID                ,MasterNotificationID) 
                                                                                            SELECT @MasterSupplierIdentificationID, NewlyInsertedID 
                                                                                            FROM   @MyTempTableVar  
                                                                                            print 'created all links for supplier Notifications'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'Notifications was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier Notifications already exists'


end try 
     begin catch
          print 'Failed to create subet Notifications'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 12   -MasterIndustryClassification
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                            FROM [dbo].[MasterIndustryClassification] c WITH (NOLOCK) 
                            WHERE  MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                            )
                BEGIN
                       INSERT INTO [dbo].[MasterIndustryClassification]
                            (
                                [MasterSupplierIdentificationID]
                                ,[MDIndustryClassificationID]
                                ,[PercentageRanking]
                                ,[CoreIndustryIndicator]
                                ,[CreatedUserID]
                                ,[CreatedDate]
                                ,[EditUserID]
                                ,[EditDate]
                            )
                        select 
                                @MasterSupplierIdentificationID
                                ,[MDIndustryClassificationID]
                                ,[PercentageRanking]
                                ,[CoreIndustryIndicator]
                                ,@NewUserID --,[CreatedUserID]
                                ,[CreatedDate]
                                ,@NewUserID --,[EditUserID]
                                ,[EditDate]
                                  
                                from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterIndustryClassification] 
                                WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID_Old 

                                print 'created supplier IndustryClassification'
                                                            
                            END
                            ELSE  print 'supplier and link supplier IndustryClassification already exists'


end try 
     begin catch
        print  @NewUserID
        print  'UserID'
          print 'Failed to create subet IndustryClassification'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --******************    -BBBEE
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterBBBEEDetails] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierBBBEEDetails] l WITH (NOLOCK) on l.MasterBBBEEDetailsID = c.MasterBBBEEDetailsID AND MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN
              
                                            INSERT INTO [dbo].[MasterBBBEEDetails]
                                                                                                            (
                                                                                                                            [CertificateTypeID],
                                                                                                                            [SectorCharterID],
                                                                                                                            [SubSectorCharterID],
                                                                                                                            [BBBEEVerificationRegulatorID],
                                                                                                                            [CertificateNumber],
                                                                                                                            [CertificateIssueDate],
                                                                                                                            [CertificateIssueExpiryDate],
                                                                                                                            [SwornAffidavitExpiryDate],
                                                                                                            [IsVerified],
                                                                                                                            [VerificationRegulatorName],
                                                                                                                            [VerificationRegulatorFirmName],
                                                                                                                            [VerificationRegulatorFirmPracticeNumber],
                                                                                                                            [VerificationRegulatorStatus],
                                                                                                                            [BBBEEStatusLevelOfContributorID],
                                                                                                                            [BlackOwnership],
                                                                                                                            [BlackWomanOwnership],
                                                                                                                            [BlackYouth],
                                                                                                                            [BlackDisabled],
                                                                                                                            [BlackUnemployed],
                                                                                                                            [BlackMilitaryVeterans],
                                                                                                                            [BlackLivingInRuralAreas],
                                                                                                                            [BlackLivingInTownships], 
                                                                                                                            [IsAcceptUnderstandAffidavid],
                                                                                                                            [CertificateSignByName],
                                                                                                                            [CertificateSignDate],
                                                                                                                            [ValueAddingSupplier],
                                                                                                                            [AccountingOfficer],
                                                                                                                            [SAIPANumber],
                                                                                                                            [SAICANumber],
                                                                                                                            [EditDate],
                                                                                                                            [EditUserID],
                                                                                                                            [CreatedDate],
                                                                                                                            [CreatedUserID],
                                                                                                                            [IRBARegisteredAuditorID],
                                                                                                                            [SANASAccreditedAgencyID],
                                                                                                                            [OwnershipScore],
                                                                                                                            [ManagementControlScore],
                                                                                                                            [EmploymentEquityScore],
                                                                                                                            [SkillsDevelopmentScore],
                                                                                                                            [PreferentialProcurementScore],
                                                                                                                            [EnterpriseDevelopmentScore],
                                                                                                                            [SocioEconomicDevelopmentScore],
                                                                                                                            [EnterpriseSupplierDevelopmentScore],
                                                                                                                            [LandOwnershipScore],
                                                                                                                            [EmpowermentFinancingScore],
                                                                                                                            [AccessFinancialServicesScore],
                                                                                                                            [EconomicDevelopmentScore],
                                                                                                                            [ForeignOwnershipScore],
                                                                                                                            [EmpoweringSupplier],
                                                                                                                            [LastValidationDate],
                                                                                                                            [ValidationStatusID],
                                                                                                                            [BBBEEStatusID]
                                                                                                            )
                                                            --OUTPUT INSERTED.MasterBBBEEDetailsID INTO @MyTempTableVar(NewlyInsertedID)

                                                            select 
                                                                            [CertificateTypeID],
                                                                            [SectorCharterID],
                                                                            [SubSectorCharterID],
                                                                            [BBBEEVerificationRegulatorID],
                                                                            [CertificateNumber],
                                                                            [CertificateIssueDate],
                                                                            [CertificateIssueExpiryDate],
                                                                            [SwornAffidavitExpiryDate],
                                                            [IsVerified],
                                                                            [VerificationRegulatorName],
                                                                            [VerificationRegulatorFirmName],
                                                                            [VerificationRegulatorFirmPracticeNumber],
                                                                            [VerificationRegulatorStatus],
                                                                            [BBBEEStatusLevelOfContributorID],
                                                                            [BlackOwnership],
                                                                            [BlackWomanOwnership],
                                                                            [BlackYouth],
                                                                            [BlackDisabled],
                                                                            [BlackUnemployed],
                                                                            [BlackMilitaryVeterans],
                                                                            [BlackLivingInRuralAreas],
                                                                            [BlackLivingInTownships], 
                                                                            [IsAcceptUnderstandAffidavid],
                                                                            [CertificateSignByName],
                                                                            [CertificateSignDate],
                                                                            [ValueAddingSupplier],
                                                                            [AccountingOfficer],
                                                                            [SAIPANumber],
                                                                            [SAICANumber],
                                                                            [EditDate],
                                                                            @NewUserID, --[EditUserID],
                                                                            [CreatedDate],
                                                                            @NewUserID, --[CreatedUserID],
                                                                            [IRBARegisteredAuditorID],
                                                                            [SANASAccreditedAgencyID],
                                                                            [OwnershipScore],
                                                                            [ManagementControlScore],
                                                                            [EmploymentEquityScore],
                                                                            [SkillsDevelopmentScore],
                                                                            [PreferentialProcurementScore],
                                                                            [EnterpriseDevelopmentScore],
                                                                            [SocioEconomicDevelopmentScore],
                                                                            [EnterpriseSupplierDevelopmentScore],
                                                                            [LandOwnershipScore],
                                                                            [EmpowermentFinancingScore],
                                                                            [AccessFinancialServicesScore],
                                                                            [EconomicDevelopmentScore],
                                                                            [ForeignOwnershipScore],
                                                                            [EmpoweringSupplier],
                                                                            [LastValidationDate],
                                                                            [ValidationStatusID],
                                                                            [BBBEEStatusID]
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterBBBEEDetails]
                                                            WHERE MasterBBBEEDetailsID in ( 
                                                                                            SELECT  EXT_c.[MasterBBBEEDetailsID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterBBBEEDetails] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierBBBEEDetails] l WITH (NOLOCK) on l.[MasterBBBEEDetailsID] = EXT_c.[MasterBBBEEDetailsID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            DECLARE @MasterBBBEEDetailsID int = SCOPE_IDENTITY()
                                                                            IF @MasterBBBEEDetailsID  IS NOT NULL  
                                                                                            BEGIN
                                                                                            print 'created supplier MasterBBBEEDetails'
                                                                                            INSERT [LinkMasterSupplierBBBEEDetails] VALUES( @MasterSupplierIdentificationID ,@MasterBBBEEDetailsID)
                                                                                            print 'created link supplier MasterBBBEEDetails'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'MasterBBBEEDetails was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier MasterBBBEEDetails already exists'


end try 
     begin catch
          print 'Failed to create subet BBBEEDetails'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 6   -MasterOwnership
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterOwnership] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierOwnership] l WITH (NOLOCK) on l.MasterOwnershipID = c.MasterOwnershipID AND MasterSupplierID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableMasterOwnership TABLE (
                                                [MasterOwnershipID] [int] NOT NULL,
                                                [IsRegistered] [bit] NULL,
                                                [CountryID] [int] NULL,
                                                [IDTypeID] [int] NULL,
                                                [DirectorStatusID] [int] NULL,
                                                [IDNumber] [varchar](50) NULL,
                                                [SAIDNumber] [varchar](50) NULL,
                                                [ForeignIDNUmber] [varchar](50) NULL,
                                                [ForeignPassportNumber] [varchar](50) NULL,
                                                [WorkPermitNumber] [varchar](50) NULL,
                                                [Name] [varchar](500) NULL,
                                                [Surname] [varchar](500) NULL,
                                                [AppointmentDate] [datetime] NULL,
                                                [IsActive] [bit] NOT NULL,
                                                [CeatedUserID] [int] NOT NULL,
                                                [CreatedDate] [datetime] NOT NULL,
                                                [EditUserID] [int] NOT NULL,
                                                [EditDate] [datetime] NOT NULL,
                                                [DirectorTypeID] [int] NULL,
                                                [LastValidationDate] [datetime] NOT NULL,
                                                [CellphoneNumber] [varchar](50) NULL,
                                                [Email] [varchar](50) NULL,
                                                [EthnicGroupID] [int] NULL,
                                                [GenderID] [int] NULL,
                                                [IsOwner] [bit] NOT NULL,
                                                [IsSIImport] [bit] NOT NULL,
                                                [OwnershipPercentage] [numeric](18, 2) NULL,
                                                [SuburbID] [int] NULL,
                                                [MasterOwnershipID_Old] [int] NULL
                                            );

                                            INSERT INTO [dbo].[MasterOwnership]
                                                              (
                                                                [IsRegistered],
                                                                [CountryID],
                                                                [IDTypeID],
                                                                [DirectorStatusID],
                                                                [IDNumber],
                                                                [SAIDNumber],
                                                                [ForeignIDNUmber],
                                                                [ForeignPassportNumber],
                                                                [WorkPermitNumber],
                                                                [Name],
                                                                [Surname],
                                                                [AppointmentDate],
                                                                [IsActive],
                                                                [CeatedUserID],
                                                                [CreatedDate],
                                                                [EditUserID],
                                                                [EditDate],
                                                                [DirectorTypeID],
                                                                [LastValidationDate],
                                                                [CellphoneNumber],
                                                                [Email],
                                                                [EthnicGroupID],
                                                                [GenderID],
                                                                [IsOwner],
                                                                [IsSIImport],
                                                                [OwnershipPercentage],
                                                                [SuburbID]
                                                            )
                                                            OUTPUT  
                                                                    INSERTED.[MasterOwnershipID],
                                                                    INSERTED.[IsRegistered],
                                                                    INSERTED.[CountryID],
                                                                    INSERTED.[IDTypeID],
                                                                    INSERTED.[DirectorStatusID],
                                                                    INSERTED.[IDNumber],
                                                                    INSERTED.[SAIDNumber],
                                                                    INSERTED.[ForeignIDNUmber],
                                                                    INSERTED.[ForeignPassportNumber],
                                                                    INSERTED.[WorkPermitNumber],
                                                                    INSERTED.[Name],
                                                                    INSERTED.[Surname],
                                                                    INSERTED.[AppointmentDate],
                                                                    INSERTED.[IsActive],
                                                                    INSERTED.[CeatedUserID],
                                                                    INSERTED.[CreatedDate],
                                                                    INSERTED.[EditUserID],
                                                                    INSERTED.[EditDate],
                                                                    INSERTED.[DirectorTypeID],
                                                                    INSERTED.[LastValidationDate],
                                                                    INSERTED.[CellphoneNumber],
                                                                    INSERTED.[Email],
                                                                    INSERTED.[EthnicGroupID],
                                                                    INSERTED.[GenderID],
                                                                    INSERTED.[IsOwner],
                                                                    INSERTED.[IsSIImport],
                                                                    INSERTED.[OwnershipPercentage],
                                                                    INSERTED.[SuburbID]
                                                             INTO @MyTempTableMasterOwnership(
                                                                [MasterOwnershipID],
                                                                [IsRegistered],
                                                                [CountryID],
                                                                [IDTypeID],
                                                                [DirectorStatusID],
                                                                [IDNumber],
                                                                [SAIDNumber],
                                                                [ForeignIDNUmber],
                                                                [ForeignPassportNumber],
                                                                [WorkPermitNumber],
                                                                [Name],
                                                                [Surname],
                                                                [AppointmentDate],
                                                                [IsActive],
                                                                [CeatedUserID],
                                                                [CreatedDate],
                                                                [EditUserID],
                                                                [EditDate],
                                                                [DirectorTypeID],
                                                                [LastValidationDate],
                                                                [CellphoneNumber],
                                                                [Email],
                                                                [EthnicGroupID],
                                                                [GenderID],
                                                                [IsOwner],
                                                                [IsSIImport],
                                                                [OwnershipPercentage],
                                                                [SuburbID]
                                                                )

                                                            select 
                                                                [IsRegistered],
                                                                [CountryID],
                                                                [IDTypeID],
                                                                [DirectorStatusID],
                                                                [IDNumber],
                                                                [SAIDNumber],
                                                                [ForeignIDNUmber],
                                                                [ForeignPassportNumber],
                                                                [WorkPermitNumber],
                                                                [Name],
                                                                [Surname],
                                                                [AppointmentDate],
                                                                [IsActive],
                                                                @NewUserID, --[CeatedUserID],
                                                                [CreatedDate],
                                                                @NewUserID, --[EditUserID],
                                                                [EditDate],
                                                                [DirectorTypeID],
                                                                [LastValidationDate],
                                                                [CellphoneNumber],
                                                                [Email],
                                                                [EthnicGroupID],
                                                                [GenderID],
                                                                [IsOwner],
                                                                [IsSIImport],
                                                                [OwnershipPercentage],
                                                                [SuburbID]
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterOwnership]
                                                            WHERE MasterOwnershipID in ( 
                                                                                            SELECT  EXT_c.[MasterOwnershipID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterOwnership] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierOwnership] EXT_l WITH (NOLOCK) on EXT_l.[MasterOwnershipID] = EXT_c.[MasterOwnershipID] AND MasterSupplierID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            
                                                                            --SET MasterOwnershipID_Old 
                                                                            UPDATE @MyTempTableMasterOwnership set MasterOwnershipID_Old = EXT_Table_B.MasterOwnershipID
                                                                            FROM @MyTempTableMasterOwnership AS Table_A
                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterOwnership AS EXT_Table_B 
                                                                            ON  
                                                                              --  EXT_Table_B.[IsRegistered] = Table_A.[IsRegistered] AND 
                                                                                EXT_Table_B.[CountryID] = Table_A.[CountryID] AND 
                                                                                EXT_Table_B.[IDTypeID] = Table_A.[IDTypeID] AND 
                                                                               -- EXT_Table_B.[DirectorStatusID] = Table_A.[DirectorStatusID] AND 
                                                                                EXT_Table_B.[IDNumber] = Table_A.[IDNumber] AND 
                                                                                EXT_Table_B.[SAIDNumber] = Table_A.[SAIDNumber] AND 
                                                                                EXT_Table_B.[ForeignIDNUmber] = Table_A.[ForeignIDNUmber] AND 
                                                                                EXT_Table_B.[ForeignPassportNumber] = Table_A.[ForeignPassportNumber] AND 
                                                                                EXT_Table_B.[WorkPermitNumber] = Table_A.[WorkPermitNumber] AND 
                                                                                EXT_Table_B.[Name] = Table_A.[Name] AND 
                                                                                EXT_Table_B.[Surname] = Table_A.[Surname] AND 
                                                                                EXT_Table_B.[AppointmentDate] = Table_A.[AppointmentDate] AND 
                                                                                EXT_Table_B.[IsActive] = Table_A.[IsActive] AND 
                                                                              --  EXT_Table_B.[CeatedUserID] = Table_A.[CeatedUserID] AND 
                                                                                EXT_Table_B.[CreatedDate] = Table_A.[CreatedDate] AND 
                                                                              --  EXT_Table_B.[EditUserID] = Table_A.[EditUserID] AND 
                                                                                EXT_Table_B.[EditDate] = Table_A.[EditDate] AND 
                                                                               -- EXT_Table_B.[DirectorTypeID] = Table_A.[DirectorTypeID] AND 
                                                                                EXT_Table_B.[LastValidationDate] = Table_A.[LastValidationDate] AND 
                                                                                EXT_Table_B.[CellphoneNumber] = Table_A.[CellphoneNumber] AND 
                                                                                EXT_Table_B.[Email] = Table_A.[Email] AND 
                                                                                EXT_Table_B.[EthnicGroupID] = Table_A.[EthnicGroupID] AND 
                                                                                EXT_Table_B.[GenderID] = Table_A.[GenderID] AND 
                                                                                EXT_Table_B.[IsOwner] = Table_A.[IsOwner] AND 
                                                                                EXT_Table_B.[IsSIImport] = Table_A.[IsSIImport] AND 
                                                                                EXT_Table_B.[OwnershipPercentage] = Table_A.[OwnershipPercentage] AND 
                                                                                EXT_Table_B.[SuburbID]   = Table_A.[SuburbID]  


                                                                           DECLARE @MasterOwnershipID int = SCOPE_IDENTITY()
                                                                            IF @MasterOwnershipID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier MasterOwnership'
                                                                                            INSERT INTO [LinkMasterSupplierOwnership](MasterSupplierID                ,MasterOwnershipID) 
                                                                                            SELECT @MasterSupplierIdentificationID, MasterOwnershipID 
                                                                                            FROM   @MyTempTableMasterOwnership  
                                                                                            print 'created all links for supplier MasterOwnership'

   
                                                                                            INSERT INTO [MasterOwnershipDirectorType](  [DirectorTypeID]  ,[MasterOwnershipID]  ) 
                                                                                            SELECT EXT_o.DirectorTypeID , INT_o.MasterOwnershipID 
                                                                                            FROM   @MyTempTableMasterOwnership  INT_o
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterOwnershipDirectorType] EXT_o WITH (NOLOCK) ON EXT_o.[MasterOwnershipID] = INT_o.[MasterOwnershipID_Old]
                                                                                            print 'created all links for supplier MasterOwnership MasterOwnershipDirectorType'


                                                                                            END
                                                                           ELSE 
                                                                                            print 'MasterOwnership was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier MasterOwnership already exists'


end try 
     begin catch
          print 'Failed to create subet '
          print ERROR_MESSAGE() 
     end catch  

            --****************************************************************************************
            --****************** 66   - [MasterOwnershipNonNatural]
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterOwnershipNonNatural] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierOwnershipNonNatural] l WITH (NOLOCK) on l.MasterOwnershipNonNaturalID = c.MasterOwnershipNonNaturalID AND MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableVar66 TABLE (
                                            NewlyInsertedID int 
                                            );

                                            INSERT INTO [dbo].[MasterOwnershipNonNatural]
                                                                                                            (
                                                                                                                            [LegalName]
                                                                                                               --,[TradingName]
                                                                                                               ,[SupplierNumber]
                                                                                                               ,[SharesInterestPercentage]
                                                                                                               ,[IsActive]
                                                                                                               ,[CreatedUserID]
                                                                                                               ,[CreatedDate]
                                                                                                               ,[EditUserID]
                                                                                                               ,[EditDate]
                                                                                                               ,[SupplierClassificationID]
                                                                                                               ,[SupplierSubClassificationID]
                                                                                                               ,[IDTypeID]
                                                                                                               ,[BusinessStatusID]
                                                                                                               ,[GovernmentTypeID]
                                                                                                              ,[ForeignCompanyRegistrationNumber]
                                                                                                               ,[InternationalSecuritiesIdentificationNumber]
                                                                                                               ,[SATrustRegistrationNumber]
                                                                                                               ,[SAIDNumber]
                                                                                                               ,[SACompanyNumber]
                                                                                                               ,[ForeignTrustRegistrationNumber]
                                                                                                               ,[AccountingOfficerInternalIdentificationNumber]
                                                                                                               ,[NonProfitOrganisationNumber]
                                                                                                               ,[OoSIDNumber]
                                                                                                            )
                                                            OUTPUT INSERTED.MasterOwnershipNonNaturalID INTO @MyTempTableVar66(NewlyInsertedID)

                                                            select 
                                                                                                                            
                                                                                                                            [LegalName]
                                                                                                               --,[TradingName]
                                                                                                               ,[SupplierNumber]
                                                                                                               ,[SharesInterestPercentage]
                                                                                                               ,[IsActive]
                                                                                                               ,@NewUserID --,[CreatedUserID]
                                                                                                               ,[CreatedDate]
                                                                                                               ,@NewUserID --,[EditUserID]
                                                                                                               ,[EditDate]
                                                                                                               ,[SupplierClassificationID]
                                                                                                               ,[SupplierSubClassificationID]
                                                                                                               ,[IDTypeID]
                                                                                                               ,[BusinessStatusID]
                                                                                                               ,[GovernmentTypeID]
                                                                                                               ,[ForeignCompanyRegistrationNumber]
                                                                                                               ,[InternationalSecuritiesIdentificationNumber]
                                                                                                               ,[SATrustRegistrationNumber]
                                                                                                               ,[SAIDNumber]
                                                                                                               ,[SACompanyNumber]
                                                                                                               ,[ForeignTrustRegistrationNumber]
                                                                                                               ,[AccountingOfficerInternalIdentificationNumber]
                                                                                                               ,[NonProfitOrganisationNumber]
                                                                                                               ,[OoSIDNumber]
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterOwnershipNonNatural]
                                                            WHERE MasterOwnershipNonNaturalID in ( 
                                                                                            SELECT  EXT_c.[MasterOwnershipNonNaturalID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterOwnershipNonNatural] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierOwnershipNonNatural] EXT_l WITH (NOLOCK) on EXT_l.[MasterOwnershipNonNaturalID] = EXT_c.[MasterOwnershipNonNaturalID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            DECLARE @MasterOwnershipNonNaturalID int = SCOPE_IDENTITY()
                                                                            IF @MasterOwnershipNonNaturalID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier MasterOwnershipNonNatural'
                                                                                            INSERT INTO [LinkMasterSupplierOwnershipNonNatural](MasterSupplierIdentificationID          ,MasterOwnershipNonNaturalID) 
                                                                                            SELECT @MasterSupplierIdentificationID, NewlyInsertedID 
                                                                                            FROM   @MyTempTableVar66  
                                                                                            print 'created all links for supplier MasterOwnershipNonNatural'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'MasterOwnershipNonNatural was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier MasterOwnershipNonNatural already exists'






end try 
     begin catch
          print 'Failed to create subet Ownership'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 7  -Commodities
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterCommodity] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierCommodity] l WITH (NOLOCK) on l.MasterCommodityID = c.MasterCommodityID AND MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                                                            )
                BEGIN

                            DECLARE @MyTempTableMasterCommodity TABLE (
                                                                            MasterCommodityID int , 
                                                                            Name varchar(100),
                                                                            Description varchar(max),
                                                                            CreatedUserID int,
                                                                            CreatedDate datetime,
                                                                            EditUserID int,
                                                                            EditDate datetime,
                                                                            IsActive bit,  
                                                                            NationWide bit,
                                                                            ProvinceWide bit   ,
                                                                            MasterCommodityID_Old int null                              
                                            );

                                            INSERT INTO [dbo].[MasterCommodity]
                                                                                                            (
                                                                                                                            [Name],
                                                                                                                            [Description],
                                                                                                                            [CreatedUserID],
                                                                                                                            [CreatedDate],
                                                                                                                            [EditUserID],
                                                                                                                            [EditDate],
                                                                                                                            [IsActive],
                                                                                                                            [NationWide],
                                                                                                                            [ProvinceWide] 
                                                                                                            )
                                                            OUTPUT INSERTED.* INTO @MyTempTableMasterCommodity(MasterCommodityID,Name,Description,CreatedUserID,CreatedDate,EditUserID,EditDate,IsActive,NationWide,ProvinceWide )

                                                            select 
                                                                                                                            
                                                                            [Name],
                                                                            [Description],
                                                                            [CreatedUserID],
                                                                            [CreatedDate],
                                                                            [EditUserID],
                                                                            [EditDate],
                                                                            [IsActive],
                                                                            [NationWide],
                                                                            [ProvinceWide]  
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodity] EXT_com
                                                            WHERE MasterCommodityID in ( 
                                                                                            SELECT  EXT_c.[MasterCommodityID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodity] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierCommodity] EXT_l WITH (NOLOCK) on EXT_l.[MasterCommodityID] = EXT_c.[MasterCommodityID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            UPDATE @MyTempTableMasterCommodity set MasterCommodityID_Old = EXT_Table_B.MasterCommodityID
                                                                            FROM @MyTempTableMasterCommodity AS Table_A
                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterCommodity AS EXT_Table_B 
                                                                            ON 
                                                                            EXT_Table_B.[Name] = Table_A.[Name]  AND 
                                                                            EXT_Table_B.[Description] = Table_A.[Description] AND 
                                                                          --  EXT_Table_B.[CreatedUserID] = Table_A.[CreatedUserID] AND 
                                                                            EXT_Table_B.[CreatedDate] = Table_A.[CreatedDate] AND 
                                                                           -- EXT_Table_B.[EditUserID] = Table_A.[EditUserID] AND 
                                                                            EXT_Table_B.[EditDate] = Table_A.[EditDate] AND 
                                                                            EXT_Table_B.[IsActive] = Table_A.[IsActive] AND 
                                                                            EXT_Table_B.[NationWide] = Table_A.[NationWide] AND 
                                                                            EXT_Table_B.[ProvinceWide] = Table_A.[ProvinceWide]


                                                                            IF NOT EXISTS (SELECT 1 FROM @MyTempTableMasterCommodity where MasterCommodityID_Old is null )
                                                                            BEGIN
                                                                                            print 'Linked successfully the new MasterCommodityID to the old MasterCommodityID '

                                                                                            DECLARE @MasterCommodityID int = SCOPE_IDENTITY()
                                                                                            IF @MasterCommodityID  IS NOT NULL
                                                                                                            print 'created supplier MasterCommodity'

                                                                                            IF @MasterCommodityID  IS NOT NULL
                                                                                                            BEGIN 

                                                                                                                            INSERT INTO [LinkMasterSupplierCommodity](MasterSupplierIdentificationID ,MasterCommodityID) 
                                                                                                                            SELECT @MasterSupplierIdentificationID, MasterCommodityID 
                                                                                                                            FROM   @MyTempTableMasterCommodity  
                                                                                                                            print 'created all links for supplier MasterCommodity'

                                                                                                                            INSERT INTO [MasterCommodityLocation]( MasterCommodityID,[DistrictID],[WardID] ) 
                                                                                                                            Select t_7.MasterCommodityID,[DistrictID],[WardID] 
                                                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodityLocation] Ext_loc 
                                                                                                                            INNER JOIN  @MyTempTableMasterCommodity t_7  on t_7.MasterCommodityID_Old = Ext_loc.MasterCommodityID
                                                                                                                            print 'created all links for supplier MasterCommodity MasterCommodityLocation' 

                                                                                                                            INSERT INTO [MasterCommodityProvince]( MasterCommodityID,ProvinceID ) 
                                                                                                                            Select t_7.MasterCommodityID,Ext_prov.ProvinceID 
                                                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodityProvince] Ext_prov 
                                                                                                                            INNER JOIN  @MyTempTableMasterCommodity t_7  on t_7.MasterCommodityID_Old = Ext_prov.MasterCommodityID
                                                                                                                            print 'created all links for supplier MasterCommodity MasterCommodityProvince' 



                                                                                                            DECLARE @MyTempTableMasterCommodityGroup TABLE (
                                                                                                                            MasterCommodityGroupID int
                                                                                                                            ,MasterCommodityID int 
                                                                                                                            ,SegmentID int
                                                                                                                            ,MasterCommodityGroupID_Old int null
                                                                                                                            );


                                                                                                                            INSERT INTO [MasterCommodityGroup]( MasterCommodityID,SegmentID ) 
                                                                                                                            OUTPUT INSERTED.* INTO @MyTempTableMasterCommodityGroup(MasterCommodityGroupID,MasterCommodityID,SegmentID)
                                                                                                                            Select t_7.MasterCommodityID,Ext_mcg.SegmentID 
                                                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodityGroup] Ext_mcg 
                                                                                                                            INNER JOIN  @MyTempTableMasterCommodity t_7  on t_7.MasterCommodityID_Old = Ext_mcg.MasterCommodityID
                                                                                                                            print 'created all links for supplier MasterCommodity MasterCommodityGroup'            



                                                                                                                            --==============================================================================
                                                                                                                            --================  LINK MasterCommodityGroupID_Old with the new ID        =====
                                                                                                                            --==============================================================================
                                                                                                                            UPDATE @MyTempTableMasterCommodityGroup set MasterCommodityGroupID_Old = EXT_mcg.MasterCommodityGroupID
                                                                                                                            FROM @MyTempTableMasterCommodityGroup Temp_mcg 
                                                                                                                            INNER JOIN @MyTempTableMasterCommodity Temp_mc ON Temp_mc.MasterCommodityID = Temp_mcg.MasterCommodityID  
                                                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].MasterCommodityGroup EXT_mcg ON  EXT_mcg.MasterCommodityID = Temp_mc.MasterCommodityID_Old 
                                                                                                                                                                                                                                                                                            AND EXT_mcg.SegmentID = Temp_mcg.SegmentID

                                                                                                                            /*
                                                                                                                            FROM @MyTempTableMasterCommodityGroup AS Table_AA
                                                                                                                            INNER JOIN MasterCommodityGroup EXT_Table_BB

                                                                                                                            INNER JOIN MasterCommodityGroup AS EXT_Table_BB 
                                                                                                                                            ON 
                                                                                                                                            EXT_Table_BB.[SegmentID] = Table_AA.[SegmentID]  AND 
                                                                                                                                            EXT_Table_BB.MasterCommodityID =  Table_AA.MasterCommodityID_Old


                                                                                                                            SELECT EXT_Table_BB.* 
                                                                                                                            FROM MasterCommodityGroup AS EXT_Table_BB 
                                                                                                                            INNER JOIN @MyTempTableMasterCommodity t_7 on t_7.MasterCommodityID_Old = EXT_Table_BB.MasterCommodityID
                                                                                                                            INNER JOIN 
                                                                                                                            */
                                                                                                                            --==============================================================================
                                                                                                                            --==============================   END  ========================================
                                                                                                                            --==============================================================================                                                                                                


                                                                                                                            INSERT INTO [MasterCommodityGroupItem]( MasterCommodityGroupID,CommodityID ) 
                                                                                                                            Select Temp_mcg.MasterCommodityGroupID,EXT_com_grp_i.CommodityID 
                                                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterCommodityGroupItem] EXT_com_grp_i 
                                                                                                                            INNER JOIN  @MyTempTableMasterCommodityGroup Temp_mcg  on Temp_mcg.MasterCommodityGroupID_Old = EXT_com_grp_i.MasterCommodityGroupID
                                                                                                                            print 'created all links for supplier MasterCommodity [MasterCommodityGroupItem]' 

                                                                                                            END
                                                                                           ELSE 
                                                                                                            print 'MasterCommodity was not found for this supplier'
                                                                           END
                                                                           ELSE print 'Could not link the new MasterCommodityID to the old MasterCommodityID'
                            END
                            ELSE  print 'supplier and link supplier MasterCommodity already exists'


end try 
     begin catch
          print 'Failed to create subet Commodity'
          print ERROR_MESSAGE() 
     end catch  
            --****************************************************************************************
            --****************** 10   -Accreditation
            --****************************************************************************************
begin try               
            IF NOT EXISTS (SELECT 1   
                                                                            FROM [dbo].[MasterAccreditation] c WITH (NOLOCK) 
                                                                            INNER JOIN [LinkMasterSupplierAccreditation] l WITH (NOLOCK) on l.MasterAccreditationID = c.MasterAccreditationID AND MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                                                           )
                BEGIN

                            DECLARE @MyTempTableVar10 TABLE (
                                            NewlyInsertedID int 
                                            );

                                           INSERT INTO [dbo].[MasterAccreditation]
                                                                                                            (
                                                                                                                            [AccreditationBodyID]
                                                                                                                            ,[AccreditationNumber]
                                                                                                                            ,[RegistrationDate]
                                                                                                                            ,[ExpiryDate]
                                                                                                                            ,[Description]
                                                                                                                            ,[IsVerified]
                                                                                                                            ,[LastVerificationDate]
                                                                                                                            ,[StatusID]
                                                                                                                            ,[IsActive]
                                                                                                                            ,[EditDate]
                                                                                                                            ,[EditUser]
                                                                                                                            ,[CreatedDate]
                                                                                                                            ,[CreatedUserID]
                                                                                                            )
                                                            OUTPUT INSERTED.MasterAccreditationID INTO @MyTempTableVar10(NewlyInsertedID)

                                                            select 
                                                                            [AccreditationBodyID]
                                                                            ,[AccreditationNumber]
                                                                            ,[RegistrationDate]
                                                                            ,[ExpiryDate]
                                                                            ,[Description]
                                                                            ,[IsVerified]
                                                                            ,[LastVerificationDate]
                                                                            ,[StatusID]
                                                                            ,[IsActive]
                                                                            ,[EditDate]
                                                                            ,[EditUser]
                                                                            ,[CreatedDate]
                                                                            ,[CreatedUserID]
                                                            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterAccreditation]
                                                            WHERE MasterAccreditationID in ( 
                                                                                            SELECT  EXT_c.[MasterAccreditationID] 
                                                                                            FROM [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[MasterAccreditation] EXT_c WITH (NOLOCK) 
                                                                                            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].[dbo].[LinkMasterSupplierAccreditation] EXT_l WITH (NOLOCK) on EXT_l.[MasterAccreditationID] = EXT_c.[MasterAccreditationID] AND MasterSupplierIdentificationID= @MasterSupplierIdentificationID_Old  
                                                                            )
                                                                            

                                                                            DECLARE @MasterAccreditationID int = SCOPE_IDENTITY()
                                                                            IF @MasterAccreditationID  IS NOT NULL
                                                                                            BEGIN
                                                                                            print 'created supplier MasterAccreditation'
                                                                                            INSERT INTO [LinkMasterSupplierAccreditation](MasterSupplierIdentificationID            ,MasterAccreditationID) 
                                                                                            SELECT @MasterSupplierIdentificationID, NewlyInsertedID 
                                                                                            FROM   @MyTempTableVar10  
                                                                                            print 'created all links for supplier MasterAccreditation'

                                                                                            END
                                                                           ELSE 
                                                                                            print 'MasterAccreditation was not found for this supplier'
                            END
                            ELSE  print 'supplier and link supplier MasterAccreditation already exists'

             


end try 
     begin catch
          print 'Failed to create subet Accreditation'
          print ERROR_MESSAGE() 
     end catch 




            
        END
        ELSE print  concat(@NewUserEmailAddress , ' Does not exist')
END
GO
