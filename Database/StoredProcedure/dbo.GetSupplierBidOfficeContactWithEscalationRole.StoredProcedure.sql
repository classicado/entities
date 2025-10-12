USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierBidOfficeContactWithEscalationRole]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Nhlamulo Shingange
-- Create date: 12/11/2021
-- Description:	
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[GetSupplierBidOfficeContactWithEscalationRole]
    @OOSPublisherID int
 AS 
 BEGIN
	SET NOCOUNT ON;

	begin transaction

  select distinct
  MC.EmailAddress,
  MC.[Name],MC.Surname,
  (select top 1 UserID from ContactDetails where Email = MC.EmailAddress) as UserID
 -- into #Email
  from LinkMasterContactType lmc
  inner join 
  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
  inner join
  [dbo].[ContactDetails] CD on CD.Email = MC.EmailAddress
  inner join
  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
  inner join 
  [dbo].[LinkOrganOfStateUser]  OOS on OOS.UserID =  CD.UserID
  inner join 
  [dbo].[MDGovernmentType] t on t.GovernmentTypeID = OOS.OrganOfStateID
  inner join
  [dbo].[LinkUserRole] ur on ur.UserID = OOS.UserID

  where TP.EventCode = 'TYPE_BID_OFFICE' and ur.RoleID = 29 and t.GovernmentTypeID = @OOSPublisherID
  order by MC.EmailAddress

  commit transaction
END	 
GO
