USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBusinessStatus]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get the Business Status Data
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBusinessStatus]
	 @BusinessStatusID INT
	,@Code VARCHAR(10) = ''
AS
BEGIN
    SET NOCOUNT ON;

		SELECT
			 [BusinessStatusID]
			,[Name]
			,[Code]
			,[IsActive]
			,[EffectiveDate]
		FROM [dbo].[MDBusinessStatus] WITH (NOLOCK)
		WHERE
			((@BusinessStatusID > 0 AND [BusinessStatusID] =  @BusinessStatusID)
			OR
			(@BusinessStatusID = 0 AND [Code] =  @Code))
			ORDER BY NAME;
END

GO
