USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDIDTypeList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get the ID types of selected supplier type, sub type and goverment type
-- =============================================
CREATE PROCEDURE [dbo].[GetMDIDTypeList]
    @SupplierClassificationID INT
   ,@SupplierSubClassificationID INT
   ,@GovernmentTypeID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT DISTINCT
            A.[IDTypeID]
           ,C.[Name]
        FROM
            [dbo].[SystemRequirementsIndicator] A WITH (NOLOCK)
        INNER JOIN [dbo].[LinkIndicator] B WITH (NOLOCK) ON A.LinkIndicatorID = B.LinkIndicatorID
        INNER JOIN [dbo].[MDIDType] C WITH (NOLOCK) ON A.IDTypeID = C.IDTypeID
        WHERE
            B.[SupplierClassificationID] = @SupplierClassificationID
            AND B.[SupplierSubClassificationID] = @SupplierSubClassificationID
            AND B.[GovernmentTypeID] = @GovernmentTypeID
			ORDER BY C.Name;
    END

GO
