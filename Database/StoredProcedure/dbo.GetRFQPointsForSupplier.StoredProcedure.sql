USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQPointsForSupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[GetRFQPointsForSupplier]
(
    @CSDRFQCode uniqueidentifier,
    @SupplierNumber varchar(20)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        r.[RFQID],
        r.[OOSPublisherID],
        r.[OOsRFQCode],
        r.[CSDRFQCode],
         
        -- Point-based fields from RFQPoints
        rp.[RFQPointID],
        rp.[People],
        rp.[BlackPeople],
        rp.[Youth],
        rp.[BlackYouth],
        rp.[Women],
        rp.[BlackWomen],
        rp.[Disabled],
        rp.[BlackDisabled],
        rp.[MilitaryVeterans],
        rp.[BlackMilitaryVeterans],
        rp.[Cooperatives],
        rp.[BlackCooperatives],
        rp.[RuralAreasOrTownships],
        rp.[BlackRuralAreasOrTownships],
        rp.[Other],
        rp.[BlackOther],
        rp.[EME],
        rp.[QSE],
        rp.[GE],
        rp.[TotalPoints], 
        rp.[ProcurementGoal] 

    FROM
        [RFQ] r  
        LEFT JOIN RFQPoints rp ON rp.RFQID = r.RFQID 
    
    WHERE
        r.CSDRFQCode = @CSDRFQCode;
END
GO
