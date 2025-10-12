USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestGovEmployeeDepartments]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestGovEmployeeDepartment for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestGovEmployeeDepartments]
    @RequestSupplierFlagID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [RequestGovEmployeeDepartmentID]
        ,[Department]
    FROM
        [dbo].[RequestGovEmployeeDepartment] WITH (NOLOCK)
    WHERE
        [RequestSupplierFlagID] = @RequestSupplierFlagID;
END
GO
