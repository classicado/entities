USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDBankVerificationResponse]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDBankVerificationResponse
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDBankVerificationResponse]
(
    @BankVerificationResponseID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDBankVerificationResponse
    WHERE
        BankVerificationResponseID = @BankVerificationResponseID
        

END

GO
