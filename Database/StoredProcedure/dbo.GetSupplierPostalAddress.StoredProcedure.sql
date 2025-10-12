USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierPostalAddress]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 2015/06/15
-- Description:	Selects a list of all RequestAddress per supplier
-- Usage:		EXEC [dbo].[GetSupplierPostalAddress] 1, 1
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierPostalAddress]
     @RequestSupplierIdentificationID INT
    ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	
	WITH CTE AS
	(SELECT
        RA.[RequestAddressID] [AddressID]
    FROM
        [dbo].[RequestAddress] RA WITH (NOLOCK)
    INNER JOIN [dbo].[LinkRequestAddress] LRA WITH (NOLOCK) ON LRA.[RequestAddressID] = RA.[RequestAddressID]
    INNER JOIN [dbo].[RequestDetail] RD WITH (NOLOCK) ON RD.[RequestDetailID] = LRA.[RequestDetailID]
    INNER JOIN [dbo].[LinkRequestSupplier] LRS WITH (NOLOCK) ON LRS.[RequestID] = RD.[RequestID]
															AND LRS.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
    INNER JOIN [dbo].[Request] R WITH (NOLOCK) ON R.[RequestID] = LRS.[RequestID]
                                            AND R.[RequestActionID] <> 5
    INNER JOIN [dbo].[MDAddressType] MDAT WITH (NOLOCK) ON MDAT.[AddressTypeID] = RA.[AddressTypeID]
    WHERE
        (MDAT.[Name] = 'Postal' OR RA.[SameAsPostal] = 1)
	UNION
    SELECT
        MA.[MasterAddressID] [AddressID]
    FROM
        [dbo].[MasterAddress] MA WITH (NOLOCK)
    INNER JOIN [dbo].[LinkMasterSupplierAddress] LMSC WITH (NOLOCK) ON LMSC.[MasterAddressID] = MA.[MasterAddressID]
																		AND LMSC.[MasterSupplierID] = @MasterSupplierIdentificationID
    LEFT JOIN [dbo].[RequestSupplierIdentification] A WITH (NOLOCK) ON A.[MasterSupplierIdentificationID] = LMSC.[MasterSupplierID]
                                                            AND A.[MasterSupplierIdentificationID] IS NULL
    INNER JOIN [dbo].[MDAddressType] MDAT WITH (NOLOCK) ON MDAT.[AddressTypeID] = MA.[AddressTypeID]
    WHERE
        (MDAT.[Name] = 'Postal' OR MA.[SameAsPostal] = 1))

	SELECT [AddressID] FROM CTE;
END
GO
