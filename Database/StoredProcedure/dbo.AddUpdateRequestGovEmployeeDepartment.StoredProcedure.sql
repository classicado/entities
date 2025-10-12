USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestGovEmployeeDepartment]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 2015-05-29
-- Description:		Inserts or updates a RequestGovEmployeeDepartment
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestGovEmployeeDepartment]
    @RequestSupplierFlagID INT
   ,@Department VARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;

	--Check if record exists
	IF NOT EXISTS (SELECT 1 FROM [dbo].[RequestGovEmployeeDepartment] WITH(NOLOCK) WHERE [RequestSupplierFlagID] = @RequestSupplierFlagID AND [Department] = @Department)
        BEGIN
            INSERT  INTO [dbo].[RequestGovEmployeeDepartment]
                    ([RequestSupplierFlagID]
                    ,[Department])
            VALUES
                    (@RequestSupplierFlagID
                    ,@Department);
        END
END
GO
