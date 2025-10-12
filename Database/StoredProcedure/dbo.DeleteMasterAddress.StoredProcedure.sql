USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterAddress]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterAddress]
(
    @MasterAddressID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MasterAddress
    WHERE
        MasterAddressID = @MasterAddressID
        

END

GO
