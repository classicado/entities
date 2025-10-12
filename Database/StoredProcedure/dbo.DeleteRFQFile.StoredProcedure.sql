USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified RFQFile
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQFile]
(
    @RFQFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	UPDATE RFQFile SET Deleted = 1 where RFQFileID = @RFQFileID
 
END
GO
