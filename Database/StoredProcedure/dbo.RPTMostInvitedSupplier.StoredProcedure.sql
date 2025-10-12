USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTMostInvitedSupplier]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: <Create Date,,>
-- Description:	National/Province dropdown
-- =============================================
CREATE PROCEDURE [dbo].[RPTMostInvitedSupplier] 
	@SupplierCommodity varchar(100) = '',
	@DateFrom date = null,
	@DateTo date = null,
    @ResultSearchLimit int = null,
	@LoggedUser varchar(50),
	@OoSIds varchar(max)
AS
BEGIN

	SET NOCOUNT ON;

		select OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason INTO #LinkOrganOfStateUser
		from MultiLinkOrganOfStateUser where UserID = @LoggedUser
		UNION
		select distinct OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason from [LinkOrganOfStateUser] where UserID = @LoggedUser

    IF @ResultSearchLimit IS NOT NULL
		SELECT Top (@ResultSearchLimit)
        LS.SupplierNumber,
		LS.LegalName,
		t.Code,
        count(LS.RFQID) AS Times_Visited,
	    sum(CASE WHEN LS.RespondToThisRFQ = 1 Then 1 ELSE 0 END) as Times_RespondedTo,
	    sum(CASE WHEN RS.EventCode = 'Status_Awarded' AND LS.Awarded = 1 Then 1 ELSE 0 END) as Times_Awarded,
	    sum(CASE WHEN LS.Viewed IS NULL OR LS.Viewed = 0 Then 0 ELSE 1 END) as Viewed,
	    sum(CASE WHEN LS.ResponseReceived IS NULL OR LS.ResponseReceived = 0 Then 0 ELSE 1 END) as ResponseReceived,
	    sum(CASE WHEN LS.ResponseReceived = 1 AND LS.PriceQuoted > 0 Then LS.PriceQuoted ELSE 0 END) as ResponseReceivedTotalQuoted,
	    sum(CASE WHEN RS.EventCode = 'Status_Awarded' AND LS.Awarded = 1 AND LS.PriceQuoted > 0 Then LS.PriceQuoted ELSE 0 END) as AwardedTotalQuoted
		FROM
			[RFQ] r
			inner join LinkSupplierRFQ LS on r.RFQID = LS.RFQID
			INNER JOIN SupplierSearchRFQQueryParameters SS on r.RFQID = SS.RFQID
			inner join MasterSupplierDetail d on d.MasterSupplierIdentificationID = LS.MasterSupplierIdentificationID
			INNER JOIN MDBBBEEEnterpriseType t on t.EnterpriseTypeID = d.TotalAnnualTurnoverID 
			INNER JOIN MDRFQStatus RS ON RS.MDRFQStatusID = r.MDRFQStatusID 
		WHERE ( (select COUNT(*)
				from UserRole UR
				Inner join LinkUserRole LR on UR.RoleID = LR.RoleID
				where LR.UserID = CONVERT(INT, @LoggedUser)
				and UR.EventCode = 'ROLE_ORGANSOS_ETHICS_REPORTING') = 1
		
		OR
		r.OOSPublisherID in (                                                                                           
			select  l.OrganOfStateID																						
			from #LinkOrganOfStateUser l																					
			INNER JOIN MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID											
			INNER JOIN #LinkOrganOfStateUser AllUsers on AllUsers.OrganOfStateID = l.OrganOfStateID						
			WHERE l.UserID = CONVERT(INT, @LoggedUser) AND r.Deleted = 0
			 
		))
		AND (r.OOSPublisherID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
		AND (SS.SupplierCommodity  LIKE '%' + @SupplierCommodity + '%' OR @SupplierCommodity = '')
		AND (
			(    convert(date,r.StartDate , 103) >= convert(date,@DateFrom , 103) 
				AND convert(date,r.StartDate , 103) <= convert(date,@DateTo , 103) )
				OR  COALESCE(@dateFrom,@dateTo) IS NULL
			)
		AND Lower(RS.Name) IN ('closed', 'cancelled', 'open', 'awarded', 'not awarded')
		Group by  
				  LS.SupplierNumber,
				  LS.LegalName,
				  t.Code
		ORDER BY Times_Visited desc,  LS.SupplierNumber
	ELSE
		SELECT
        LS.SupplierNumber,
		LS.LegalName,
		t.Code,
        count(LS.RFQID) AS Times_Visited,
	    sum(CASE WHEN LS.RespondToThisRFQ = 1 Then 1 ELSE 0 END) as Times_RespondedTo,
	    sum(CASE WHEN RS.EventCode = 'Status_Awarded' AND LS.Awarded = 1 Then 1 ELSE 0 END) as Times_Awarded,
			    sum(CASE WHEN LS.Viewed IS NULL OR LS.Viewed = 0 Then 0 ELSE 1 END) as Viewed,
	    sum(CASE WHEN LS.ResponseReceived IS NULL OR LS.ResponseReceived = 0 Then 0 ELSE 1 END) as ResponseReceived,
	    sum(CASE WHEN LS.ResponseReceived = 1 AND LS.PriceQuoted > 0 Then LS.PriceQuoted ELSE 0 END) as ResponseReceivedTotalQuoted,
	    sum(CASE WHEN RS.EventCode = 'Status_Awarded' AND LS.Awarded = 1 AND LS.PriceQuoted > 0 Then LS.PriceQuoted ELSE 0 END) as AwardedTotalQuoted
		FROM
			[RFQ] r
			inner join LinkSupplierRFQ LS on r.RFQID = LS.RFQID
			INNER JOIN SupplierSearchRFQQueryParameters SS on r.RFQID = SS.RFQID
			inner join MasterSupplierDetail d on d.MasterSupplierIdentificationID = LS.MasterSupplierIdentificationID
			INNER JOIN MDBBBEEEnterpriseType t on t.EnterpriseTypeID = d.TotalAnnualTurnoverID                                                     -- AM20210917
		    INNER JOIN MDRFQStatus RS ON RS.MDRFQStatusID = r.MDRFQStatusID 
		WHERE ( (select COUNT(*)
			from UserRole UR
			Inner join LinkUserRole LR on UR.RoleID = LR.RoleID
			where LR.UserID = CONVERT(INT, @LoggedUser)
			and UR.EventCode = 'ROLE_ORGANSOS_ETHICS_REPORTING') = 1
		
		OR
		r.OOSPublisherID in (                                                                                           
			select  l.OrganOfStateID																						
			from #LinkOrganOfStateUser l																					
			INNER JOIN MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID											
			INNER JOIN #LinkOrganOfStateUser AllUsers on AllUsers.OrganOfStateID = l.OrganOfStateID						
			WHERE l.UserID = CONVERT(INT, @LoggedUser) AND r.Deleted = 0																	   
		))
		AND (r.OOSPublisherID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
		AND (SS.SupplierCommodity  LIKE '%' + @SupplierCommodity + '%' OR @SupplierCommodity = '')
		AND (
			(    convert(date,r.StartDate , 103) >= convert(date,@DateFrom , 103) 
				AND convert(date,r.StartDate , 103) <= convert(date,@DateTo , 103) )
				OR  COALESCE(@dateFrom,@dateTo) IS NULL
			)
		AND Lower(RS.Name) IN ('closed', 'cancelled', 'open', 'awarded', 'not awarded')
		Group by  
				  LS.SupplierNumber,
				  LS.LegalName,
				  t.Code
		ORDER BY Times_Visited desc,  LS.SupplierNumber
END
GO
