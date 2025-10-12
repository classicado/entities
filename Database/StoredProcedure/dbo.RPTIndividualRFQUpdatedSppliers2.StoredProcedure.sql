USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTIndividualRFQUpdatedSppliers2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTIndividualRFQ] 3227, 265, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTIndividualRFQ] @RFQID = 1313 
-- =============================================
-- [dbo].[RPTIndividualRFQUpdatedSppliers2]

CREATE   PROCEDURE [dbo].[RPTIndividualRFQUpdatedSppliers2]
	--@RFQID  INT = NULL
	@RFQ_Number varchar(50) =NULL
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number AND Deleted = 0)  -- Newly implimented varibale.....
	 
	SELECT
        l.[EditUserID],
        l.[EditDate],
        ct.Email as EditedBY,
		msi.SupplierNumber,
		msd.TradingName,
		msd.LegalName,
		Case when l.MDRFQIncludeSupplierMotivationID = im.MDRFQIncludeSupplierMotivationID Then 'Added - ' + im.Name 
		     When l.MDRFQRemoveSupplierMotivationID = rm.MDRFQRemoveSupplierMotivationID Then 'Removed - ' + rm.Name
			 When l.MDRFQIncludeSupplierMotivationID is null Then 'No Motivation Provided.'
			 When l.MDRFQRemoveSupplierMotivationID is null Then 'No Motivation Provided.'
		END as Motiviation
	FROM
        [LinkSupplierRFQ] l 
		INNER JOIN MDSupplierRFQStatus s on s.MDSupplierRFQStatusID = l.MDSupplierRFQStatusID 
		INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = l.MasterSupplierIdentificationID
		INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		LEFT JOIN MDMyRFQNoResponseReason r on r.ReasonID = l.ReasonForNoResponseID
	    inner join ContactDetails c on c.UserID = l.EditUserID
		LEFT JOIN MDRFQIncludeSupplierMotivation im on l.MDRFQIncludeSupplierMotivationID = im.MDRFQIncludeSupplierMotivationID
		LEFT JOIN MDRFQRemoveSupplierMotivation rm on l.MDRFQRemoveSupplierMotivationID = rm.MDRFQRemoveSupplierMotivationID
		inner join ContactDetails ct on ct.UserID = l.EditUserID 
	 WHERE
		l.RFQID = @RFQID
		AND L.Deleted =0
		AND (l.Handpicked = 1 OR Handpicked = 0 OR l.UnInvited = 1)
		ORDER BY l.[EditDate]
	  
END
GO
