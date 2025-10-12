USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUnlinkOosUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CheckUnlinkOosUser]
(
  @OrganOfStateID INT,
  @UserId INT,
  @AllowUnlink Bit Output   
)

AS
BEGIN
SET NOCOUNT ON;

       SET @AllowUnlink = 0
       
          IF EXISTS(SELECT 1 FROM LinkUserRole LUR INNER JOIN UserRole UR ON UR.RoleID = LUR.RoleID  WHERE LUR.UserID =  @UserId AND UR.EventCode = 'ROLE_ORGANSOS_MAIN' )
          BEGIN
                     DECLARE @RoleIDCount Int
                     SELECT @RoleIDCount = COUNT(UR.RoleID)
                     FROM [LinkOrganOfStateUser] LOOSU
                     INNER JOIN LinkUserRole LUR ON LUR.RoleID = LOOSU.RoleID
                                                                     AND LUR.UserID = LOOSU.UserID                                                                     
                     INNER JOIN UserRole UR ON UR.RoleID = LUR.RoleID
                     WHERE UR.EventCode = 'ROLE_ORGANSOS_MAIN'
                     AND LOOSU.OrganOfStateID = @OrganOfStateID

                     IF (@RoleIDCount > 1)
                     BEGIN
                           SET @AllowUnlink = 1
                     END
          END ELSE
          BEGIN
              SET @AllowUnlink = 1
          END      
END


GO
