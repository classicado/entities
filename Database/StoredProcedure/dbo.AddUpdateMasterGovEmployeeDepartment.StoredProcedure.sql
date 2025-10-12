USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterGovEmployeeDepartment]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 2015-05-29
-- Description:		Inserts or updates a MasterGovEmployeeDepartment
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterGovEmployeeDepartment]
    @MasterSupplierFlagID INT
   ,@Department VARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;

	--Check if record exists
	IF NOT EXISTS(SELECT 1 FROM [dbo].[MasterGovEmployeeDepartment] WITH (NOLOCK) WHERE [MasterSupplierFlagID] = @MasterSupplierFlagID AND [Department] = @Department)
    BEGIN
        INSERT  INTO [dbo].[MasterGovEmployeeDepartment]
			([MasterSupplierFlagID]
			,[Department])
        VALUES
			(@MasterSupplierFlagID
			,@Department)
    END
END
GO
