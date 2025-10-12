USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ResetSupplierSearchTracking]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[ResetSupplierSearchTracking]
(
	@ForceReset bit = 0  
)
AS
BEGIN
	SET NOCOUNT ON;

	 IF @ForceReset = 1 
	 	BEGIN
	 		TRUNCATE TABLE SupplierSearchTracking  
	 	END
	 ELSE IF  (MONTH(GETDATE()) = 1 AND DAY(GETDATE()) = 1) OR (MONTH(GETDATE()) = 6 AND DAY(GETDATE()) = 1)
	 	BEGIN
	 		TRUNCATE TABLE SupplierSearchTracking  
	 	END
END
GO
