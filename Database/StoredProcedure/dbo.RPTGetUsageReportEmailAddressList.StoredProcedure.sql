USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetUsageReportEmailAddressList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2018-12-19
-- Description:	Get list of email addresses for OoS usage report
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetUsageReportEmailAddressList]
(
	@SupplierNumbers Varchar(max), --Comma seperated list of supplier numbers selected on the front end
	@GovernmentTypeID Int
)
AS
BEGIN

set transaction isolation level read uncommitted;

	SET NOCOUNT ON;

	set @SupplierNumbers = ISNULL(@SupplierNumbers, '')

	SELECT Distinct
		UL.RanBy COLLATE Database_Default AS EmailAddress
	FROM
		[ProdCsdSqlV1\SQL2012].[CentralSupplierAudit].dbo.[UsageLog] UL
		INNER JOIN MasterSupplierIdentification MSI
			ON MSI.SupplierNumber COLLATE Database_Default = UL.SupplierNumber COLLATE Database_Default
		INNER JOIN MasterSupplierDetail MSD
			ON MSD.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
		Inner Join LinkOrganOfStateUser LOU
			ON LOU.UserID = UL.ReportUser
		Inner Join MDGovernmentType GT
			ON GT.GovernmentTypeID = LOU.OrganOfStateID
	WHERE
		UL.RanBy is not null
		AND (
			@SupplierNumbers = ''
			OR (
				@SupplierNumbers <> '' AND MSI.SupplierNumber in (
					SELECT val FROM [dbo].[FTSCSDSplit](@SupplierNumbers, ',')
				)
			)
		)
		AND ((@GovernmentTypeID > 0 AND GT.GovernmentTypeID = @GovernmentTypeID) OR @GovernmentTypeID = 0)
	ORDER BY
		UL.RanBy COLLATE Database_Default
END
GO
