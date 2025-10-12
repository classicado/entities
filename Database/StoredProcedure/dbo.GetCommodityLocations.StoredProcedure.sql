USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityLocations]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityLocationGroups] 1, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityLocations]
    (
     @RequestCommodityID INT
    ,@MasterCommodityID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
	
        IF @RequestCommodityID = 0 AND @MasterCommodityID > 0
			BEGIN
				SELECT 
					CAST(0 AS Bigint) RequestCommodityLocationID,
					cl.MasterCommodityLocationID,
					cl.DistrictID,
					cl.WardID
				FROM MasterCommodityLocation cl WITH (NOLOCK)
				JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = @MasterCommodityID				
			END
		ELSE
			BEGIN
				SELECT 
					cl.RequestCommodityLocationID,
					CAST(0 AS Bigint) MasterCommodityLocationID,
					cl.DistrictID,
					cl.WardID
				FROM RequestCommodityLocation cl WITH (NOLOCK)
				JOIN RequestCommodity c WITH (NOLOCK) ON c.RequestCommodityID = cl.RequestCommodityID AND c.RequestCommodityID = @RequestCommodityID				
			END
    END

GO
