USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SetRequestOwnersAsRemoved]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-08
-- Description:	Get Request Action workflow validation
-- Usage: EXEC [dbo].[GetRequestActionWorkflowValidation] 2
-- =============================================
CREATE PROCEDURE [dbo].[SetRequestOwnersAsRemoved]
	@RequestSupplierIdentificationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	UPDATE ro
	SET [DirectorStatusID] = (SELECT [DirectorStatusID] FROM [dbo].[MDDirectorStatus] WITH(NOLOCK) WHERE [Name] = 'Removed') -- Removed
	FROM [dbo].[RequestOwnership] ro WITH(NOLOCK)
	INNER JOIN [dbo].[LinkRequestSupplierOwnership] lrso ON lrso.[RequestOwnershipID] = ro.[RequestOwnershipID] 
															AND lrso.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
END
GO
