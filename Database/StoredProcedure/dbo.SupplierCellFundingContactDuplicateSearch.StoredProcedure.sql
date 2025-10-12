USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupplierCellFundingContactDuplicateSearch]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Hlayiseka Makaringi
-- Create date: 2022-08-16
-- Description:	Checks if a contact exists with the given parameters
-- =============================================
CREATE PROCEDURE [dbo].[SupplierCellFundingContactDuplicateSearch]
(
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
	,@MasterContactID INT
	,@RequestContactID INT
	,@IDTypeID INT
	,@SAIDNumber VARCHAR(50) = NULL
	,@ForeignIDNumber VARCHAR(50) = NULL
	,@ForeignPassportNumber VARCHAR(50) = NULL
	,@CellphoneNumber VARCHAR(50) = NULL
	,@IsLinkedFundingBankAccount BIT
)
AS
BEGIN
	SET NOCOUNT ON;
	
	IF @IsLinkedFundingBankAccount = 1 
	BEGIN 
			SELECT 
				c.[RequestContactID] [ContactID]
			FROM
				[dbo].[RequestContact] c WITH (NOLOCK)
				INNER JOIN [dbo].[LinkRequestContactType] ct WITH (NOLOCK) ON c.RequestContactID = ct.RequestContactID
				INNER JOIN [dbo].[LinkRequestSupplierContact] sc WITH (NOLOCK) ON sc.RequestContactID = c.RequestContactID
				INNER JOIN [dbo].[LinkRequestContact] rc WITH(NOLOCK) ON rc.RequestContactID = c.RequestContactID
				INNER JOIN [dbo].[RequestDetail] rd WITH(NOLOCK) ON rd.RequestDetailID = rc.RequestDetailID
				INNER JOIN [dbo].[Request] r WITH (NOLOCK) ON r.RequestID = rd.RequestID AND r.RequestStateID <> 5
				INNER JOIN MDIDType IDType WITH(NOLOCK) ON IDType.IDTypeID = C.IDTypeID
			WHERE
				sc.RequestSupplierIdentificationID = @RequestSupplierIdentificationID 
				AND c.RequestContactID <> @RequestContactID
				AND ct.ContactTypeID = 4 --Funding Contact
				AND c.CellphoneNumber = @CellphoneNumber
				
		
			UNION

			SELECT
				c.[MasterContactID] [ContactID]
			FROM
				[dbo].[MasterContact] c WITH (NOLOCK)
				INNER JOIN [dbo].[LinkMasterContactType] ct WITH (NOLOCK) ON c.MasterContactID = ct.MasterContactID
				INNER JOIN [dbo].[LinkMasterSupplierContact] sc WITH (NOLOCK) ON sc.MasterContactID = c.MasterContactID
				INNER JOIN MDIDType IDType WITH(NOLOCK) ON IDType.IDTypeID = C.IDTypeID
			WHERE
				sc.MasterSupplierID = @MasterSupplierIdentificationID 
				AND c.MasterContactID <> @MasterContactID
				AND ct.ContactTypeID = 4 --Funding Contact
				AND c.CellphoneNumber = @CellphoneNumber
			

			

	END
	ELSE
	BEGIN
		 	SELECT
				c.[RequestContactID] [ContactID]
			FROM
				[dbo].[RequestContact] c WITH (NOLOCK)
				INNER JOIN [dbo].[LinkRequestSupplierContact] sc WITH (NOLOCK) ON sc.RequestContactID = c.RequestContactID
				INNER JOIN [dbo].[LinkRequestContact] rc WITH(NOLOCK) ON rc.RequestContactID = c.RequestContactID
				INNER JOIN [dbo].[RequestDetail] rd WITH(NOLOCK) ON rd.RequestDetailID = rc.RequestDetailID
				INNER JOIN [dbo].[Request] r WITH (NOLOCK) ON r.RequestID = rd.RequestID AND r.RequestStateID <> 5
				INNER JOIN MDIDType IDType WITH(NOLOCK) ON IDType.IDTypeID = C.IDTypeID
			WHERE
				sc.RequestSupplierIdentificationID = @RequestSupplierIdentificationID 
				AND c.RequestContactID <> @RequestContactID
				AND (
							(IDType.Code = '001' AND c.SAIDNumber = @SAIDNumber) OR 
							(IDType.Code = '002' AND c.ForeignIDNumber = @ForeignIDNumber) OR 
							(IDType.Code = '003' AND c.ForeignPassportNumber = @ForeignPassportNumber)
					)
		
			UNION

			SELECT
				c.[MasterContactID] [ContactID]
			FROM
				[dbo].[MasterContact] c WITH (NOLOCK)
				INNER JOIN [dbo].[LinkMasterSupplierContact] sc WITH (NOLOCK) ON sc.MasterContactID = c.MasterContactID
				INNER JOIN MDIDType IDType WITH(NOLOCK) ON IDType.IDTypeID = C.IDTypeID
			WHERE
				sc.MasterSupplierID = @MasterSupplierIdentificationID 
				AND c.MasterContactID <> @MasterContactID
				AND (
						(IDType.Code = '001' AND c.SAIDNumber = @SAIDNumber) OR 
						(IDType.Code = '002' AND c.ForeignIDNumber = @ForeignIDNumber) OR 
						(IDType.Code = '003' AND c.ForeignPassportNumber = @ForeignPassportNumber)
					) 
	END
END
GO
