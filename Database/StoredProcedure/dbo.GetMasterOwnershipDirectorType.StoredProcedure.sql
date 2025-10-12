USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipDirectorType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Inserts or updates a SystemNotifications
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterOwnershipDirectorType]
    @MasterOwnershipID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[MasterOwnershipDirectorTypeID]
        ,A.[DirectorTypeID]
        ,A.[MasterOwnershipID]
		,B.[Code] [DirectorTypeCode]
		,B.[Name] [DirectorType]
    FROM
        [dbo].[MasterOwnershipDirectorType] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDDirectorType] B WITH(NOLOCK) ON B.[DirectorTypeID] = A.[DirectorTypeID]
    WHERE
        A.[MasterOwnershipID] = @MasterOwnershipID;
END
GO
