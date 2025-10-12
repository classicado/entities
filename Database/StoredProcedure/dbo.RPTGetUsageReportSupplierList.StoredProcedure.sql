USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetUsageReportSupplierList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2018-12-19
-- Description:	Get list of suppliers for OoS usage report
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetUsageReportSupplierList]
(
	@EmailAddresses Varchar(max), --Comma seperated list of email addresses selected on the front end
	@GovernmentTypeID Int = null,
	@SearchValue VarChar(400) = ''
)
AS
BEGIN

set transaction isolation level read uncommitted;
	SET NOCOUNT ON;

	set @EmailAddresses = ISNULL(@EmailAddresses, '')

	SELECT Distinct
		UL.SupplierNumber COLLATE Database_Default AS SupplierNumber,
		MSD.LegalName
	FROM
		[PRODCSDSQLV1\SQL2012].CentralSupplierAudit.dbo.UsageLog UL
		INNER JOIN MasterSupplierIdentification MSI
			ON MSI.SupplierNumber COLLATE Database_Default = UL.SupplierNumber COLLATE Database_Default
		INNER JOIN MasterSupplierDetail MSD
			ON MSD.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
		Inner Join LinkOrganOfStateUser LOU
			ON LOU.UserID = UL.ReportUser
		Inner Join MDGovernmentType GT
			ON GT.GovernmentTypeID = LOU.OrganOfStateID
	WHERE
		(
			@EmailAddresses = ''
			OR (
				@EmailAddresses <> '' AND UL.RanBy COLLATE Database_Default in (
					SELECT val FROM [dbo].[FTSCSDSplit](@EmailAddresses, ',')
				)
			)
		)
		AND ((@GovernmentTypeID > 0 AND GT.GovernmentTypeID = @GovernmentTypeID) OR @GovernmentTypeID = 0)
	--	 	and (Lower(UL.SupplierNumber) like '%' + Lower(@SearchValue) + '%'
 	--OR Lower(MSD.LegalName) like '%' + LOWER(@SearchValue) + '%')
	ORDER BY
		UL.SupplierNumber COLLATE Database_Default
END
GO
