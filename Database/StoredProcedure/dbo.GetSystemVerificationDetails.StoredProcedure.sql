USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemVerificationDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestVerification
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemVerificationDetails]
    @SystemVerificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
		 [SystemVerificationID]
		,[Name]
    FROM
        [dbo].[SystemVerification] WITH ( NOLOCK )
    WHERE
        [SystemVerificationID] = @SystemVerificationID;
END

GO
