USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDBanks]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDBanks
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDBanks]
(
    @BankID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDBanks
    WHERE
        BankID = @BankID
        

END

GO
