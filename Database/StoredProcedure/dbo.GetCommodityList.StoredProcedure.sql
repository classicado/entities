USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityList] 126240, 32312
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityList]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
AS
    BEGIN
                SET NOCOUNT ON;
				SET Transaction Isolation Level Read Uncommitted;

		DECLARE @Comodities TABLE (
			 [CommodityID] INT NOT NULL
			,[RequestCommodityID] INT NOT NULL
			,[MasterCommodityID] INT NOT NULL
			,[SupplierIdentificationID] INT NOT NULL
			,[IsActive] BIT NOT NULL
			,[RequestState] VARCHAR(50) NOT NULL
			,[Name] VARCHAR(100) NULL
			,[Description] VARCHAR(MAX) NULL
			,[CanDelete] BIT NOT NULL
			,[RequestID] INT NOT NULL
			,[CreatedUserID] INT NOT NULL
			,[CreatedDate] DATETIME	NOT NULL
			,[EditUserID] INT NOT NULL
			,[EditDate] DATETIME NOT NULL
			,[NationWide] BIT NOT NULL
			,[ProvinceWide] BIT NOT NULL
			,[ProvinceCount] INT NOT NULL
			,[LocationCount] INT NOT NULL);

		INSERT INTO @Comodities
			([CommodityID]
			,[RequestCommodityID]
			,[MasterCommodityID]
			,[SupplierIdentificationID]
			,[IsActive]
			,[RequestState]
			,[Name]
			,[Description]
			,[CanDelete]
			,[RequestID]
			,[CreatedUserID]
			,[CreatedDate]
			,[EditUserID]
			,[EditDate]
			,[NationWide]
			,[ProvinceWide]
			,[ProvinceCount]
			,[LocationCount])
        SELECT
            rc.[RequestCommodityID] [CommodityID]
           ,rc.[RequestCommodityID]
           ,ISNULL(rc.[MasterCommodityID], 0) [MasterCommodityID]
           ,lrs.[RequestSupplierIdentificationID] [SupplierIdentificationID]
           ,rc.[IsActive]
           ,mdrs.[Name] [RequestState]
           ,rc.[Name]
           ,rc.[Description]
           ,iif(r.[RequestStateID] = 1, CAST(1 AS BIT),CAST(0 AS BIT) ) [CanDelete]
           ,rd.[RequestID]
           ,rd.[CreatedUserID]
           ,rd.[CreatedDate]
           ,rd.[EditUserID]
           ,rd.[EditDate]
           ,rc.[NationWide]
           ,rc.[ProvinceWide]
           ,(SELECT
                COUNT([ProvinceID])
             FROM
                dbo.[RequestCommodityProvince] WITH(NOLOCK)
             WHERE
                [RequestCommodityID] = rc.[RequestCommodityID]
            ) [ProvinceCount]
           ,(SELECT
                COUNT([WardID])
             FROM
                dbo.[RequestCommodityLocation] WITH(NOLOCK)
             WHERE
                [RequestCommodityID] = rc.[RequestCommodityID]
            ) [LocationCount]
        FROM [dbo].[RequestCommodity] rc WITH (NOLOCK)
        JOIN [dbo].[LinkRequestCommodity] lrc WITH (NOLOCK) ON lrc.[RequestCommodityID] = rc.[RequestCommodityID]
        JOIN [dbo].[RequestDetail] rd WITH (NOLOCK) ON rd.[RequestDetailID] = lrc.[RequestDetailID]
        JOIN [dbo].[LinkRequestSupplier] lrs WITH (NOLOCK) ON lrs.[RequestID] = rd.[RequestID]
                                                      AND (lrs.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)
        JOIN [dbo].[Request] r WITH (NOLOCK) ON r.[RequestID] = lrs.[RequestID] 
										AND r.[RequestStateID] <> 5
        JOIN [dbo].[MDRequestState] mdrs WITH (NOLOCK) ON mdrs.[RequestStateID] = rd.[RequestStateID];
		        
		INSERT INTO @Comodities
			([CommodityID]
			,[RequestCommodityID]
			,[MasterCommodityID]
			,[SupplierIdentificationID]
			,[IsActive]
			,[RequestState]
			,[Name]
			,[Description]
			,[CanDelete]
			,[RequestID]
			,[CreatedUserID]
			,[CreatedDate]
			,[EditUserID]
			,[EditDate]
			,[NationWide]
			,[ProvinceWide]
			,[ProvinceCount]
			,[LocationCount])
        SELECT
            mc.[MasterCommodityID] [CommodityID]
           ,0 [RequestCommodityID]
           ,mc.[MasterCommodityID]
           ,lmsc.[MasterSupplierIdentificationID] [SupplierIdentificationID]
           ,mc.[IsActive]
           ,iif(mc.[IsActive] = 1, 'Active', 'InActive' ) [RequestState]
           ,mc.[Name]
           ,mc.[Description]
           ,CAST(0 AS BIT) [CanDelete]
           ,0 [RequestID]
           ,mc.[CreatedUserID]
           ,mc.[CreatedDate]
           ,mc.[EditUserID]
           ,mc.[EditDate]
           ,mc.[NationWide]
           ,mc.[ProvinceWide]
           ,(SELECT
                COUNT([ProvinceID])
             FROM
                dbo.[MasterCommodityProvince] WITH(NOLOCK)
             WHERE
                [MasterCommodityID] = mc.[MasterCommodityID]
            ) [ProvinceCount]
           ,(SELECT
                COUNT([WardID])
             FROM
                [dbo].[MasterCommodityLocation] WITH(NOLOCK)
             WHERE
                [MasterCommodityID] = mc.[MasterCommodityID]
            ) [LocationCount]
        FROM [dbo].[MasterCommodity] mc WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterSupplierCommodity] lmsc WITH (NOLOCK) ON lmsc.[MasterCommodityID] = mc.[MasterCommodityID]
                                                              AND (lmsc.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
		WHERE mc.[MasterCommodityID] NOT IN (SELECT [MasterCommodityID] FROM @Comodities);

		SELECT 
			 [CommodityID]
			,[RequestCommodityID]
			,[MasterCommodityID]
			,[SupplierIdentificationID]
			,[IsActive]
			,[RequestState]
			,[Name]
			,[Description]
			,[CanDelete]
			,[RequestID]
			,[CreatedUserID]
			,[CreatedDate]
			,[EditUserID]
			,[EditDate]
			,[NationWide]
			,[ProvinceWide]
			,[ProvinceCount]
			,[LocationCount]
		FROM @Comodities
		ORDER BY
           [CommodityID] DESC ;
    END

GO
