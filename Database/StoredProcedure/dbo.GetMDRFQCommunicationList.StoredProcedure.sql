USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRFQCommunicationList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Abram Mmako
-- Create date:
-- Description: Selects a list of all MDRFQStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRFQCommunicationList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDRFQCommunicationId]
        ,[Name]
    FROM
        [dbo].[MDRFQCommunication] WITH (NOLOCK)
END
GO
