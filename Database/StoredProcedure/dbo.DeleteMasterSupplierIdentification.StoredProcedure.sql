USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterSupplierIdentification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MasterSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterSupplierIdentification]
    (
     @MasterSupplierIdentificationID INT
    
    )
AS
    BEGIN
        SET NOCOUNT ON;

        DELETE FROM
            [dbo].[MasterSupplierIdentification]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
    END
GO
