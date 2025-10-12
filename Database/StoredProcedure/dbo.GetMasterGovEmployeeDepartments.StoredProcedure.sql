USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterGovEmployeeDepartments]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MasterGovEmployeeDepartment for the search criteria
-- Usage:		EXEC [dbo].[GetMasterGovEmployeeDepartments] @MasterSupplierFlagID = 333961
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterGovEmployeeDepartments]
    @MasterSupplierFlagID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MasterGovEmployeeDepartmentID]
        ,[Department]
    FROM
        [dbo].[MasterGovEmployeeDepartment] WITH (NOLOCK)
    WHERE
        [MasterSupplierFlagID] = @MasterSupplierFlagID;
END
GO
