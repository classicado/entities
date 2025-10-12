USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetSuppliersByProvince]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number of suppliers by Province
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetSuppliersByProvince]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT
	ProvinceID,
	ProvinceName AS 'Province', 
	Count(IsActive) AS 'Suppliers'
FROM 
	vMOBSupplierAddress
WHERE 
	dbo.vMOBSupplierAddress.MasterAddressID IS NOT NULL
GROUP BY 
	ProvinceID, ProvinceName
END

GO
