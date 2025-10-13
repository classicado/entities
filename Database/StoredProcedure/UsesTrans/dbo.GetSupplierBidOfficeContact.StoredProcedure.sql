USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierBidOfficeContact]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Nhlamulo Shingange
-- Create date: 12/11/2021
-- Description:	
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[GetSupplierBidOfficeContact]
    @SupplierNumber varchar(200)
 AS 
 BEGIN
	SET NOCOUNT ON;

	begin transaction

  select 
  ROW_NUMBER() over(order by MC.EmailAddress) as rowNumber,
  MC.EmailAddress,
  MC.[Name],MC.Surname, MC.MasterContactID,
  (select top 1 UserID from ContactDetails where Email = MC.EmailAddress) as UserID
 -- into #Email
  from LinkMasterContactType lmc
  inner join 
  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
  inner join 
  LinkMasterSupplierContact L on L.MasterContactID = MC.MasterContactID
  inner join 
  MasterSupplierIdentification F on F.MasterSupplierIdentificationID = L.MasterSupplierID
  inner join
  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
  where TP.EventCode = 'TYPE_BID_OFFICE' and F.SupplierNumber = @SupplierNumber
  order by MC.EmailAddress

  commit transaction
END	 
GO
