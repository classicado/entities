USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankAccountDetailsBySupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2016/05/05
-- Description:	Get Master Bank Account Details using supplier number
-- Usage:		EXEC [dbo].[GetMasterBankAccountDetailsBySupplier] 'MAAA0000001'
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016-07-27
-- Description:	Added new columns: Title
--								   Initials
--								   FirstName
--								   LastName
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankAccountDetailsBySupplier]
    @SupplierNumber VARCHAR(11)
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            A.[MasterBankAccountID]
           ,A.[BankAccountTypeID]
           ,B.[Name] [BankAccountTypeName]
           ,B.[Code] [BankAccountTypeCode]
           ,A.[BankName]
           ,A.[BranchNumber]
           ,A.[BranchName]
           ,A.[AccountNumber]
           ,A.[AccountHolder]
           ,A.[IsPreferredAccount]
           ,A.[ActiveStartDate]
           ,A.[ActiveEndDate]
           ,A.[IsActive]
           ,A.[CreatedUserID]
           ,A.[CreatedDate]
           ,A.[EditUserID]
           ,A.[EditDate]
           ,CASE WHEN [A].[IsActive] = 1 THEN 'Is Active'
                 ELSE 'Inactive'
            END [RequestStatus]
           ,C.[MasterSupplierIdentificationID]
           ,(SELECT
                CASE WHEN COUNT(D.[IsActive]) > 1 THEN 'True'
                     ELSE 'False'
                END [CanInactive]
             FROM
                [dbo].[MasterBankAccount] D WITH (NOLOCK)
             INNER JOIN [dbo].[LinkMasterBankAccount] E WITH (NOLOCK) ON E.[MasterBankAccountID] = D.[MasterBankAccountID]
                                                              AND E.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID]
             WHERE
                D.[IsActive] = 1
                AND D.[IsPreferredAccount] = 1
            ) [CanInactive]
           ,(SELECT
                CASE WHEN COUNT(F.[IsPreferredAccount]) > 1 THEN 'True'
                     ELSE 'False'
                END [CanInactive]
             FROM
                [dbo].[MasterBankAccount] F WITH (NOLOCK)
             INNER JOIN [dbo].[LinkMasterBankAccount] G WITH (NOLOCK) ON G.[MasterBankAccountID] = F.[MasterBankAccountID]
                                                              AND G.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID]
             WHERE
                F.[IsPreferredAccount] = 1
            ) [PrefferdInactivate]
           ,ISNULL(A.[BankVerificationStatusID], 0) [BankVerificationStatusID]
           ,ISNULL(A.[BankVerificationResponseID], 0) [BankVerificationResponseID]
           ,ISNULL(A.[BankVerificationDate], CAST('1900/01/01' AS DATETIME)) [BankVerificationDate]
           ,ISNULL(A.[BankID], 0) [BankID]
           ,A.[IsForeignBankAccount]
           ,ISNULL(A.[AddressLine1], '') [AddressLine1]
           ,ISNULL(A.[AddressLine2], '') [AddressLine2]
           ,ISNULL(A.[CountryID], 0) [CountryID]
           ,ISNULL(D.[Name], '') [Country]
           ,ISNULL(A.[PostalCode], '') [PostalCode]
           ,ISNULL(A.[Title], '') [Title]
           ,ISNULL(A.[Initials], '') [Initials]
           ,ISNULL(A.[FirstName], '') [FirstName]
           ,ISNULL(A.[LastName], '') [LastName]
		   ,ISNULL(A.[IsIdentifierLinkedAtBank], 1) [IsIdentifierLinkedAtBank]
		   ,ISNULL(A.IsSharedFundingAccount, 0) AS IsSharedFundingAccount
		   ,A.IsSIImport
		   ,A.BankVerificationStatusID2
		   ,A.IsPersonalAccount
		   ,A.BankAccountStateID
        FROM
            [dbo].[MasterBankAccount] A WITH (NOLOCK)
        INNER JOIN [dbo].[MDBankAccountType] B WITH (NOLOCK) ON B.[BankAccountTypeID] = A.[BankAccountTypeID]
        INNER JOIN [dbo].[LinkMasterBankAccount] C ON C.[MasterBankAccountID] = A.[MasterBankAccountID]
        INNER JOIN MasterSupplierIdentification SI WITH (NOLOCK) ON SI.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID]
																	AND SI.[SupplierNumber] = @SupplierNumber
        LEFT JOIN [dbo].[MDCountry] D WITH (NOLOCK) ON D.[CountryID] = A.[CountryID]
        WHERE
            A.[IsActive] = 1
            AND A.[IsPreferredAccount] = 1;
    END
GO
