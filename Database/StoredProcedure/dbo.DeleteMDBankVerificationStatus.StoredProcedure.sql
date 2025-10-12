USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDBankVerificationStatus]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDBankVerificationStatus
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDBankVerificationStatus]
(
    @BankVerificationStatusID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDBankVerificationStatus
    WHERE
        BankVerificationStatusID = @BankVerificationStatusID
        

END

GO
