USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQ_Invitations]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: <Create Date,,>
-- Description:	National/Province dropdown
-- =============================================
CREATE PROCEDURE [dbo].[RPTRFQ_Invitations]
	@SupplierCommodity varchar(100) = '',
	@DateFrom date = null,
	@DateTo date = null,
	@LegalName varchar(500) = null,
	@SupplierNumber varchar(20) = null,
    @LoggedUser varchar(50),
	@OoSIds varchar(max)
AS
BEGIN

		select OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason INTO #LinkOrganOfStateUser
		from MultiLinkOrganOfStateUser where UserID = @LoggedUser
		UNION
		select distinct OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason from [LinkOrganOfStateUser] where UserID = @LoggedUser

	select
		 GT.Name AS OoS_Publisher,
		 r.OOsRFQCode AS RFQ_Number,
		 r.Title, 
		 SS.SupplierCommodity AS Supplier_Commodity, 
		 Format( r.StartDate , 'yyyy-MM-dd HH:mm:ss tt') as 'StartDate',
		 Format( r.ClosingDate , 'yyyy-MM-dd HH:mm:ss tt') as 'ClosingDate',
		 (case when v.RespondToThisRFQ = 1 Then 'Yes' Else 'No' end) as Intended_to_Respond_to_RFQ,
		 (case when s.EventCode = 'Status_Awarded' AND v.Awarded = 1 Then 'Yes' Else 'No' end) as RFQAwarded,
		 (case when v.Viewed IS NULL OR v.Viewed = 0 Then 'No' Else 'Yes' end) as Viewed,
		 (case when v.ResponseReceived IS NULL OR v.ResponseReceived = 0 Then 'No' Else 'Yes' end) as ResponseReceived,
		 PriceQuoted

	from LinkSupplierRFQ v 
	INNER JOIN  RFQ r on r.RFQID = v.RFQID
	INNER JOIN  MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
	INNER JOIN SupplierSearchRFQQueryParameters SS  on r.RFQID = SS.RFQID
	inner join [dbo].[MDGovernmentType] GT on GT.GovernmentTypeID = r.OOSPublisherID
	where ( (select COUNT(*)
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
	AND v.LegalName = @LegalName
	AND (v.SupplierNumber = @SupplierNumber OR @SupplierNumber IS NULL)
	AND (SS.SupplierCommodity Like '%'+ @SupplierCommodity +'%' OR @SupplierCommodity = '')
	AND (
        (   convert(date,r.StartDate , 103) >= convert(date,@DateFrom , 103) 
            AND convert(date,r.StartDate , 103) <= convert(date,@DateTo , 103) )
            OR  COALESCE(@dateFrom,@dateTo) IS NULL
		)
	AND Lower(s.Name) IN ('closed', 'cancelled', 'open', 'awarded', 'not awarded')
	ORDER BY r.StartDate, r.OOsRFQCode

END
GO
