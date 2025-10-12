USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterIndustryClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/06
-- Description:	Selects the details for the specified MasterIndustryClassification
-- Usage:		EXEC [dbo].[GetMasterIndustryClassificationDetails] 1
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterIndustryClassificationDetails]
    @MasterIndustryClassificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
            A.[MasterIndustryClassificationID]
           ,A.[MasterSupplierIdentificationID]
           ,A.[MDIndustryClassificationID]
		   ,B.[Name] [IndustryClassification]
           ,A.[PercentageRanking]
           ,A.[CoreIndustryIndicator]
           ,A.[CreatedUserID]
           ,A.[CreatedDate]
           ,A.[EditUserID]
           ,A.[EditDate]
    FROM
        [dbo].[MasterIndustryClassification] A WITH (NOLOCK)
		INNER JOIN [dbo].[MDIndustryClassification] B WITH (NOLOCK) ON [B].[IndustryClassificationID] = [A].[MDIndustryClassificationID]
    WHERE
        A.[MasterIndustryClassificationID] = @MasterIndustryClassificationID;
END
GO
