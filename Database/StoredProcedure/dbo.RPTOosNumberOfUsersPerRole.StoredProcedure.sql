USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOosNumberOfUsersPerRole]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO
--IF EXISTS (SELECT 1 FROM sys.objects WHERE [type] = 'P' AND [name] = 'RPTOosUserContacts')
--    DROP PROCEDURE dbo.[RPTOosUserContacts];
--GO
--IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RPTOosNumberOfUsersPerRole]') AND type in (N'P', N'PC'))
--BEGIN
--EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RPTOosNumberOfUsersPerRole] AS' 
--END
--GO
-- ===================================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	
-- Usage:		EXEC [dbo].[RPTOosNumberOfUsersPerRole]
-- ===================================================================================
-------- Change History --------
-- Chnaged By:	Wickus Odendaal
-- Create date: 2016/06/28
-- Description:	Don't use table MDOrganOfState but rather MDGovernmentType
-- ===================================================================================
CREATE PROCEDURE [dbo].[RPTOosNumberOfUsersPerRole]
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		
    SELECT
         A.[Name] [OrganOfState]
        ,C.[Description] [Role]
        ,COUNT(C.[Description]) [NumberPerRole]
        ,CASE WHEN E.[IsAccountVerified] = 0 THEN 'No'
                WHEN E.[IsAccountVerified] = 1 THEN 'Yes'
        END [IsAccountVerified]
    FROM
        [dbo].[MDGovernmentType] A
    INNER JOIN [LinkOrganOfStateUser] B ON B.[OrganOfStateID] = A.[GovernmentTypeID]
                                            AND B.[RoleID] IN (6, 7, 10)
    INNER JOIN [dbo].[UserRole] C ON C.[RoleID] = B.[RoleID]
    --INNER JOIN [dbo].[ContactDetails] D ON D.[UserID] = B.[UserID]
    INNER JOIN [User] E ON E.[UserID] = B.[UserID]
    GROUP BY
         A.[Name]
        ,C.[Description]
        ,E.[IsAccountVerified]
    ORDER BY
         A.[Name]
        ,C.[Description];




    --SELECT
    --    a.name AS OrganOfState
    --    ,c.Description AS [Role]
    --    ,COUNT(c.Description) AS [NumberPerRole]
    --    ,CASE WHEN e.IsAccountVerified = 0 THEN 'No'
    --            WHEN e.IsAccountVerified = 1 THEN 'Yes'
    --    END AS IsAccountVerified
    --FROM
    --    MDOrganOfState a
    --INNER JOIN [LinkOrganOfStateUser] b ON a.OrganOfStateID = b.OrganOfStateID
    --                                        AND b.RoleID IN (6, 7, 10)
    --INNER JOIN UserRole c ON c.RoleID = b.RoleID
    --INNER JOIN [dbo].[ContactDetails] d ON d.UserID = b.UserID
    --INNER JOIN [User] e ON e.UserID = d.UserID
    --GROUP BY
    --    a.name
    --    ,c.Description
    --    ,IsAccountVerified
    --ORDER BY
    --    a.name
    --    ,c.[description]
END
GO
