USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipExists]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Nico Hougaard
-- Create date: 2015-07-13
-- Description:	Check if Owenrship allready Exists
-- =============================================
CREATE PROCEDURE [dbo].[GetOwnershipExists]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
	,@RequestOwnerhipID INT
	,@MasterOwnershipID INT
AS
BEGIN
	SET NOCOUNT ON;

	IF EXISTS ( SELECT 
					1 
				FROM [dbo].[RequestSupplierIdentification] A WITH(NOLOCK)
				INNER JOIN [dbo].[LinkRequestSupplier] B  WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
				INNER JOIN [dbo].[Request] C  WITH(NOLOCK) ON C.[RequestID] = B.[RequestID] AND C.[RequestStateID] <> 5 --Closed
				INNER JOIN [dbo].[RequestDetail] D  WITH(NOLOCK) ON D.[RequestID] = C.[RequestID]
				INNER JOIN [dbo].[LinkRequestOwnership] E  WITH(NOLOCK) ON E.[RequestDetailID] = D.[RequestDetailID] AND E.[RequestOwnershipID] <> @RequestOwnerhipID
				INNER JOIN [dbo].[RequestOwnership] F  WITH(NOLOCK) ON F.[RequestOwnershipID] = E.[RequestOwnershipID]
				WHERE A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
				UNION
				SELECT 
					1 
				FROM [dbo].[MasterSupplierIdentification] A  WITH(NOLOCK)
				INNER JOIN [dbo].LinkMasterSupplierOwnership B  WITH(NOLOCK) ON B.MasterSupplierID = A.MasterSupplierIdentificationID
				INNER JOIN [dbo].MasterOwnership C  WITH(NOLOCK) ON C.MasterOwnershipID = B.MasterOwnershipID
															AND C.MasterOwnershipID <> @MasterOwnershipID
				WHERE 
					A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
				)
		SELECT 'TRUE' [IsActive];
	ELSE
		SELECT 'FALSE' [IsActive];
	END


GO
