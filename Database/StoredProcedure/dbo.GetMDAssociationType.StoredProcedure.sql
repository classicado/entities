USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAssociationType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 2015-06-22
-- Description:	Get the list of association types
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAssociationType]
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT DISTINCT
            AssociationID
           ,[Name],
		   Code
        FROM
          [MDAssociation] WITH (NOLOCK)
		WHERE 
		IsActive = 1
		ORDER BY Name;

    END

GO
