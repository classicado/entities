USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQRejectionReasonList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Selects a list of all Supplier Restricting Reason List
-- =============================================
CREATE PROCEDURE [dbo].[GetRFQRejectionReasonList]
AS
BEGIN
    SET NOCOUNT ON;
	SELECT
         [MDRFQCancellationReasonID] as [MDRFQRejectionReasonID]
        ,[Name] as [Reason]
    FROM
        [dbo].[MDRFQCancellationReasons] WITH (NOLOCK)

END
GO
