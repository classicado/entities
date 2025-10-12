USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterAddressPOAFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified MasterAddressPOAFile
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterAddressPOAFile]
(
    @MasterAddressFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MasterAddressPOAFile
    WHERE
        MasterAddressFileID = @MasterAddressFileID
        

END
GO
