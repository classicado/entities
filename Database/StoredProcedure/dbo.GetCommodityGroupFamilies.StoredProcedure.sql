USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityGroupFamilies]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityGroups] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityGroupFamilies]
    (
     @RequestCommodityGroupID INT
    ,@MasterCommodityGroupID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

        IF @RequestCommodityGroupID = 0 AND @MasterCommodityGroupID > 0
			BEGIN
				SELECT DISTINCT cf.CommodityFamilyID
				FROM MDCommodityFamily cf WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON cl.FamilyID = cf.CommodityFamilyID
				JOIN MDCommodity c WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID
				JOIN MasterCommodityGroupItem rcgi WITH (NOLOCK) ON rcgi.CommodityID = c.CommodityID
				JOIN MasterCommodityGroup rcg WITH (NOLOCK) ON rcg.MasterCommodityGroupID = rcgi.MasterCommodityGroupID
				WHERE rcg.MasterCommodityGroupID = @MasterCommodityGroupID
			END
		ELSE
			BEGIN
				SELECT DISTINCT cf.CommodityFamilyID
				FROM MDCommodityFamily cf WITH (NOLOCK)
				JOIN MDCommodityClass cl WITH (NOLOCK) ON cl.FamilyID = cf.CommodityFamilyID
				JOIN MDCommodity c WITH (NOLOCK) ON c.ClassID = cl.CommodityClassID
				JOIN RequestCommodityGroupItem rcgi WITH (NOLOCK) ON rcgi.CommodityID = c.CommodityID
				JOIN RequestCommodityGroup rcg WITH (NOLOCK) ON rcg.RequestCommodityGroupID = rcgi.RequestCommodityGroupID
				WHERE rcg.RequestCommodityGroupID = @RequestCommodityGroupID
			END
    END

GO
