USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkSupplierRFQDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified LinkSupplierRFQ
-- =============================================
create   PROCEDURE [dbo].[GetLinkSupplierRFQDetails]
(
    @LinkSupplierRFQID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        l.[LinkSupplierRFQID],
        l.[RFQID],
        l.[MasterSupplierIdentificationID],
        l.[MDSupplierRFQStatusID],
        l.[CreatedUserID],
        l.[CreatedDate],
        l.[EditUserID],
        l.[EditDate],
        l.[Deleted],

		l.SearchUserID,
		l.RowNumber,
		l.SearchDateTime,
		l.SupplierNumber,
		l.LegalName,
		l.TradingName,
		l.Name,
		l.Surname,
		l.EmailAddress,
		l.CellphoneNumber,

		r.OOSPublisherID,
		r.OOsRFQCode,
		r.CSDRFQCode,
		r.Title,
		r.RFQDistributorUserID,
		r.GeneralInformation,
		r.StartDate,
		r.ClosingDate,
		g.Name as 'OOSname',
        
		c.Name as 'DistributorName',
		c.Surname as 'DistributorSurname',
		c.CellphoneNumber as 'DistributorCellphoneNumber',
		c.Email as 'DistributorEmail',
		CAST(CASE WHEN l.RespondToThisRFQ IS NULL THEN 0 ELSE l.RespondToThisRFQ END AS BIT) AS  RespondToThisRFQ,
		isnull(rsn.Reason,'') as ReasonForNotResponding,
		isnull(rsn.ReasonID,0) as ReasonID,
		isnull(stat.Name,'') as RFQStatus,
		l.MDRFQItemDetailQuotationStatusID
	FROM
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		Left join [MDMyRFQNoResponseReason] rsn on l.ReasonForNoResponseID= rsn.ReasonID
		left join [dbo].[MDRFQStatus] stat on r.[MDRFQStatusID] = stat.[MDRFQStatusID]
	WHERE
		LinkSupplierRFQID = @LinkSupplierRFQID
        
END
GO
