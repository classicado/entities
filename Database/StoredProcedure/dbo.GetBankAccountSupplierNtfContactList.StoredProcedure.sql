USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBankAccountSupplierNtfContactList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets a list of supplier primary user and banking notification contacts
-- =============================================
CREATE PROCEDURE [dbo].[GetBankAccountSupplierNtfContactList]
(
	@RequestSupplierIdentificationID Int,
	@MasterSupplierIdentificationID Int,
	@RequestBankAccountID Int,
	@MasterBankAccountID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

    CREATE TABLE #BankAccountContacts
	(
		[UserID] Int null,
		[Name] Varchar(500) COLLATE database_default null,
		[Surname] Varchar(500) COLLATE database_default null,
		[EmailAddress] Varchar(500) COLLATE database_default null,
		[CellphoneNumber] Varchar(50) COLLATE database_default null,
		[IsPrimaryUser] Bit
	)

	--Get users for supplier
	INSERT INTO #BankAccountContacts ([Name], [Surname], [EmailAddress], [CellphoneNumber], [IsPrimaryUser], [UserID])
    SELECT
		 CD.Name
        ,CD.Surname
        ,CD.Email
		,CD.CellphoneNumber,
		Cast(1 AS Bit),
		U.UserID
    FROM
        [dbo].[RequestSupplierIdentification] A
    INNER JOIN [dbo].[LinkRequestSupplier] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
    INNER JOIN [dbo].[Request] C ON C.[RequestID] = B.[RequestID]
                                                    AND C.[RequestStateID] <> 5 --Closed
    INNER JOIN [dbo].[MDRequestState] J ON J.[RequestStateID] = C.[RequestStateID]
    INNER JOIN [dbo].[LinkRequestSupplierUser] LRSU ON LRSU.RequestSupplierIdentificationID = A.RequestSupplierIdentificationID
                                                        AND ISNULL(LRSU.IsActive,1) = 1
    INNER JOIN [dbo].[UserRole] UR ON UR.RoleID = LRSU.RoleID
    INNER JOIN [dbo].[User] U ON U.UserID = LRSU.UserID
    INNER JOIN [dbo].[ContactDetails] CD ON CD.UserID = U.UserID
    WHERE
        A.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
		AND UR.EventCode = 'ROLE_SUPPLIERASS_MAIN'

	INSERT INTO #BankAccountContacts ([Name], [Surname], [EmailAddress], [CellphoneNumber], [IsPrimaryUser], [UserID])
    SELECT
         CD.Name
        ,CD.Surname
        ,CD.Email
		,CD.CellphoneNumber,
		Cast(1 AS Bit),
		U.UserID
    FROM
        [dbo].[MasterSupplierIdentification] A
    INNER JOIN [dbo].[LinkMasterSupplierUser] LMSU
		ON LMSU.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
		AND ISNULL(LMSU.IsActive,1) = 1
    INNER JOIN [dbo].[UserRole] UR ON UR.RoleID = LMSU.RoleID
    INNER JOIN [dbo].[User] U ON U.UserID = LMSU.UserID
    INNER JOIN [dbo].[ContactDetails] CD ON CD.UserID = U.UserID
    WHERE
        A.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		AND UR.EventCode = 'ROLE_SUPPLIERASS_MAIN'
        AND CD.UserID NOT IN (SELECT UserID FROM #BankAccountContacts)

	--Get Bank Account Contacts
	INSERT INTO #BankAccountContacts ([Name], [Surname], [EmailAddress], [CellphoneNumber], [IsPrimaryUser], [UserID])
	SELECT 
		 ISNULL(RC.Name, MC.Name) AS Name,
		 ISNULL(RC.Surname, MC.Surname) AS Surname,
		 ISNULL(RC.EmailAddress, MC.EmailAddress) AS Email,
		 ISNULL(RC.CellphoneNumber, MC.CellphoneNumber) AS CellphoneNumber,
		 Cast(0 AS Bit),
		 0
	FROM [dbo].[RequestSupplierIdentification] A
	INNER JOIN [dbo].[LinkRequestSupplier] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN [dbo].[Request] C ON C.[RequestID] = B.[RequestID]
	INNER JOIN [dbo].[MDRequestState] J ON J.[RequestStateID] = C.[RequestStateID] AND J.[Name] <> 'Closed'
	INNER JOIN [dbo].[RequestDetail] D ON D.[RequestID] = C.[RequestID]
	INNER JOIN [dbo].[LinkRequestBankAccount] E ON E.[RequestDetailID] = D.[RequestDetailID]
	INNER JOIN [dbo].[RequestBankAccount] F ON F.[RequestBankAccountID] = E.[RequestBankAccountID]
	INNER JOIN LinkRequestBankAccountContacts LRBC ON LRBC.RequestBankAccountID = F.RequestBankAccountID
	LEFT JOIN RequestContact RC ON RC.RequestContactID = LRBC.RequestContactID AND LRBC.RequestContactID > 0
	LEFT JOIN MasterContact MC ON MC.MasterContactID = LRBC.MasterContactID AND LRBC.MasterContactID > 0
	WHERE
		A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0
		AND MC.EmailAddress NOT IN (SELECT [EmailAddress] FROM #BankAccountContacts)
		AND F.RequestBankAccountID = @RequestBankAccountID

	INSERT INTO #BankAccountContacts ([Name], [Surname], [EmailAddress], [CellphoneNumber], [IsPrimaryUser], [UserID])
	SELECT 
		 MC.Name AS Name,
		 MC.Surname AS Surname,
		 MC.EmailAddress AS Email,
		 MC.CellphoneNumber AS CellphoneNumber,
		 Cast(0 AS Bit),
		 0
	FROM [dbo].[MasterSupplierIdentification] A  WITH(NOLOCK)
	INNER JOIN [dbo].[LinkMasterBankAccount] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = B.[MasterBankAccountID]
	INNER JOIN [dbo].[MDBankAccountType] K WITH(NOLOCK) ON K.[BankAccountTypeID] = C.[BankAccountTypeID]
	INNER JOIN LinkMasterBankAccountContacts LMBC ON LMBC.MasterBankAccountID = C.MasterBankAccountID
	INNER JOIN MasterContact MC ON MC.MasterContactID = LMBC.MasterContactID
	WHERE
		A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0
		AND MC.EmailAddress NOT IN (SELECT [EmailAddress] FROM #BankAccountContacts)
		AND C.MasterBankAccountID = @MasterBankAccountID

	--Final Select
	Select * From #BankAccountContacts

	DROP TABLE #BankAccountContacts
END

GO
