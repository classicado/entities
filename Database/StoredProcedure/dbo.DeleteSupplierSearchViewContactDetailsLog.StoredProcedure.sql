USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierSearchViewContactDetailsLog]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified SupplierSearchViewContactDetailsLog
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSupplierSearchViewContactDetailsLog]
(
    @SupplierSearchViewContactDetailsLogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM SupplierSearchViewContactDetailsLog
    WHERE
        SupplierSearchViewContactDetailsLogID = @SupplierSearchViewContactDetailsLogID
        

END
GO
