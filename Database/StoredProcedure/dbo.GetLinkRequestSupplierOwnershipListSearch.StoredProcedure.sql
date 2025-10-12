USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierOwnershipListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkRequestSupplierOwnership for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierOwnershipListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		RequestOwnershipID,
        RequestSupplierIdentificationID
        
	FROM
        LinkRequestSupplierOwnership WITH(NOLOCK)
END

GO
