USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserSupplierLimitByUserID]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ======================================================
-- Author:		Sifikile Sokutu
-- Create date: 2016-10-13
-- Description:	Populates the LinkUserSupplierLimit table
-- Usage:		EXEC  [dbo].[LinkUserSupplierLimit]
-- =======================================================
CREATE PROCEDURE [dbo].[GetUserSupplierLimitByUserID]
(
	 @UserID INT
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
		SELECT
			 u.UserSupplierLimitID
			,u.FinalActiveSupplierLimit
			,u.FinalInactiveSupplierLimit
		FROM 
			UserSupplierLimit u  
		WHERE 
			u.UserID = @UserID
		ORDER BY u.CreatedDate DESC
END

GO
