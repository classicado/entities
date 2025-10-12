USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CountRFQFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified RFQFile
-- =============================================
CREATE PROCEDURE [dbo].[CountRFQFile]
(
    @RFQID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	 select count(1) as 'FileCount'from [RFQFile] f where f.RFQID = @RFQID 
 
END

GO
