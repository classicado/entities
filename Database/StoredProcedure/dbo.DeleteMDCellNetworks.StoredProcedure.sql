USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDCellNetworks]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDCellNetworks
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDCellNetworks]
    @NetworkID INT
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM [dbo].[MDCellNetworks]
    WHERE
        [NetworkID] = @NetworkID;
END

GO
