USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckHasRequiredAddresses]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date: 2015/07/01
-- Description:	Checks if the address requirements are met
-- =============================================
CREATE PROCEDURE [dbo].[CheckHasRequiredAddresses]
     @RequestSupplierIdentificationID INT
    ,@Result BIT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
	DECLARE @AddressCount INT;

	WITH CTE AS
	(
		SELECT DISTINCT
			B.[AddressTypeID] 
		FROM [dbo].[LinkRequestSupplierAddress] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestAddress] B WITH (NOLOCK) ON B.[RequestAddressID] = A.[RequestAddressID]
															 AND (B.[AddressTypeID] IN (1, 2))
		WHERE
			A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
	)

	SELECT @AddressCount = COUNT([AddressTypeID]) FROM CTE

	IF @AddressCount = 2
		SET @Result = 1;
    ELSE
        SET @Result = 0;
END
GO
