USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDSupplierRFQStatus]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified MDSupplierRFQStatus
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDSupplierRFQStatus]
(
    @MDSupplierRFQStatusID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDSupplierRFQStatus
    WHERE
        MDSupplierRFQStatusID = @MDSupplierRFQStatusID
        

END
GO
