USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIndustryClassificationByID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date: 2016-06-29
-- Description:	Get Other Verification Agencies
-- =============================================
CREATE PROCEDURE [dbo].[GetIndustryClassificationByID]
	-- Add the parameters for the stored procedure here
	@SupplierNumber varchar(100)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


select  RIC.PercentageRanking as 'PercentageRanking',  RIC.CoreIndustryIndicator, RIC.MDIndustryClassificationID, IC.Name as 'IndustryClassification'
from MasterIndustryClassification RIC
INNER JOIN MasterSupplierIdentification MSI on MSI.MasterSupplierIdentificationID = RIC.MasterSupplierIdentificationID 
LEFT JOIN MDIndustryClassification IC on IC.IndustryClassificationID = RIC.MDIndustryClassificationID
where MSI.SupplierNumber= @SupplierNumber  
and RIC.CoreIndustryIndicator = 1 

END

GO
