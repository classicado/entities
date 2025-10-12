USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetBBBEEbyStatusLevel]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number of BBBEE suppliers by their status level
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetBBBEEbyStatusLevel]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT 
	VSBBBEEP.StatusLevel ,
	COUNT(IsActive) AS 'Numbers' 
FROM 
	vMOBSupplierBBBEEProvince VSBBBEEP

WHERE 
	VSBBBEEP.StatusLevel IS NOT NULL
GROUP BY 
	StatusLevel
END
GO
