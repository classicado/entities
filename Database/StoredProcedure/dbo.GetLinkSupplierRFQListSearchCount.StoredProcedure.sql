USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkSupplierRFQListSearchCount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all LinkSupplierRFQ for the search criteria
-- GetLinkSupplierRFQListSearch @SearchValue  = 3227,,
 --update [LinkSupplierRFQ] set CreatedUserID = 3227
-- =============================================
CREATE     PROCEDURE [dbo].[GetLinkSupplierRFQListSearchCount]--'','','1911',0,0
(
	@SearchValue Varchar(500) = NULL,
	@OoSName Varchar(500) = NULL,
	@LoggedInUserID int,
	@StatusID int = NULL,
	@QuotationStatusId INT = NULL
)
AS
BEGIN
	SET NOCOUNT ON;

	IF (@StatusID = 1)
	BEGIN
			SELECT Count(*) AS TotalCount
	FROM 
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		INNER JOIN MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
		Left JOIN MDRFQItemDetailQuotationStatus Q on Q.MDRFQItemDetailQuotationStatusID = l.MDRFQItemDetailQuotationStatusID
	 WHERE
		l.MasterSupplierIdentificationID  in (
			--l.[LinkSupplierRFQID] Like '%' + @SearchValue + '%'
			SELECT   lmsc.MasterSupplierID SupplierIdentificationID  --, mc.Name,mc.Surname,mc.EmailAddress,u.UserID  --,mc.ContactTypeID,mdct.Code,mdct.Name
			FROM  MasterContact mc WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID 
			LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)  ON lmct.MasterContactID = mc.MasterContactID
			INNER JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lmct.ContactTypeID
			LEFT JOIN LinkMasterContactUser u  WITH (NOLOCK) ON u.MasterContactID = mc.MasterContactID
			WHERE  mdct.Name = 'Bid Office' and mc.IsActive = 1  and (u.UserID  = @LoggedInUserID)
			and (l.UnInvited = 0
		OR
		l.UnInvited IS null)
		)  

--		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
--	    AND  (@OOSPublisher  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSPublisher+ '%' ))
--		AND (@StatusID IS NULL or s.MDRFQStatusID = @StatusID)
--		AND (r.MDRFQStatusID != 2)


		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
	    AND  (@OoSName  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSname+ '%' ))
        AND (@StatusID IS NULL or s.MDRFQStatusID = @StatusID or (s.MDRFQStatusID = 3 and r.MDRFQAuthoriserStatusID IS NULL))
		AND (r.MDRFQStatusID != 2)
		AND (r.MDRFQStatusID in (1,3,4,5,6))
		AND (@QuotationStatusId IS NULL or Q.MDRFQItemDetailQuotationStatusID = @QuotationStatusId)

	--ORDER BY
	--	s.[Name] DESC, l.[DateEmailSentOnOpen] DESC
	END
	ELSE IF (@StatusID = 3)
	BEGIN
		SELECT Count(*) AS TotalCount
        
	FROM 
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		INNER JOIN MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
		Left JOIN MDRFQItemDetailQuotationStatus Q on Q.MDRFQItemDetailQuotationStatusID = l.MDRFQItemDetailQuotationStatusID
	 WHERE
		l.MasterSupplierIdentificationID  in (
			--l.[LinkSupplierRFQID] Like '%' + @SearchValue + '%'
			SELECT   lmsc.MasterSupplierID SupplierIdentificationID  --, mc.Name,mc.Surname,mc.EmailAddress,u.UserID  --,mc.ContactTypeID,mdct.Code,mdct.Name
			FROM  MasterContact mc WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID 
			LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)  ON lmct.MasterContactID = mc.MasterContactID
			INNER JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lmct.ContactTypeID
			LEFT JOIN LinkMasterContactUser u  WITH (NOLOCK) ON u.MasterContactID = mc.MasterContactID
			WHERE  mdct.Name = 'Bid Office' and mc.IsActive = 1  and (u.UserID  = @LoggedInUserID )
			and (l.UnInvited = 0
		OR
		l.UnInvited IS null)
		)  

--		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
--	    AND  (@OOSPublisher  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSPublisher+ '%' ))
--		AND (@StatusID IS NULL or s.MDRFQStatusID = @StatusID)
--		AND (r.MDRFQStatusID != 2)


		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
	    AND  (@OoSName  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSname+ '%' ))
        AND (s.MDRFQStatusID = @StatusID and r.MDRFQAuthoriserStatusID = null)
		AND (r.MDRFQStatusID != 2)
		AND (r.MDRFQStatusID in (1,3,4,5,6))
		AND (@QuotationStatusId IS NULL or Q.MDRFQItemDetailQuotationStatusID = @QuotationStatusId)

	--ORDER BY
	--	s.[Name] DESC, l.[DateEmailSentOnOpen] DESC
	END
	ELSE
	BEGIN		
        SELECT Count(*) AS TotalCount       
	FROM 
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		INNER JOIN MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
		Left JOIN MDRFQItemDetailQuotationStatus Q on Q.MDRFQItemDetailQuotationStatusID = l.MDRFQItemDetailQuotationStatusID
	 WHERE
		l.MasterSupplierIdentificationID  in (
			--l.[LinkSupplierRFQID] Like '%' + @SearchValue + '%'
			SELECT   lmsc.MasterSupplierID SupplierIdentificationID  --, mc.Name,mc.Surname,mc.EmailAddress,u.UserID  --,mc.ContactTypeID,mdct.Code,mdct.Name
			FROM  MasterContact mc WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID 
			LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)  ON lmct.MasterContactID = mc.MasterContactID
			INNER JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lmct.ContactTypeID
			LEFT JOIN LinkMasterContactUser u  WITH (NOLOCK) ON u.MasterContactID = mc.MasterContactID
			WHERE  mdct.Name = 'Bid Office' and mc.IsActive = 1  and (u.UserID  = @LoggedInUserID)
			and (l.UnInvited = 0
		OR
		l.UnInvited IS null)
		)  

--		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
--	    AND  (@OOSPublisher  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSPublisher+ '%' ))
--		AND (@StatusID IS NULL or s.MDRFQStatusID = @StatusID)
--		AND (r.MDRFQStatusID != 2)


		AND  (@SearchValue  = '' or ( convert(nvarchar(500),OOsRFQCode) LIKE '%' +@SearchValue+ '%' ))
	    AND  (@OoSName  = '' or ( convert(nvarchar(500),g.Name) LIKE '%' +@OOSname+ '%' ))
        AND (@StatusID IS NULL or s.MDRFQStatusID = @StatusID)
		AND (r.MDRFQStatusID != 2)
		AND (r.MDRFQStatusID in (1,3,4,5,6))
		AND (@QuotationStatusId IS NULL or Q.MDRFQItemDetailQuotationStatusID = @QuotationStatusId)

	--ORDER BY
	--	s.[Name] DESC, l.[DateEmailSentOnOpen] DESC
	END

END
GO
