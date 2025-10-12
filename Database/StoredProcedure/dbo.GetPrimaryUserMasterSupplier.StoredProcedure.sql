USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPrimaryUserMasterSupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-08-26
-- Description:	Get Primary User of the MasterSupplier details
-- Usage:		EXEC dbo.[GetPrimaryUserMasterSupplier] 7822
-- =============================================
CREATE PROCEDURE [dbo].[GetPrimaryUserMasterSupplier]
	@MasterSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT DISTINCT
		 A.[UserID]
		,D.[Name]
		,D.[Email]
		,D.[CellphoneNumber]
		,A.[MasterSupplierIdentificationID]
	FROM [dbo].[LinkMasterSupplierUser] A
	INNER JOIN [dbo].[UserRole] C ON C.[RoleID] = A.[RoleID]
								AND C.[Name] = 'Supplier association main role'
	INNER JOIN [dbo].[User] B ON B.[UserID] = A.[UserID]
						AND B.[IsActive] = 1
						AND B.[UserID] <> 1 -- Not DC User
	INNER JOIN [dbo].[ContactDetails] D ON D.[UserID] = B.[UserID]
	WHERE 
		A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END
GO
