USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDProvincialContactsDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDProvincialContacts
-- =============================================
CREATE PROCEDURE [dbo].[GetMDProvincialContactsDetails]
(
    @ProvincialContactID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [ProvincialContactID],
        [ProvinceID],
        [Name],
        [Email],
        [TelephoneNumber],
        [FaxNumber],
        [CellphoneNumber],
        [Description],
        [EffectiveDate],
        [IsActive]
        
	FROM
        [MDProvincialContacts]
	WHERE
		ProvincialContactID = @ProvincialContactID
        
END

GO
