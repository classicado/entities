USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequest]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odnedaal
-- Create date: 2015-05-08
-- Description:	Delete the specified Request and sub requests
-- Usage:		EXEC [dbo].[DeleteRequest] 5072
-- =============================================
--============ Change History ============
-- Author:		Wickus Odendaal
-- Change date: 2015-08-31
-- Description:	Added "WITH (NOLOCK)" on select statements
--
-- Author:		Wickus Odendaal
-- Change date: 2016-02-18
-- Description:	Added -- Check SD to make sure nothing is linked to SI --
--
-- Author:		Wickus Odendaal
-- Change date: 2016-05-30
-- Description:	Added -- removal of Goverment employee check table --\
--
-- Author:		Sifikile Sokutu
-- Change date: 2016-07-07
-- Description:	Added a part to remove RequestTaxStatus records that are related to the request that is being deleted --
--
-- Author:		Jemaine Shezi
-- Change date: 2016-07-20
-- Description:	Added a removal of BBBEE deographics
--
-- Author:		Wickus Odendaal
-- Change date: 2016-07-26
-- Description:	Rewrite to execute faster

--
-- Author:		Jemaine Shezi
-- Change date: 2016-07-26
-- Description:	Fixed query for link tax tables
--			  : Fixed query for link ownerships 

-- Author:		Sithembiso Makhanya
-- Change date: 2017-05-18
-- Description:	Added removal of Linked contact type 
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequest]
	@RequestID INT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RequestStateID INT
			,@ErrorMessage NVARCHAR(4000)
			,@ErrorSeverity INT
			,@ErrorState INT

	SELECT 
		@RequestStateID = B.[RequestStateID]
	FROM [dbo].[Request] A WITH(NOLOCK)
	INNER JOIN [dbo].[MDRequestState] B WITH(NOLOCK) ON B.[RequestStateID] = A.[RequestStateID]
	WHERE 
		[RequestID] = @RequestID
	
	IF (@RequestStateID) = 1
	BEGIN
		
		BEGIN TRY
			BEGIN TRANSACTION;
			
			-- Linking Table --
			DECLARE @LinkRequestSupplierIdentification TABLE
				([RequestSupplierDetailID] INT NOT NULL);
			
			INSERT INTO @LinkRequestSupplierIdentification
			SELECT 
				A.[RequestSupplierDetailID]
			FROM [dbo].[LinkRequestSupplierIdentification] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK)) B ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierIdentification] A
			INNER JOIN @LinkRequestSupplierIdentification B ON B.[RequestSupplierDetailID] = A.[RequestSupplierDetailID];

			-- Supplier details --
			DELETE A
			FROM [RequestSupplierDetail] A
			INNER JOIN @LinkRequestSupplierIdentification B ON B.[RequestSupplierDetailID] = A.[RequestSupplierDetailID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Linking Table --
			DECLARE @RequestAddress TABLE
				([RequestAddressID] INT NOT NULL);
			
			INSERT INTO @RequestAddress
			SELECT 
				A.[RequestAddressID]
			FROM [dbo].[LinkRequestAddress] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierAddress] A
			INNER JOIN @RequestAddress B ON B.[RequestAddressID] = A.[RequestAddressID];

			DELETE A
			FROM [LinkRequestAddress] A
			INNER JOIN @RequestAddress B ON B.[RequestAddressID] = A.[RequestAddressID];
			
			-- Address Details --
			DELETE A
			FROM [RequestAddress] A
			INNER JOIN @RequestAddress B ON B.[RequestAddressID] = A.[RequestAddressID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Bank Account --
			DECLARE @RequestBankAccountID TABLE
				([RequestBankAccountID] int NOT NULL);

			INSERT INTO @RequestBankAccountID
				([RequestBankAccountID])
			SELECT 
				A.[RequestBankAccountID] 
			FROM [dbo].[LinkRequestBankAccount] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierBankAccount] A
			INNER JOIN @RequestBankAccountID B ON B.[RequestBankAccountID] = A.[RequestBankAccountID];

			DELETE A
			FROM [dbo].[LinkRequestBankAccount] A
			INNER JOIN @RequestBankAccountID B ON B.[RequestBankAccountID] = A.[RequestBankAccountID];

			DELETE A
			FROM [dbo].[LinkRequestBankAccountContacts] A
			INNER JOIN @RequestBankAccountID B ON B.[RequestBankAccountID] = A.[RequestBankAccountID];
						
			DELETE A
			FROM [dbo].[RequestBankAccount] A
			INNER JOIN @RequestBankAccountID B ON B.[RequestBankAccountID] = A.[RequestBankAccountID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Contacts Table --
			DECLARE @RequestContact TABLE
				([RequestContactID] INT NOT NULL);
			
			INSERT INTO @RequestContact
			SELECT 
				A.[RequestContactID]
			FROM [dbo].[RequestContact] A  WITH(NOLOCK)
			INNER JOIN [dbo].[LinkRequestContact] B  WITH(NOLOCK) ON B.[RequestContactID] = A.[RequestContactID]
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  C ON C.[RequestDetailID] = B.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) D ON D.[RequestID] = C.[RequestID];
			
			-- Remove data --
			DELETE A
			FROM [dbo].[LinkRequestContact] A
			INNER JOIN @RequestContact B ON B.[RequestContactID] = A.[RequestContactID];
			
			DELETE A
			FROM [dbo].[LinkRequestContactUser] A
			INNER JOIN @RequestContact B ON B.[RequestContactID] = A.[RequestContactID];

			DELETE A
			FROM [dbo].[LinkRequestSupplierContact] A
			INNER JOIN @RequestContact B ON B.[RequestContactID] = A.[RequestContactID];
			
			DELETE A
			FROM [dbo].LinkRequestContactType A
			INNER JOIN @RequestContact B ON B.[RequestContactID] = A.[RequestContactID];

			DELETE A
			FROM [dbo].[RequestContact] A
			INNER JOIN @RequestContact B ON B.[RequestContactID] = A.[RequestContactID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Ownership Details --
			DECLARE @RequestOwnershipID TABLE
				([RequestOwnershipID] INT NOT NULL);

			INSERT INTO @RequestOwnershipID
				([RequestOwnershipID])
			--(SELECT 
			--	A.[RequestOwnershipID]
			--FROM [dbo].[LinkRequestOwnership] A WITH(NOLOCK)
			--INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			--INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID]);
			(SELECT DISTINCT 
				lrso.RequestOwnershipID 
				FROM dbo.LinkRequestSupplierOwnership lrso WITH(NOLOCK)
				INNER JOIN dbo.RequestSupplierIdentification rsi WITH(NOLOCK) ON lrso.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
				INNER JOIN dbo.LinkRequestSupplier lrs WITH(NOLOCK) ON rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
				INNER JOIN dbo.Request r WITH(NOLOCK) ON lrs.RequestID = r.RequestID
				WHERE r.RequestID = @RequestID)
			
			DELETE A
			FROM [dbo].[LinkRequestOwnership] A
			INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierOwnership] A
			INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];

			DELETE A
			FROM [dbo].[RequestOwnershipDirectorType] A
			INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];

			DELETE A
			FROM [dbo].[RequestOwnership] A
			INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Ownership Non Natural --
			DECLARE @RequestOwnershipNNID TABLE
				([RequestOwnershipNonNaturalID] INT NOT NULL);

			INSERT INTO @RequestOwnershipNNID
				([RequestOwnershipNonNaturalID])
			(SELECT DISTINCT 
				lrso.RequestOwnershipNonNaturalID 
				FROM dbo.LinkRequestSupplierOwnershipNonNatural lrso WITH(NOLOCK)
				INNER JOIN dbo.RequestSupplierIdentification rsi WITH(NOLOCK) ON lrso.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
				INNER JOIN dbo.LinkRequestSupplier lrs WITH(NOLOCK) ON rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
				INNER JOIN dbo.Request r WITH(NOLOCK) ON lrs.RequestID = r.RequestID
				WHERE r.RequestID = @RequestID)
			
			DELETE A
			FROM [dbo].[LinkRequestOwnershipNonNatural] A
			INNER JOIN @RequestOwnershipNNID B ON B.[RequestOwnershipNonNaturalID] = A.[RequestOwnershipNonNaturalID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierOwnershipNonNatural] A
			INNER JOIN @RequestOwnershipNNID B ON B.[RequestOwnershipNonNaturalID] = A.[RequestOwnershipNonNaturalID];

			DELETE A
			FROM [dbo].[RequestOwnershipNonNatural] A
			INNER JOIN @RequestOwnershipNNID B ON B.[RequestOwnershipNonNaturalID] = A.[RequestOwnershipNonNaturalID];
			-------------------------------------------------------------------------------------------------------------------------
			-- TAX -- 
			DECLARE @RequestTaxID TABLE
				([RequestTaxID] INT NOT NULL);

			-- Tax Status --
			DECLARE @RequestTaxStatusID TABLE
				([RequestTaxStatusID] INT NOT NULL);

			INSERT INTO @RequestTaxID([RequestTaxID])
			--(SELECT 
			--	A.[RequestTaxID]
			--FROM [dbo].[LinkRequestTax] A WITH(NOLOCK)
			--INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK)) B ON B.[RequestDetailID] = A.[RequestDetailID]
			--INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID]);
			(SELECT DISTINCT 
					lrst.RequestTaxID 
				FROM dbo.LinkRequestSupplierTax lrst WITH(NOLOCK)
				INNER JOIN dbo.RequestSupplierIdentification rsi WITH(NOLOCK) ON lrst.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
				INNER JOIN dbo.LinkRequestSupplier lrs WITH(NOLOCK) ON rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
				INNER JOIN dbo.Request r WITH(NOLOCK) ON lrs.RequestID = @RequestID);

			--the related record from RequestTaxStatus 
			INSERT INTO @RequestTaxStatusID
			SELECT 
				A.[IncomeTaxStatusID]
			FROM	
				[dbo].[RequestTax] A WITH(NOLOCK)
				INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID]
			WHERE 
				A.[IncomeTaxStatusID] IS NOT NULL;
			
			INSERT INTO @RequestTaxStatusID
			SELECT 
				A.[VATStatusID]
			FROM	
				[RequestTax] A WITH(NOLOCK)
				INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID]
			WHERE 
				A.[VATStatusID] IS NOT NULL;
			
			INSERT INTO @RequestTaxStatusID
			SELECT 
				A.PAYEStatusID
			FROM	
				RequestTax A WITH(NOLOCK)
				INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID]
			WHERE 
				A.[PAYEStatusID] IS NOT NULL;

			-- Linking Table --
			DELETE A
			FROM [dbo].[LinkRequestTax] A
			INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID];

			DELETE A
			FROM [dbo].[LinkRequestSupplierTax] A
			INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID];
			
			-- Tax Details --
			DELETE A
			FROM [dbo].[RequestTax] A
			INNER JOIN @RequestTaxID B ON B.[RequestTaxID] = A.[RequestTaxID];

			-- Tax Status --
			DELETE A
			FROM [dbo].[RequestTaxStatus] A
			INNER JOIN @RequestTaxStatusID B ON B.[RequestTaxStatusID] = A.[RequestTaxStatusID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Association --
			DECLARE @LinkRequestAssociation TABLE
				([RequestAssociationID] INT NOT NULL);
			 
			INSERT INTO @LinkRequestAssociation
			SELECT 
				A.[RequestAssociationID]
			FROM [dbo].LinkRequestAssociation A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];
			 
			DELETE A
			FROM [dbo].LinkRequestAssociation A
			INNER JOIN @LinkRequestAssociation B ON B.[RequestAssociationID] = A.[RequestAssociationID];
			 
			-- Association Details --
			DELETE A
			FROM [dbo].[RequestSupplierAssociation] A
			INNER JOIN @LinkRequestAssociation B ON B.[RequestAssociationID] = A.[RequestAssociationID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Commodities --
			DECLARE @LinkRequestCommodities TABLE
				([RequestCommodityID] INT NOT NULL);
			 
			INSERT INTO @LinkRequestCommodities
			SELECT 
				A.[RequestCommodityID]
			 FROM [dbo].LinkRequestCommodity A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];
			 
			 -- Delete From Subset sub Tables --
			 DELETE A
			 FROM [dbo].[RequestCommodityGroupItem] A
			 INNER JOIN [RequestCommodityGroup] B ON B.[RequestCommodityGroupID] = A.[RequestCommodityGroupID]
			 INNER JOIN @LinkRequestCommodities C ON C.[RequestCommodityID] = B.[RequestCommodityID];
			 
			 DELETE A
			 FROM [RequestCommodityGroup] A
			 INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];
			 
			 DELETE A
			 FROM [RequestCommodityLocation] A
			 INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];
			 
			 DELETE A
			 FROM [RequestCommodityProvince] A
			 INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];
			
			-- Delete From Linking Tables --
			DELETE A
			FROM [dbo].[LinkRequestCommodity] A
			INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierCommodity] A
			INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];

			-- Delete From Subset Table --
			DELETE A
			FROM [dbo].[RequestCommodity] A
			INNER JOIN @LinkRequestCommodities B ON B.[RequestCommodityID] = A.[RequestCommodityID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Notifications --
			DECLARE @LinkRequestNotifications TABLE
				([RequestNotifcationID] INT NOT NULL);

			INSERT INTO @LinkRequestNotifications
			SELECT
				A.[RequestNotificationID]
			FROM [dbo].[LinkRequestNotification] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];

			-- Delete from Linking Tables --
			DELETE A
			FROM [dbo].[LinkRequestSupplierNotification] A
			INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID]  = A.[RequestNotificationID];			
			
			DELETE A
			FROM [dbo].[LinkRequestNotification] A
			INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID]  = A.[RequestNotificationID];
			
			-- Delete From Subset Tables --
			DELETE A
			FROM [dbo].[RequestNotification] A
			INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID]  = A.[RequestNotificationID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Accreditations --
			DECLARE @LinkRequestAccreditations TABLE
				([RequestAccreditationID] INT NOT NULL);

			INSERT INTO @LinkRequestAccreditations
			SELECT
				A.[RequestAccreditationID]
			FROM [dbo].[LinkRequestAccreditation] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];

			-- Delete from Linking Tables --
			DELETE A
			FROM [dbo].[LinkRequestSupplierAccreditation] A
			INNER JOIN @LinkRequestAccreditations B ON B.[RequestAccreditationID] = A.[RequestAccreditationID];
			
			DELETE A
			FROM [dbo].[LinkRequestAccreditation] A
			INNER JOIN @LinkRequestAccreditations B ON B.[RequestAccreditationID] = A.[RequestAccreditationID];

			--delete from [LinkRequestSupplierAccreditationClass]
			DELETE C
			FROM @LinkRequestAccreditations A
				 INNER JOIN [dbo].[LinkRequestSupplierAccreditationGrade] G ON A.RequestAccreditationID = G.RequestSupplierAccreditationID
				 INNER JOIN [dbo].[LinkRequestSupplierAccreditationClass] C ON G.LinkRequestSupplierAccreditationGradeID = C.LinkRequestSupplierAccreditationGradeID
				
			--delete from [LinkRequestSupplierAccreditationGrade]
			DELETE G
			FROM @LinkRequestAccreditations A
				 INNER JOIN [dbo].[LinkRequestSupplierAccreditationGrade] G ON A.RequestAccreditationID = G.RequestSupplierAccreditationID
		
			--delete from [RequestCIDBGradingInformation]
			DELETE B
			FROM @LinkRequestAccreditations A
				 INNER JOIN [dbo].[RequestCIDBGradingInformation] B ON A.RequestAccreditationID = B.RequestAccreditationID

			-- Delete From Subset Tables --
			DELETE A
			FROM [dbo].[RequestAccreditation] A
			INNER JOIN @LinkRequestAccreditations B ON B.[RequestAccreditationID] = A.[RequestAccreditationID];
			--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
			-- Supplier Flags --
			DECLARE @LinkRequestSupplierFlags TABLE
				([RequestSupplierFlagID] INT NOT NULL);

			INSERT INTO @LinkRequestSupplierFlags
			SELECT
				A.[RequestSupplierFlagID]
			FROM [dbo].[LinkRequestSupplierFlag] A WITH(NOLOCK)
			INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] WITH(NOLOCK))  B  ON B.[RequestDetailID] = A.[RequestDetailID]
			INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID];

			-- Delete from Linking Tables --
			DELETE A
			FROM [dbo].[LinkRequestSupplierSupplierFlag] A
			INNER JOIN @LinkRequestSupplierFlags B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];
			
			DELETE A
			FROM [dbo].[LinkRequestSupplierFlag] A
			INNER JOIN @LinkRequestSupplierFlags B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];
			
			DELETE A
			FROM [dbo].[RequestGovEmployeeDepartment] A
			INNER JOIN @LinkRequestSupplierFlags B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];

			-- Delete From Subset Tables --
			DELETE A
			FROM [dbo].[RequestSupplierFlag] A
			INNER JOIN @LinkRequestSupplierFlags B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];
			-------------------------------------------------------------------------------------------------------------------------
			-- B-BBEE --
			DECLARE @RequestBBBEEDetailsID INT;

			SET @RequestBBBEEDetailsID = (
				SELECT TOP 1 RB.[RequestBBBEEDetailsID]
				FROM
					dbo.[RequestBBBEEDetails] RB WITH(NOLOCK)
				INNER JOIN [LinkRequestBBBEEDetails] LRBD WITH(NOLOCK)
					ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [RequestDetail] RD WITH(NOLOCK)
					ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.RequestID = @RequestID
			);

			DELETE RBDB
			FROM
				[dbo].[RequestBBBEEDemographicsBreakdownDetails] RBDB
				INNER JOIN [RequestBBBEEGenderClassificationDetails] RBGC
				ON RBGC.[RequestBBBEEGenderClassificationID] = RBDB.[RequestBBBEEGenderClassificationID]
				INNER JOIN [RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = RBGC.[RequestBBBEEDetailsID]
				INNER JOIN [LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE RBGC
			FROM
				[dbo].[RequestBBBEEGenderClassificationDetails] RBGC
				INNER JOIN [RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = RBGC.[RequestBBBEEDetailsID]
				INNER JOIN [LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE RERD
			FROM
				[dbo].[RequestBBBEEEquityRaceDemographic] RERD
				INNER JOIN [RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = RERD.[RequestBBBEEDetailsID]
				INNER JOIN [LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE RBE
			FROM
				[dbo].[RequestBBBEEElements] RBE
				INNER JOIN [RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = RBE.[RequestBBBEEDetailsID]
				INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [dbo].[RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE LRSBD
			FROM
				[dbo].[LinkRequestSupplierBBBEEDetails] LRSBD
				INNER JOIN [RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = LRSBD.[RequestBBBEEDetailsID]
				INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE RBSD
			FROM
				[dbo].[RequestBBBEESBDDetails] RBSD
				INNER JOIN [dbo].[RequestBBBEEDetails] RB
				ON RB.[RequestBBBEEDetailsID] = RBSD.[RequestBBBEEDetailsID]
				INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
				ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
				INNER JOIN [dbo].[RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE LRBD
			FROM
				[dbo].[LinkRequestBBBEEDetails] LRBD
				INNER JOIN [dbo].[RequestDetail] RD
				ON RD.[RequestDetailID] = LRBD.[RequestDetailID]
			WHERE
				RD.[RequestID] = @RequestID;

			DELETE FROM [RequestBBBEEDetails] WHERE [RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;
			-------------------------------------------------------------------------------------------------------------------------
			-- Supplier Industry Classification --
			DELETE A 
			FROM [dbo].[RequestIndustryClassification] A
			INNER JOIN [dbo].[RequestSupplierIdentification] B ON [B].[RequestSupplierIdentificationID] = [A].[RequestSupplierIdentificationID]
			INNER JOIN [dbo].[LinkRequestSupplier] C ON C.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID]
														AND C.[RequestID] = @RequestID;
			-------------------------------------------------------------------------------------------------------------------------
			-- Request Detail --
			DELETE A
			FROM [dbo].[RequestDetail] A
			INNER JOIN [dbo].[Request] B ON B.[RequestID] = A.[RequestID] 
										AND B.[RequestID] = @RequestID;
			-------------------------------------------------------------------------------------------------------------------------
			-- Link Request Supplier User --
			DELETE A
			FROM [dbo].[LinkRequestSupplierUser] A
			INNER JOIN [dbo].[LinkRequestSupplier] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID] 
													AND B.[RequestID] = @RequestID;
			-------------------------------------------------------------------------------------------------------------------------
			-- Supplier Identification --
			DECLARE @RequestSupplierIdentification TABLE
				([RequestSupplierIdentificationID] INT NOT NULL);

			INSERT INTO @RequestSupplierIdentification
			SELECT 
				A.RequestSupplierIdentificationID
			FROM [dbo].[RequestSupplierIdentification] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
			INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID] AND C.[RequestID] = @RequestID
			
			-- Check SD to make sure nothing is linked to SI --
			IF EXISTS(SELECT 
							1 
					  FROM [dbo].[RequestSupplierDetail] A WITH(NOLOCK)
					  INNER JOIN @RequestSupplierIdentification B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID])
			BEGIN
				DELETE A
				FROM [dbo].[LinkRequestSupplierIdentification] A
				INNER JOIN [dbo].[RequestSupplierDetail] B ON B.[RequestSupplierDetailID] = A.[RequestSupplierDetailID]
				INNER JOIN @RequestSupplierIdentification C ON C.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID];
				
				DELETE A
				FROM [dbo].[RequestSupplierDetail] A
				INNER JOIN @RequestSupplierIdentification B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID];
			END

			DELETE A
			FROM [dbo].[LinkRequestSupplier] A
			INNER JOIN @RequestSupplierIdentification B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID];
			
			--  Request Supplier Identification --
			DELETE A
			FROM [dbo].[RequestSupplierIdentification] A
			INNER JOIN @RequestSupplierIdentification B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID];
			-------------------------------------------------------------------------------------------------------------------------
			-- Request --
			DELETE FROM [dbo].[Request] WHERE [RequestID] = @RequestID;
			-------------------------------------------------------------------------------------------------------------------------
			COMMIT TRANSACTION;
		END TRY
        BEGIN CATCH
			ROLLBACK TRANSACTION;
			
			SET @ErrorMessage = ERROR_MESSAGE();
			SET @ErrorSeverity = ERROR_SEVERITY();
			SET @ErrorState = ERROR_STATE();

			RAISERROR (@ErrorMessage,
				   @ErrorSeverity,
				   @ErrorState);
			RETURN;
        END CATCH
	END
END
GO
