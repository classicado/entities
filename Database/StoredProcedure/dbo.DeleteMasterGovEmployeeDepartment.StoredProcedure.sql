USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterGovEmployeeDepartment]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Delete the MasterGovEmployeeDepartment linked to a MasterSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterGovEmployeeDepartment]
    @MasterSupplierFlagID INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [dbo].[MasterGovEmployeeDepartment]
    WHERE
        [MasterSupplierFlagID] = @MasterSupplierFlagID;
END
GO
