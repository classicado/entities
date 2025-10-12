USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vRFQDistributorView_X]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vRFQDistributorView_X]
AS

SELECT R.RFQID, GT.Name [OOSPublisher Name],c.Email [Distributor Email],r.StartDate, r.ClosingDate, r.CreatedDate, r.EnquiryEmail
,rs.Name as [RFQ Status],cr.Name [MDRFQCancellationReasons],r.AwardDate,r.ValidityDate, aus.Name [MDRFQAuthoriserStatus], ss.Name [MDSupplierRFQStatus],
supplier.RespondToThisRFQ as [AS IntendedToRespond],supplier.ResponseReceived as [AS Responded],msi.SupplierNumber
FROM
    [dbo].[LinkSupplierRFQ] AS supplier
	INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = SUPPLIER.MasterSupplierIdentificationID
	INNER JOIN [RFQ] R ON R.RFQID = supplier.RFQID
	INNER JOIN MDGovernmentType GT ON GT.GovernmentTypeID = R.OOSPublisherID
	INNER JOIN MDRFQStatus RS ON RS.MDRFQStatusID = R.MDRFQStatusID
	inner join ContactDetails c on c.UserID = r.RFQDistributorUserID
	left join MDRFQCancellationReasons cr on cr.MDRFQCancellationReasonID = r.MDRFQCancellationReasonID
	left join MDRFQAuthoriserStatus aus on aus.MDRFQAuthoriserStatusID = r.MDRFQAuthoriserStatusID
	left join MDSupplierRFQStatus ss on ss.MDSupplierRFQStatusID = supplier.MDSupplierRFQStatusID

GO
