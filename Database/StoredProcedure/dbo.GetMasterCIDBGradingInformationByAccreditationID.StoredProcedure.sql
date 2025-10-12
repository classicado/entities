USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterCIDBGradingInformationByAccreditationID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Get master grading information
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterCIDBGradingInformationByAccreditationID]
	-- Add the parameters for the stored procedure here
		@MasterAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT 
		MasterCIDBGradingInformationID
		,MasterAccreditationID
		,StatusText
		,ContractorName
		,ContractorCRSNumber
		,ContractorRegistrationNumber
		,ProvinceText
		,ContactPersonName
		,ContactPersonEmailAddress
		,ContactPersonTelephone
		,Action
		,CreatedUserID
		,CreatedDate
		,EditUserID
		,EditDate
		,IsPotentiallyEmerging
	FROM [dbo].[MasterCIDBGradingInformation] WITH (NOLOCK)
	WHERE [MasterAccreditationID] = @MasterAccreditationID
END


GO
