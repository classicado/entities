USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOoSRFQStatusCount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOoSRFQStatusCount]
AS

select t.Name 'OoS',s.Name as [RFQ Status],COUNT(R.MDRFQStatusID) AS [Count of Status]   
from RFQ r with(nolock)
INNER JOIN MDGovernmentType t with(nolock) on t.GovernmentTypeID = r.OOSPublisherID 
INNER JOIN MDRFQStatus S ON S.MDRFQStatusID = R.MDRFQStatusID
group by t.Name,s.Name
--order by t.Name


GO
