USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestGovEmployeeDepartment]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Delete the RequestGovEmployeeDepartment linked to a RequestSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestGovEmployeeDepartment]
	@RequestSupplierFlagID INT
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[RequestGovEmployeeDepartment]
    WHERE
        [RequestSupplierFlagID] = @RequestSupplierFlagID;
END
GO
