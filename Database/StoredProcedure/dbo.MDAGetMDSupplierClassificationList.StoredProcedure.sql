USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MDAGetMDSupplierClassificationList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-06
-- Description:	Get All Supplier Classifications
-- =============================================
CREATE PROCEDURE [dbo].[MDAGetMDSupplierClassificationList] 
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[MDSupplierClassification] WITH(NOLOCK)
	WHERE (Code = '05' 
	OR Code = '06')
	AND IsActive = 1
END

GO
