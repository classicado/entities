USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOoSRFQAwardAmount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



create   VIEW [dbo].[vOoSRFQAwardAmount]
AS

select t.Name 'OoS',s.Name as [RFQ Status],R.OOsRFQCode,L.PriceQuoted  
from RFQ r with(nolock)
INNER JOIN MDGovernmentType t with(nolock) on t.GovernmentTypeID = r.OOSPublisherID 
INNER JOIN MDRFQStatus S ON S.MDRFQStatusID = R.MDRFQStatusID
INNER JOIN [LinkSupplierRFQ] L ON L.RFQID = R.RFQID
WHERE L.Awarded = 1 
--group by t.Name,s.Name
--order by t.Name


GO
