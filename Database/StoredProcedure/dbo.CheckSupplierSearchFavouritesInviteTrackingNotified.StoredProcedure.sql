USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckSupplierSearchFavouritesInviteTrackingNotified]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[CheckSupplierSearchFavouritesInviteTrackingNotified]
(
	@ToMasterSupplierIdentificationID Int,
	@TenderReferenceNumber Varchar(50),
	@ConfigBuild Varchar(50),
	@CommsSent Bit output
)
AS
BEGIN
	SET NOCOUNT ON;

    SET @CommsSent = 0
	declare @SUB_CONTRACTOR_INVITE_DELAY_HOURS int
	set @SUB_CONTRACTOR_INVITE_DELAY_HOURS = (select top 1 CAST([Value] as int) from SystemConfiguration where [key] = 'SUB_CONTRACTOR_INVITE_DELAY_HOURS' and ConfigBuild = @ConfigBuild)


	if exists (select 1
				from [dbo].[SupplierSearchFavouritesInviteTracking]
				where ToMasterSupplierIdentificationID = @ToMasterSupplierIdentificationID
				and TenderReferenceNumber = @TenderReferenceNumber
				and DATEADD(hour, @SUB_CONTRACTOR_INVITE_DELAY_HOURS, LastSendDate) > getdate()
	)
	begin
		set @CommsSent = 1
	end
END

GO
