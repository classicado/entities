USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentTypeListSupplierSubClassificationID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get MDGovernmentTypes based on SupplierSubClassificationID
-- Usage:		EXEC [dbo].[GetMDGovernmentTypeListSupplierSubClassificationID] 1, 12
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentTypeListSupplierSubClassificationID]
	 @SupplierSubClassificationID INT
	,@RoleID INT
	,@GovernmentTypeIDCurrent Int
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @SupplierClassificationID Int

	SET @SupplierClassificationID = (SELECT TOP 1 C.SupplierClassificationID
									FROM
										MDSupplierSubClassification SC
										INNER JOIN LinkIndicator LI
											ON Li.SupplierSubClassificationID = SC.SupplierSubClassificationID
										INNER JOIN MDSupplierClassification C
											ON C.SupplierClassificationID = LI.SupplierClassificationID
									WHERE
										SC.SupplierSubClassificationID = @SupplierSubClassificationID)

   SELECT 
		B.[GovernmentTypeID]
	   ,B.[Name]
	   ,ISNULL(B.[OoSIDNumber], '') AS [OoSIDNumber]
	FROM [dbo].[LinkIndicator] A  WITH (NOLOCK)
	INNER JOIN [dbo].[LinkRole] C WITH (NOLOCK) ON C.[LinkIndicatorID] = A.[LinkIndicatorID]
												   AND C.[RoleID] = @RoleID
	INNER JOIN [dbo].[MDGovernmentType] B  WITH (NOLOCK) ON B.[GovernmentTypeID] = A.[GovernmentTypeID]
											AND B.[IsActive] = 1
											AND B.[EffectiveDate] < GETDATE()
	WHERE 
		A.[SupplierSubClassificationID] = @SupplierSubClassificationID
		AND
		(
			(
				(@SupplierClassificationID = 5 OR @SupplierClassificationID = 6)
				AND
				B.[GovernmentTypeID] NOT IN (
					SELECT DISTINCT
							[GovernmentTypeID]
					FROM
						MasterSupplierDetail D
						INNER JOIN MasterSupplierIdentification SI
							ON SI.MasterSupplierIdentificationID = D.MasterSupplierIdentificationID
					WHERE
						SI.IsActive = 1			
				)
			)
			OR
			(@SupplierClassificationID <> 5 AND @SupplierClassificationID <> 6)
			OR
			B.[GovernmentTypeID] = @GovernmentTypeIDCurrent
		)
	ORDER BY 
		B.[Name]

		OPTION(RECOMPILE)
END
GO
