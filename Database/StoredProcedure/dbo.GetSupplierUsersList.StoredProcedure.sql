USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierUsersList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/06/15
-- Description:	Selects a list of all users associated to a supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierUsersList]
     @RequestSupplierIdentificationID INT
    ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	CREATE TABLE #UserList
	(
		IsSupplierMain Bit NULL,
		UserID Int NULL,
		RequestUserID INT Null,
		MasterUserID Int Null,
		Name Varchar(250) null,
		Surname Varchar(250) Null,
		Email Varchar(50) Null,
		[RequestStatus] Varchar(50) Null
	)

--Request
	INSERT INTO #UserList (IsSupplierMain, UserID, RequestUserID, MasterUserID, Name, Surname, Email, RequestStatus)
    SELECT
        CAST(CASE WHEN UR.EventCode = 'ROLE_SUPPLIERASS_MAIN' THEN 1
                    ELSE 0
                END AS BIT) AS IsSupplierMain
        ,CD.UserID
		,CD.UserID AS RequestUserID
		,0 AS MasterUserID
        ,CD.Name
        ,CD.Surname
        ,CD.Email
        ,J.[Name] [RequestStatus]
    FROM
        [dbo].[RequestSupplierIdentification] A WITH (NOLOCK)
    INNER JOIN [dbo].[LinkRequestSupplier] B WITH (NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
    INNER JOIN [dbo].[Request] C WITH (NOLOCK) ON C.[RequestID] = B.[RequestID]
                                                    AND C.[RequestStateID] <> 5 --Closed
    INNER JOIN [dbo].[MDRequestState] J WITH (NOLOCK) ON J.[RequestStateID] = C.[RequestStateID]
    INNER JOIN [dbo].[LinkRequestSupplierUser] LRSU WITH (NOLOCK) ON LRSU.RequestSupplierIdentificationID = A.RequestSupplierIdentificationID
                                                        AND ISNULL(LRSU.IsActive,1) = 1
    INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LRSU.RoleID
    INNER JOIN [dbo].[User] U WITH(NOLOCK) ON U.UserID = LRSU.UserID
    INNER JOIN [dbo].[ContactDetails] CD WITH(NOLOCK) ON CD.UserID = U.UserID
    WHERE
        A.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
    
	--Master data
	INSERT INTO #UserList (IsSupplierMain, UserID, RequestUserID, MasterUserID, Name, Surname, Email, RequestStatus)
    SELECT
        CAST(CASE WHEN UR.EventCode = 'ROLE_SUPPLIERASS_MAIN' THEN 1
                    ELSE 0
                END AS BIT) AS IsSupplierMain
		,CD.UserID
		,0 AS RequestUserID
		,CD.UserID AS MasterUserID
        ,CD.Name
        ,CD.Surname
        ,CD.Email
        ,'Active' AS [RequestStatus]
    FROM
        [dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
    INNER JOIN [dbo].[LinkMasterSupplierUser] LMSU  WITH(NOLOCK)
		ON LMSU.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
		AND ISNULL(LMSU.IsActive,1) = 1
    INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LMSU.RoleID
    INNER JOIN [dbo].[User] U WITH(NOLOCK) ON U.UserID = LMSU.UserID
    INNER JOIN [dbo].[ContactDetails] CD WITH(NOLOCK) ON CD.UserID = U.UserID
    WHERE
        A.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
        AND CD.UserID NOT IN (SELECT UserID FROM #UserList)

	SELECT * FROM #UserList

	DROP TABLE #UserList
END
GO
