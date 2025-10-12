USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictingOoSList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Selects a list of all Restricting OoS List
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictingOoSList]
(	
	@SearchValue VarChar(400) = ''
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [GovernmentTypeID]
        ,[Name]
    FROM
        [dbo].[MDGovernmentType] WITH (NOLOCK)
	where 
		Lower(Name) like '%' + Lower(@SearchValue) + '%'
END
GO
