USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDEthnicGroupDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDEthnicGroup
-- =============================================
CREATE PROCEDURE [dbo].[GetMDEthnicGroupDetails] 
	@EthnicGroupID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [EthnicGroupID]
           ,[Name]
           ,[Code]
           ,[IsActive]
		 ,[EventCode]
		 ,[IsDesignatedBBBEEGroup]
        FROM
            [dbo].[MDEthnicGroup] WITH (NOLOCK)
        WHERE
            [EthnicGroupID] = @EthnicGroupID
		ORDER BY Name;
    END



GO
