USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[fn_BusinessDaysElapsed]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[fn_BusinessDaysElapsed] (@FromDate DATETIME)
    RETURNS INT
AS
BEGIN
	DECLARE @Count INT;

	SET @Count =  DATEDIFF(dd, @FromDate, GETDATE()) - (DATEDIFF(wk, @FromDate, GETDATE()) * 2) - 
			CASE WHEN DATEPART(dw, @FromDate) = 1 THEN 1 ELSE 0 END + 
			CASE WHEN DATEPART(dw, GETDATE()) = 1 THEN 1 ELSE 0 END ;
	RETURN @Count;
END
GO
