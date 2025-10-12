USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierStateDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSupplierState
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierStateDetails]
(
    @SupplierStateID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [SupplierStateID],
        [Name],
        [Code],
        [EventCode],
        [IsActive],
        [EffectiveDate]
        
	FROM
        [MDSupplierState] WITH(NOLOCK)
	WHERE
		SupplierStateID = @SupplierStateID
        
END
GO
