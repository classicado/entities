USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMainAssEmail]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-09
-- Description:	Get all email addressed of sepcific supplier where the users are linked to ROLE_SUPPLIERASS_MAIN role
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierMainAssEmail] --6,0
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	
    IF EXISTS ( SELECT
                     A.[EmailAddress]
					,A.[Name]
					,A.[Surname]
                FROM
                    [dbo].[MasterContact] A WITH(NOLOCK)
                INNER JOIN [dbo].[LinkMasterSupplierContact] B WITH(NOLOCK) ON [B].[MasterContactID] = [A].[MasterContactID]
                                                            AND B.[MasterSupplierID] = @MasterSupplierIdentificationID
                WHERE
                    A.[IsPreferred] = 1 )
        BEGIN
		--Get Email address from primary contact of supplier
            SELECT
                 A.[EmailAddress]
				,A.[Name]
                ,A.[Surname]
            FROM
                [dbo].[MasterContact] A WITH(NOLOCK)
            INNER JOIN [dbo].[LinkMasterSupplierContact] B WITH(NOLOCK) ON [B].[MasterContactID] = [A].[MasterContactID]
                                                            AND B.[MasterSupplierID] = @MasterSupplierIdentificationID
            WHERE
                A.[IsPreferred] = 1
        END
    ELSE
        BEGIN
		--Get Email address from primary supplier user
            SELECT 
				 C.[Email] [EmailAddress]
				,C.[Name]
                ,C.[Surname]
			FROM [dbo].[LinkRequestSupplierUser] A WITH(NOLOCK)
			INNER JOIN [dbo].[UserRole] B WITH(NOLOCK) ON B.[RoleID] = A.[RoleID]
																		AND B.[EventCode] = 'ROLE_SUPPLIERASS_MAIN'
			INNER JOIN [dbo].[ContactDetails] C WITH(NOLOCK) ON C.[UserID] = A.[UserID]
			WHERE
				A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
				AND ISNULL(A.IsActive, 1) = 1
        END
END

GO
