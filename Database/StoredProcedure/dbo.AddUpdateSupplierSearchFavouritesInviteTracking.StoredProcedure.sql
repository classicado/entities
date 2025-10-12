USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchFavouritesInviteTracking]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchFavouritesInviteTracking]
(
	@SupplierSearchFavouritesInviteTrackingID Uniqueidentifier,
	@FromMasterSupplierIdentificationID Int,
	@ToMasterSupplierIdentificationID Int,
	@ToMasterContactID Int,
	@FromMasterContactID Int,
	@TenderReferenceNumber varchar(50),
	@LastSendDate DateTime,
	@SupplierSearchFavouritesInviteTrackingIDOut Uniqueidentifier output
)
AS
BEGIN
	SET NOCOUNT ON;

    if not exists (
		select 1
		from SupplierSearchFavouritesInviteTracking
		where FromMasterSupplierIdentificationID = @FromMasterSupplierIdentificationID
		and ToMasterSupplierIdentificationID = @ToMasterSupplierIdentificationID
		and ToMasterContactID = @ToMasterContactID
		and FromMasterContactID = @FromMasterContactID
		and TenderReferenceNumber = @TenderReferenceNumber
	)
	begin
		set @SupplierSearchFavouritesInviteTrackingID = newID()

		INSERT INTO [dbo].[SupplierSearchFavouritesInviteTracking]
			   ([SupplierSearchFavouritesInviteTrackingID]
			   ,[FromMasterSupplierIdentificationID]
			   ,[ToMasterSupplierIdentificationID]
			   ,[ToMasterContactID]
			   ,[FromMasterContactID]
			   ,[TenderReferenceNumber]
			   ,[LastSendDate])
		 VALUES
			   (@SupplierSearchFavouritesInviteTrackingID
			   ,@FromMasterSupplierIdentificationID
			   ,@ToMasterSupplierIdentificationID
			   ,@ToMasterContactID
			   ,@FromMasterContactID
			   ,@TenderReferenceNumber
			   ,@LastSendDate)

		set @SupplierSearchFavouritesInviteTrackingIDOut = @SupplierSearchFavouritesInviteTrackingID
	end else
	begin
		update SupplierSearchFavouritesInviteTracking
			set [LastSendDate] = [LastSendDate]
		where
			FromMasterSupplierIdentificationID = @FromMasterSupplierIdentificationID
			and ToMasterSupplierIdentificationID = @ToMasterSupplierIdentificationID
			and ToMasterContactID = @ToMasterContactID
			and FromMasterContactID = @FromMasterContactID
			and TenderReferenceNumber = @TenderReferenceNumber
	end
END

GO
