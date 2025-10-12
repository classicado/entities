USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTUsageLogDetailX]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =======================================================================
-- Author:		Elsabe Schoeman
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- exec [RPTUsageLogDetail] '2019/03/04', '2019/04/18', '472', 'luthulim@elections.org.za', 'MAAA0752858', 0, 0, 0
-- ======================================================================
CREATE PROCEDURE [dbo].[RPTUsageLogDetailX]
(
	@FromDate date,
	@ToDate date,
	@OrganOfStateID Varchar(max) = null,
	@ReportUser varchar(Max) = null,
	@SupplierNumber varchar(Max) = null,
	@loggedUser int,
	@supplierClassification Varchar(50),
	@supplierSubClassification Varchar(50)
)
as 
begin
set transaction isolation level read uncommitted;
 
 if(@supplierSubClassification = 'default')
	set @supplierSubClassification = '0';

SELECT DISTINCT top 5000
	g.Name collate  Latin1_General_CI_AS AS OrganOfState
	,g.GovernmentTypeID AS OrganOfStateID
	,cd.email as ReportUser 
	,@loggedUser as loggedUser									
	, l.ExecutionDateTime AS DateRange
	, A.NAME AS ReportName
	, msi.SupplierNumber collate  Latin1_General_CI_AS as SupplierNumber
	, msd.LegalName
	, msd.TradingName
	, a.Code                                                    
from
	[PRODCSDSQLV1\SQL2012].[CentralSupplierAudit].[dbo].[UsageLog] AS l 
	INNER JOIN [PRODCSDSQLV1\SQL2012].[CentralSupplierAudit].[dbo].[MDUsageAction] AS a 
		ON a.UsageActionID = l.UsageActionID 
	INNER JOIN dbo.LinkOrganOfStateUser AS lur 
		ON lur.UserID = l.ReportUser 
	INNER JOIN dbo.MDGovernmentType AS g 
		ON g.GovernmentTypeID = lur.OrganOfStateID 
	Inner JOIN LinkIndicator LI
		ON LI.GovernmentTypeID = g.GovernmentTypeID
	INNER JOIN dbo.MasterSupplierIdentification AS msi 
		ON msi.SupplierNumber collate  Latin1_General_CI_AS = l.SupplierNumber  collate  Latin1_General_CI_AS 
	INNER JOIN dbo.MasterSupplierDetail AS msd 
		ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
	INNER JOIN dbo.ContactDetails AS cd 
		ON cd.UserID = l.ReportUser
	LEFT JOIN [dbo].[FnSplit](@OrganOfStateID, ',') AS OoS
		on OoS.[Value] <> 'default'
		AND CAST(OoS.[Value] AS Int) = g.GovernmentTypeID
	LEFT JOIN [dbo].[FnSplit](@SupplierNumber, ',') AS Supp
		on Supp.[Value] = msi.SupplierNumber
	LEFT JOIN [dbo].[FnSplit](@ReportUser, ',') AS RUser
		on RUser.[Value] = cd.Email
where  
	a.CODE IN ('001','003','014')
	AND (  
		((@ReportUser is not null AND @ReportUser <> '' AND @ReportUser <> '0' AND RUser.[Value] is not null) OR @ReportUser is null OR @ReportUser = '' OR @ReportUser = '0')
		AND ((@OrganOfStateID is not null AND @OrganOfStateID <> '' AND @OrganOfStateID <> '0' AND @OrganOfStateID <> 'default' AND OoS.[Value] is not null) OR @OrganOfStateID is null OR @OrganOfStateID = '' OR @OrganOfStateID = '0' OR @OrganOfStateID = 'default')
		AND  ((@SupplierNumber is not null AND @SupplierNumber <> '' AND @SupplierNumber <> '0' AND @SupplierNumber <> 'default' AND Supp.[Value] is not null) OR @SupplierNumber is null OR @SupplierNumber = '' OR @SupplierNumber = '0' OR @SupplierNumber = 'default')
		AND  ((@supplierClassification is not null AND @supplierClassification <> '' AND @supplierClassification <> '0' AND @supplierClassification <> 'default' AND LI.SupplierClassificationID = @supplierClassification) OR @supplierClassification is null OR @supplierClassification = '' OR @supplierClassification = '0' OR @supplierClassification = 'default')
		AND  ((@supplierSubClassification is not null AND @supplierSubClassification <> '' AND @supplierSubClassification <> '0' AND @supplierSubClassification <> 'default' AND LI.SupplierSubClassificationID = @supplierSubClassification) OR @supplierSubClassification is null OR @supplierSubClassification = '' OR @supplierSubClassification = '0' OR @supplierSubClassification = 'default')
	)
	AND l.ExecutionDateTime >= @FromDate AND l.ExecutionDateTime <= DateAdd(day, 1, @ToDate)	
order by l.ExecutionDateTime desc										
	
end
GO
