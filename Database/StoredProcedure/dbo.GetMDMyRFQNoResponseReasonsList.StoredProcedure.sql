USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDMyRFQNoResponseReasonsList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all MDRFQStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDMyRFQNoResponseReasonsList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [ReasonID]
        ,[Reason]
    FROM
        [dbo].[MDMyRFQNoResponseReason] WITH (NOLOCK)
END

GO
