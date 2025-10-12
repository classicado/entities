USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDSupplierState]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDSupplierState
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDSupplierState]
(
    @SupplierStateID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDSupplierState
    WHERE
        SupplierStateID = @SupplierStateID
        

END
GO
