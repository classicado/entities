USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCIDBGradingInformationByAccreditationID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Get request grading information
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCIDBGradingInformationByAccreditationID]
	-- Add the parameters for the stored procedure here
		@RequestAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT 
		RequestCIDBGradingInformationID
		,RequestAccreditationID
		,StatusText
		,ContractorName
		,ContractorCRSNumber
		,ContractorRegistrationNumber
		,ProvinceText
		,ContactPersonName
		,ContactPersonEmailAddress
		,ContactPersonTelephone
		,Action
		,MasterCIDBGradingInformationID
		,CreatedUserID
		,CreatedDate
		,EditUserID
		,EditDate
		,IsPotentiallyEmerging
	FROM [dbo].[RequestCIDBGradingInformation] WITH (NOLOCK)
	WHERE [RequestAccreditationID] = @RequestAccreditationID
END


GO
