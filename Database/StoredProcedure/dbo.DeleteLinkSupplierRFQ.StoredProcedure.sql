USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkSupplierRFQ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified LinkSupplierRFQ
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkSupplierRFQ]
(
    @LinkSupplierRFQID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkSupplierRFQ
    WHERE
        LinkSupplierRFQID = @LinkSupplierRFQID
        

END
GO
