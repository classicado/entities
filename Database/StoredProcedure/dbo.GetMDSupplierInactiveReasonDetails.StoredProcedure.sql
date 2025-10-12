USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierInactiveReasonDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSupplierInactiveReason
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierInactiveReasonDetails]
(
	@SupplierInactiveReasonID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        SupplierInactiveReasonID,
        Name
        
	FROM
        MDSupplierInactiveReason WITH(NOLOCK)
	WHERE
		SupplierInactiveReasonID = @SupplierInactiveReasonID
END

GO
