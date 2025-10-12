USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierRFQStatusDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified MDSupplierRFQStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierRFQStatusDetails]
(
    @MDSupplierRFQStatusID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MDSupplierRFQStatusID],
        [Name],
        [IsActive],
        [Code],
        [EffectiveDate],
        [EventCode]
        
	FROM
        [MDSupplierRFQStatus]
	WHERE
		MDSupplierRFQStatusID = @MDSupplierRFQStatusID
        
END
GO
