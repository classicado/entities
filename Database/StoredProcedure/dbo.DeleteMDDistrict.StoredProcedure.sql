USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDDistrict]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-08-03
-- Description:	Delete the specified MDDistrict
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDDistrict]
    @DistrictID INT
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM [dbo].[MDDistrict]
    WHERE
        [DistrictID] = @DistrictID;
END

GO
