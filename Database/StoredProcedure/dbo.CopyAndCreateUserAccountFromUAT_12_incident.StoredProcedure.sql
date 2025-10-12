USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CopyAndCreateUserAccountFromUAT_12_incident]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- =============================================
CREATE   PROCEDURE [dbo].[CopyAndCreateUserAccountFromUAT_12_incident]
 
@NewUserEmailAddress VARCHAR(200) = 'Adolf.Mapadimeng@treasury.gov.za' 
AS
BEGIN
 
    DECLARE @NewUserID int = null
    DECLARE @OldUserID int = null
      
    select @NewUserID = u.UserID 
    from ContactDetails c 
    INNER JOIN [User] u on u.UserID = c.UserID
    where c.Email = @NewUserEmailAddress 
     



    IF @NewUserID IS null   
        BEGIN

            print  concat(@NewUserEmailAddress , ' will be created')
            print 'Supplier Not Found.Will be created'

            select @OldUserID = u.UserID 
            from [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.ContactDetails c 
            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[User] u on u.UserID = c.UserID
            where c.Email = @NewUserEmailAddress         

    --User        
            INSERT INTO [dbo].[User] ( 
              [UserIdentity],[Password],[LockoutEnabled],[LoginRetry],[LoginTime],[IsActive],[SuspendTime],[SuspendCount],[CreateDate],[EditDate],[IsAccountVerified],[TermsConditionsId],[FirstTimeIdentity],[FraudMsgAcceptedDate],[IsFraudMsgAccepted],[IsProcessRegAccepted],[IsPhishingMsgAccepted],[PhishingMsgAcceptedDate],[SecurityTipsDate],[isSecurityTipsAccepted],[TermsConditionsAcceptedDate],[IsTermsAndConditionsAccepted]
            ) 
            select 
                    EXT_u.[UserIdentity],EXT_u.[Password],EXT_u.[LockoutEnabled],EXT_u.[LoginRetry],EXT_u.[LoginTime],EXT_u.[IsActive],EXT_u.[SuspendTime],EXT_u.[SuspendCount],EXT_u.[CreateDate],EXT_u.[EditDate],EXT_u.[IsAccountVerified],EXT_u.[TermsConditionsId],EXT_u.[FirstTimeIdentity],EXT_u.[FraudMsgAcceptedDate],EXT_u.[IsFraudMsgAccepted],EXT_u.[IsProcessRegAccepted],EXT_u.[IsPhishingMsgAccepted],EXT_u.[PhishingMsgAcceptedDate],EXT_u.[SecurityTipsDate],EXT_u.[isSecurityTipsAccepted],EXT_u.[TermsConditionsAcceptedDate],EXT_u.[IsTermsAndConditionsAccepted]
            from  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.Contactdetails EXT_c  
            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[User] EXT_u on EXT_u.UserID = EXT_c.UserID
            WHERE EXT_c.Email = @NewUserEmailAddress 

            SET @NewUserID  = SCOPE_IDENTITY();    

    --Contactdetails
            INSERT INTO Contactdetails(
                  [UserID],[RequestContactID],[Email],[Name],[Surname],[TelephoneNumber],[CellphoneNumber],[FaxNumber],[TollFreeNumber],[WebsiteAddress],[CreatedUserID],[CreateDate],[EditUserID],[EditDate],[IDTypeID],[SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[WorkPermit],[IsInternationalCellNo],[WorkflowGroupIds]
                )
            select 
                    @NewUserID,0,EXT_c.[Email],EXT_c.[Name],EXT_c.[Surname],EXT_c.[TelephoneNumber],EXT_c.[CellphoneNumber],EXT_c.[FaxNumber],EXT_c.[TollFreeNumber],EXT_c.[WebsiteAddress],@NewUserID,EXT_c.[CreateDate],@NewUserID,EXT_c.[EditDate],EXT_c.[IDTypeID],EXT_c.[SAIDNumber],EXT_c.[ForeignIDNumber],EXT_c.[ForeignPassportNumber],EXT_c.[WorkPermit],EXT_c.[IsInternationalCellNo],EXT_c.[WorkflowGroupIds]                

            from  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.Contactdetails EXT_c  
            INNER JOIN [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[User] EXT_u on EXT_u.UserID = EXT_c.UserID
            WHERE EXT_c.Email = @NewUserEmailAddress 


    --LinkUserRole
            INSERT INTO LinkUserRole( 
                  [UserID],[RoleID] 
                )
            select  
                    @NewUserID,EXT_lur.RoleID
            from  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[LinkUserRole] EXT_lur   
            WHERE EXT_lur.UserID = @OldUserID

    --PasswordHistory
            INSERT INTO PasswordHistory(  
                   [UserID],[Password],[CreateDate],[PasswordAlertDays]
                )
            select 
                    @NewUserID,EXT_ph.[Password],EXT_ph.[CreateDate],EXT_ph.[PasswordAlertDays] 
            from  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[PasswordHistory] EXT_ph  
            WHERE EXT_ph.UserID = @OldUserID            

    --LinkUserQuestionPool   **************>>>>>> not replicated
            INSERT INTO LinkUserQuestionPool(   
                      [UserID],[UserQuestionPoolID],[UserValue]
                )
            select 
                    @NewUserID,EXT_luqp.[UserQuestionPoolID],EXT_luqp.[UserValue]
            from  [UATCSDSQLV1\SQL2012].[CentralSupplierTranSubscription_For_recovery].dbo.[LinkUserQuestionPool] EXT_luqp 
            WHERE EXT_luqp.UserID = @OldUserID  

        END
    ELSE 
        print  concat(@NewUserEmailAddress , ' Already exists. Skipped.')
END
GO
