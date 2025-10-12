USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetBBBEEbyBlackOwned]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number of BBBEE suppliers that are black owned 
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetBBBEEbyBlackOwned]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT 
	BlackOwned ,
	COUNT(IsActive) AS 'Numbers' 
FROM 
	vMOBSupplierBBBEEProvince 
GROUP BY 
	BlackOwned
END
GO
