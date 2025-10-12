USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[IsCIPCAddressExists]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mboniseni Thethwayo
-- Create date: 2024-09-03
-- Description:	Check if address for supplier (request/master) Exists
-- =============================================
CREATE   PROCEDURE [dbo].[IsCIPCAddressExists]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@AddressLine1 VARCHAR
   ,@AddressLine2 VARCHAR
   ,@AddressTypeID INT
   ,@AddressSource VARCHAR
   ,@RequestAddressID INT
   ,@MasterAddressID INT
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
													AND F.AddressLine1 = @AddressLine1
													AND F.AddressLine2 = @AddressLine2
													AND F.AddressTypeID = @AddressTypeID
													AND F.AddressSource = @AddressSource
		WHERE
			B.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        UNION
        SELECT
			1
		FROM [dbo].[LinkMasterSupplierAddress] B WITH(NOLOCK)
		INNER JOIN [dbo].[MasterAddress] C WITH (NOLOCK) ON C.[MasterAddressID] = B.[MasterAddressID]
															AND C.AddressLine1 = @AddressLine1
															AND C.AddressLine2 = @AddressLine2
															AND C.AddressTypeID = @AddressTypeID
															AND C.AddressSource = @AddressSource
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
