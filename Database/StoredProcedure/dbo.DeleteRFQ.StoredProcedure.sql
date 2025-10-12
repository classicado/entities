USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified RFQ
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQ]
(
    @RFQID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM RFQ
    WHERE
        RFQID = @RFQID
        

END
GO
