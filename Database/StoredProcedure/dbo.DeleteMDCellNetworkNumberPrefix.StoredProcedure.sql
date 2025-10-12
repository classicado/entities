USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDCellNetworkNumberPrefix]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDCellNetworkNumberPrefix
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDCellNetworkNumberPrefix]
    @NumberPrefixID int
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM [dbo].[MDCellNetworkNumberPrefix]
    WHERE
        [NumberPrefixID] = @NumberPrefixID;
END

GO
