USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUserHasSuppliers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Checks if the user has any suppliers linked to them and how many
-- =============================================
CREATE PROCEDURE [dbo].[CheckUserHasSuppliers]
(
    @UserID int,
    @UserHasActiveRequests bit Output,
	@UserHasMasterRecords bit Output,
	@ActiveRequestCount int Output,
	@ActiveMasterCount int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @UserHasActiveRequests = 0;
	SET @UserHasMasterRecords = 0;
	SET @ActiveRequestCount = 0;
	SET @ActiveMasterCount = 0;

	--Chech for active request records
	SELECT 
		@ActiveRequestCount = Count(LRSU.RequestSupplierIdentificationID)
	FROM LinkRequestSupplierUser LRSU WITH(NOLOCK)
	JOIN LinkRequestSupplier LRS WITH(NOLOCK) ON LRS.RequestSupplierIdentificationID = LRSU.RequestSupplierIdentificationID
	JOIN Request R WITH(NOLOCK) ON R.RequestID = LRS.RequestID AND R.RequestStateID <> 5
	WHERE UserID = @UserID

	IF(@ActiveRequestCount > 0)
		SET @UserHasActiveRequests = 1;

	SELECT 
		@ActiveMasterCount = COUNT(DISTINCT MSI.MasterSupplierIdentificationID)
	FROM LinkMasterSupplierUser LMSU
	INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = LMSU.MasterSupplierIdentificationID
	INNER JOIN MDSupplierState S ON S.SupplierStateID = MSI.SupplierStateID
	WHERE LMSU.UserID = @UserID AND S.EventCode = 'STATE_INUSE' AND MSI.IsActive = 1

	IF(@ActiveMasterCount > 0)
		SET @UserHasMasterRecords = 1;

END
GO
