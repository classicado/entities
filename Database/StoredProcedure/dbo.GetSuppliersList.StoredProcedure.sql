USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSuppliersList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-03-04
-- Description:	Get All Suppliers
-- Usage:		EXEC dbo.[GetSuppliersList] @StartDate = '2020-01-23' , @EndDate = '2022-01-23'
-- =============================================
CREATE PROCEDURE [dbo].[GetSuppliersList] 
	@StartDate DateTime,
	@EndDate DateTime = null
AS
BEGIN
    SET NOCOUNT ON;
	 
	 SET @EndDate = ISNULL( @EndDate, @StartDate)
	 SET @EndDate= (@EndDate+1)
	 Select SupplierNumber
	 from MasterSupplierIdentification msi 
	 where msi.EditDate > @StartDate and msi.EditDate < @EndDate 
END

GO
