USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetLinkSupplierRFQListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTGetLinkSupplierRFQListSearch]
(
	@RFQID int = NULL 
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

		s.Name as 'Status',
		s.MDRFQStatusID
	FROM
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		INNER JOIN MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
 
	 WHERE   l.RFQID = @RFQID

	ORDER BY
		s.[Name] DESC, l.[CreatedDate] ASC
END

GO
