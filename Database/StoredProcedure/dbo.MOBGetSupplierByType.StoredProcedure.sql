USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetSupplierByType]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number of suppliers by their types
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetSupplierByType]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT 
	SupplierClassificationName[SupplierClassification],
	COUNT(IsActive) AS 'Number'
FROM 
	vMOBSupplierDetail
GROUP BY 
	SupplierClassificationName
END
GO
