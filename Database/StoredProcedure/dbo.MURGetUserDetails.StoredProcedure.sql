USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MURGetUserDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO
--IF  EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[MURGetUserDetails]') AND type in (N'P', N'PC'))
--DROP PROCEDURE [dbo].[MURGetUserDetails]
--GO
--IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[MURGetUserDetails]') AND type in (N'P', N'PC'))
--BEGIN
--EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[MURGetUserDetails] AS' 
--END
--GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-08
-- Description:	Get Users to manage roles
-- =============================================
-------- Change History --------
-- Chnaged By:	Wickus Odendaal
-- Create date: 2016/06/28
-- Description:	Don't use table MDOrganOfState but rather MDGovernmentType
-- =============================================
CREATE PROCEDURE [dbo].[MURGetUserDetails] 
    @SearchValue VARCHAR(200) = NULL
   ,@OrganOfStateID INT = 0
   ,@RoleID INT = 0
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
			(SELECT
				b.GroupName + ', ' AS [text()]
			 from LinkOrganOfStateRoleWorkflowGroup a
			 inner join WorkflowGroup b on a.WorkflowGroupId = b.WorkflowGroupId
			 where a.UserId = C.UserID
			 and a.OrganOfStateId =  LOSU.[OrganOfStateID]
             ORDER BY
                b.GroupName
            FOR
             XML PATH('')) AS GroupNames
            ,C.UserID
           ,C.Name
           ,C.Surname
           ,C.Email
           ,C.CellphoneNumber AS ContactNumber
           ,CASE WHEN C.SAIDNumber IS NULL
                 THEN CASE WHEN C.ForeignIDNumber IS NULL
                           THEN C.ForeignPassportNumber
                           ELSE C.ForeignIDNumber
                      END
                 ELSE C.SAIDNumber
            END AS IdentificationNumber
           ,A.[Name] AS OrganOfState
           ,(SELECT
                UR.Name + ', ' AS [text()]
             FROM
                UserRole UR
             INNER JOIN LinkUserRole L ON L.RoleID = UR.RoleID
                                          AND L.UserID = U.UserID
             ORDER BY
                UR.RoleID
            FOR
             XML PATH('')
            ) AS UserRoles
        FROM
            [dbo].[ContactDetails] C WITH (NOLOCK)
        INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.UserID = C.UserID
                                                   AND U.IsActive = 1
        LEFT JOIN [dbo].[LinkOrganOfStateUser] LOSU ON LOSU.UserID = U.UserID
        --LEFT JOIN [dbo].MDOrganOfState MDO ON MDO.OrganOfStateID = LOSU.OrganOfStateID
		LEFT JOIN [dbo].[MDGovernmentType] A ON A.[GovernmentTypeID] = LOSU.[OrganOfStateID]
		--LEFT JOIN MultiLinkOrganOfStateUser mlt on mlt.OrganOfStateID  = a.GovernmentTypeID and mlt.UserID = U.UserID
        WHERE
            (@SearchValue IS NULL
             OR (@SearchValue IS NULL
                 OR @SearchValue IS NOT NULL
                 AND (C.CellphoneNumber LIKE @SearchValue
                      OR C.SAIDNumber LIKE @SearchValue
                      OR C.ForeignIDNumber LIKE @SearchValue
                      OR C.ForeignPassportNumber LIKE @SearchValue
                      OR C.Email LIKE @SearchValue
                      OR C.Name LIKE '%' + @SearchValue + '%'
                      OR C.Surname LIKE '%' + @SearchValue + '%'
                     )
                )
            )
            AND (@OrganOfStateID = 0
                 OR (LOSU.OrganOfStateID IS NOT NULL
                     AND LOSU.OrganOfStateID = @OrganOfStateID
                    )
                )
            AND (@RoleID = 0
                 OR (@RoleID > 0
                     AND (EXISTS ( SELECT
                                    1
                                   FROM
                                    [dbo].LinkUserRole LUR
                                   WHERE
                                    LUR.UserID = U.UserID
                                    AND LUR.RoleID = @RoleID ))
                    )
                )
    END
GO
