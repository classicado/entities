USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAddressExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015-07-15
-- Description:	Check if address suburb allready Exists
-- =============================================
CREATE PROCEDURE [dbo].[GetAddressExists]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@SuburbID INT
   ,@RequestAddressID INT
   ,@MasterAddressID INT
   ,@AddressTypeID INT
AS
BEGIN
    SET NOCOUNT ON;

    WITH CTE AS
	(
		SELECT
			1 [IsDuplicate]
		FROM [dbo].[LinkRequestSupplier] B WITH (NOLOCK)
		INNER JOIN [dbo].[Request] C WITH (NOLOCK) ON C.[RequestID] = B.[RequestID]
		INNER JOIN [dbo].[MDRequestState] G WITH (NOLOCK) ON G.[RequestStateID] = C.[RequestStateID]
													AND G.[Name] <> 'Closed'
		INNER JOIN [dbo].[RequestDetail] D WITH (NOLOCK) ON D.[RequestID] = C.[RequestID]
		INNER JOIN [dbo].[LinkRequestAddress] E WITH (NOLOCK) ON E.[RequestDetailID] = D.[RequestDetailID]
													AND E.[RequestAddressID] <> @RequestAddressID
		INNER JOIN [dbo].[RequestAddress] F WITH (NOLOCK) ON F.[RequestAddressID] = E.[RequestAddressID]
													AND F.[SuburbID] = @SuburbID
													AND F.AddressTypeID = @AddressTypeID
		WHERE
			B.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        UNION
        SELECT
			1
		FROM [dbo].[LinkMasterSupplierAddress] B WITH(NOLOCK)
		INNER JOIN [dbo].[MasterAddress] C WITH (NOLOCK) ON C.[MasterAddressID] = B.[MasterAddressID]
															AND C.[SuburbID] = @SuburbID
															AND C.[MasterAddressID] <> @MasterAddressID
		WHERE
			B.[MasterSupplierID] = @MasterSupplierIdentificationID
	)
		
	SELECT 
		CASE WHEN [IsDuplicate] = 1 
			THEN  'TRUE'
			ELSE 'FALSE'
		END [IsDuplicate]
	FROM CTE;
END
GO
