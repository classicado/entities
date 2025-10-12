USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOosUserContacts]    Script Date: 2025-10-12 12:09:44 PM ******/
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
--IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RPTOosUserContacts]') AND type in (N'P', N'PC'))
--BEGIN
--EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RPTOosUserContacts] AS' 
--END
--GO
-- ===================================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	
-- Usage:		EXEC  [dbo].[RPTOosUserContacts]
-- ===================================================================================
-------- Change History --------
-- Chnaged By:	Wickus Odendaal
-- Create date: 2016/06/28
-- Description:	Don't use table MDOrganOfState but rather MDGovernmentType
-- ===================================================================================
CREATE PROCEDURE [dbo].[RPTOosUserContacts]
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
         a.name AS OrganOfState
        ,d.Name
        ,d.Surname
        ,d.Email
        ,d.CellphoneNumber
        ,c.description AS [Role]
        ,CASE WHEN e.IsAccountVerified = 0 THEN 'No'
                WHEN e.IsAccountVerified = 1 THEN 'Yes'
        END AS IsAccountVerified
        ,CASE WHEN b.RoleID = 6 THEN 'Add users and Search functionality'
                WHEN b.RoleID = 7 THEN 'Search functionality'
                WHEN b.RoleID = 10
                THEN 'Support for Organ of State functionality'
        END AS [UserFunctionality]
    FROM
        [dbo].[MDGovernmentType] a
    INNER JOIN [LinkOrganOfStateUser] b ON b.OrganOfStateID = a.[GovernmentTypeID]
                                            AND b.RoleID IN (6, 7, 10)
    INNER JOIN UserRole c ON c.RoleID = b.RoleID
    INNER JOIN [dbo].[ContactDetails] d ON d.UserID = b.UserID
    INNER JOIN [User] e ON e.UserID = d.UserID
    ORDER BY
        a.name
        ,c.[description]
        ,d.surname





    --SELECT
    --     a.name AS OrganOfState
    --    ,d.Name
    --    ,d.Surname
    --    ,d.Email
    --    ,d.CellphoneNumber
    --    ,c.description AS [Role]
    --    ,CASE WHEN e.IsAccountVerified = 0 THEN 'No'
    --            WHEN e.IsAccountVerified = 1 THEN 'Yes'
    --    END AS IsAccountVerified
    --    ,CASE WHEN b.RoleID = 6 THEN 'Add users and Search functionality'
    --            WHEN b.RoleID = 7 THEN 'Search functionality'
    --            WHEN b.RoleID = 10
    --            THEN 'Support for Organ of State functionality'
    --    END AS [UserFunctionality]
    --FROM
    --    MDOrganOfState a
    --INNER JOIN [LinkOrganOfStateUser] b ON a.OrganOfStateID = b.OrganOfStateID
    --                                        AND b.RoleID IN (6, 7, 10)
    --INNER JOIN UserRole c ON c.RoleID = b.RoleID
    --INNER JOIN [dbo].[ContactDetails] d ON d.UserID = b.UserID
    --INNER JOIN [User] e ON e.UserID = d.UserID
    --ORDER BY
    --    a.name
    --    ,c.[description]
    --    ,d.surname



END
GO
