USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-12
-- Description:	Get supplier details based on supplier identity
-- Usage:		EXEC [dbo].[GetSupplierDetails] 1, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierDetails]
	@RequestSupplierIdentificationID INT,
	@MasterSupplierIdentificationID Int
AS
BEGIN
	SET NOCOUNT ON;

	IF (@RequestSupplierIdentificationID) > 0
		BEGIN
		SELECT DISTINCT
			 E.[RequestID]
			,B.[RequestSupplierIdentificationID] [SupplierIdentificationID]
			,B.[SupplierRequestNumber]
			,B.[SupplierNumber]
			,B.[SupplierInactiveReason]
			,B.[IsAssociated]
			,B.[IsActive]
			,B.[SupplierInactiveDate]
			,C.[RequestSupplierDetailID] [SupplierDetailID]
			,C.[SupplierClassificationID]
			,C.[SupplierSubClassificationID]
			,C.[GovernmentTypeID]
			,C.[IDTypeID]
			,C.[CountryOfOriginID]
			,C.[BusinessStatusID]
			,C.[LegalName]
			,C.[TradingName]
			,C.[SAIDNumber]
			,C.[ForeignIDNumber]
			,C.[ForeignPassportNumber]
			,C.[WorkPermitNumber]
			,C.[SACompanyNumber]
			,C.[ForeignCompanyRegistrationNumber]
			,C.[InternationalSecuritiesIdentificationNumber]
			,C.[SATrustRegistrationNumber]
			,C.[ForeignTrustRegistrationNumber]
			,C.[AccountingOfficerInternalIdentificationNumber]
			,C.[RegistrationDate]
			,C.IndustryClassificationID
			,C.[TotalAnnualTurnoverID]
			,C.[FinancialYearStartDate]
			,B.[CreateUserID] [CreatedUserID]
			,I.[Email] [CreatedUser]
			,B.[CreatedDate]
			,B.[EditUserID]
			,H.[Email] [EditUser]
			,B.[EditDate]
			,C.[MasterSupplierDetailID]
			,G.[RequestStateID]
			,G.[Name] [RequestState]
			,B.[MasterSupplierIdentificationID]
			,'' [SupplierRegistrationSecurityNumber]
			,(SELECT K.[UserIdentity] 
			  FROM [dbo].[User] K WITH(NOLOCK)
			  INNER JOIN [dbo].[LinkRequestSupplierUser] N WITH(NOLOCK) ON N.[UserID] = K.[UserID] AND N.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
			  INNER JOIN [dbo].[UserRole] M WITH(NOLOCK) ON M.[RoleID] = N.[RoleID] AND M.[EventCode] = 'ROLE_SUPPLIERASS_MAIN'
			  ) [UserIdentity]
		FROM [dbo].[LinkRequestSupplierUser] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestSupplierIdentification] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[RequestSupplierDetail] C WITH(NOLOCK) ON C.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID] AND C.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		INNER JOIN [dbo].[LinkRequestSupplier] D WITH(NOLOCK) ON D.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[Request] E WITH(NOLOCK) ON E.[RequestID] = D.[RequestID] AND E.[RequestStateID] <> 5 --Not Closed
		INNER JOIN [dbo].[RequestDetail] F WITH(NOLOCK) ON F.[RequestID] = E.[RequestID]
		INNER JOIN dbo.[MDRequestState] G WITH(NOLOCK) ON G.[RequestStateID] = E.[RequestStateID] AND G.[RequestStateID] <> 5 --Not Closed State
		INNER JOIN [dbo].[ContactDetails] H WITH(NOLOCK) ON H.[UserID] = C.[EditUserID]
		INNER JOIN [dbo].[ContactDetails] I WITH(NOLOCK) ON I.[UserID] = C.[CreatedUserID]
		INNER JOIN [dbo].[User] J WITH(NOLOCK) ON J.[UserID] = A.[UserID]
	END

    IF (@RequestSupplierIdentificationID = 0 AND @MasterSupplierIdentificationID <> 0)
	BEGIN
		SELECT DISTINCT
			 0 [RequestID]
			,B.[MasterSupplierIdentificationID] [SupplierIdentificationID]
			,'' [SupplierRequestNumber]
			,B.[SupplierNumber]
			,B.[SupplierInactiveReason]
			,B.[IsAssociated]
			,B.[IsActive]
			,B.[SupplierInactiveDate]
			,C.[MasterSupplierDetailID] [SupplierDetailID]
			,C.[SupplierClassificationID]
			,C.[SupplierSubClassificationID]
			,C.[GovernmentTypeID]
			,C.[IDTypeID]
			,C.[CountryOfOriginID]
			,C.[BusinessStatusID]
			,C.[LegalName]
			,C.[TradingName]
			,C.[SAIDNumber]
			,C.[ForeignIDNumber]
			,C.[ForeignPassportNumber]
			,C.[WorkPermitNumber]
			,C.[SACompanyNumber]
			,C.[ForeignCompanyRegistrationNumber]
			,C.[InternationalSecuritiesIdentificationNumber]
			,C.[SATrustRegistrationNumber]
			,C.[ForeignTrustRegistrationNumber]
			,C.[AccountingOfficerInternalIdentificationNumber]
			,C.[RegistrationDate]
			,C.IndustryClassificationID
			,C.[TotalAnnualTurnoverID]
			,C.[FinancialYearStartDate]
			,B.[CreateUserID] [CreatedUserID]
			,F.[Email] [CreatedUser]
			,B.[CreatedDate] 
			,B.[EditUserID]
			,E.[Email] [EditUser]
			,B.[EditDate]
			,C.[MasterSupplierDetailID]
			,0 [RequestStateID]
			,'' [RequestState]
			,B.[MasterSupplierIdentificationID]
			,B.[SupplierRegistrationSecurityNumber]
			,(SELECT K.[UserIdentity] 
			  FROM [dbo].[User] K WITH(NOLOCK)
			  INNER JOIN [dbo].[LinkMasterSupplierUser] N WITH(NOLOCK) ON N.[UserID] = K.[UserID] AND N.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
			  INNER JOIN [dbo].[UserRole] M WITH(NOLOCK) ON M.[RoleID] = N.[RoleID] AND M.[EventCode] = 'ROLE_SUPPLIERASS_MAIN'
			  ) [UserIdentity]
		FROM [dbo].[LinkMasterSupplierUser] A WITH(NOLOCK)
		INNER JOIN [dbo].[MasterSupplierIdentification] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] AND B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
		INNER JOIN [dbo].[MasterSupplierDetail] C WITH(NOLOCK) ON C.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
		INNER JOIN [dbo].[ContactDetails] E WITH(NOLOCK) ON E.[UserID] = C.[EditUserID]
		INNER JOIN [dbo].[ContactDetails] F WITH(NOLOCK) ON F.[UserID] = C.[CreatedUserID]
		INNER JOIN [dbo].[User] G WITH(NOLOCK) ON G.[UserID] = A.[UserID];
	END
END


GO
