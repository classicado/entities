USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified RFQ
-- =============================================
CREATE   PROCEDURE [dbo].[GetRFQDetails]
(
    @RFQID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RFQID],
        [OOSPublisherID],
        [OOsRFQCode],
        [CSDRFQCode],
        [Title],
        [RFQDistributorUserID],
        [GeneralInformation],
        [StartDate],
        [ClosingDate],
		[ValidityDate],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted],
		[ResendInvitationLastDateTime],
		[ResendInvitationCounter],
		[DateForClarification],
        (select count(*) from LinkSupplierRFQ f where f.RFQID = RFQID) as 'InvitedSuppliersCount',
		[MDRFQStatusID],
	 
		[MaximumScore]
	FROM
        [RFQ]
	WHERE
		RFQID = @RFQID
        
END
GO
