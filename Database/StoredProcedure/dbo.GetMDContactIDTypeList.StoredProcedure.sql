USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDContactIDTypeList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get the ID types of selected supplier type, sub type and goverment type
-- =============================================
CREATE PROCEDURE [dbo].[GetMDContactIDTypeList]
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT DISTINCT
            C.[IDTypeID]
           ,C.[Name]
        FROM [dbo].[MDIDType] C WITH(NOLOCK)
        WHERE C.IDTypeID IN (1,2,3,4)
		ORDER BY C.[Name];
    END
GO
