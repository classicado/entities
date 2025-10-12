USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkSystemVerificationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSubsetVerification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkSystemVerificationDetails]
    @SystemVerificationID INT
   ,@SystemtSubsetID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [SystemVerificationID]
        ,[SystemSubsetID]
        ,[IsRequired]
        ,[OnFailContinue]
    FROM
        [dbo].[LinkSystemSubsetVerification] WITH ( NOLOCK )
    WHERE
        [SystemVerificationID] = @SystemVerificationID AND
        [SystemSubsetID] = @SystemtSubsetID;
END

GO
