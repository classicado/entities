USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPasswordHistoryDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified PasswordHistory
-- =============================================
CREATE PROCEDURE [dbo].[GetPasswordHistoryDetails]
(
	@PasswordHistoryID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        PasswordHistoryID,
        UserID,
        Password,
        CreateDate
        
	FROM
        PasswordHistory  WITH(NOLOCK)
	WHERE
		PasswordHistoryID = @PasswordHistoryID
END

GO
