USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchViewContactDetailsLogDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SupplierSearchViewContactDetailsLog
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchViewContactDetailsLogDetails]
(
    @SupplierSearchViewContactDetailsLogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [SupplierSearchViewContactDetailsLogID],
        [ViewerUserID],
        [ViewerOosID],
        [ViewedSupplierNumber],
        [PreferedContactName],
        [PreferedContactSurname],
        [PreferedContactEmail],
        [PreferedContactCellphone],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted]
        
	FROM
        [SupplierSearchViewContactDetailsLog]
	WHERE
		SupplierSearchViewContactDetailsLogID = @SupplierSearchViewContactDetailsLogID
        
END
GO
