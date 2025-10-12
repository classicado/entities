USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipDirectorType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Inserts or updates a SystemNotifications
-- Usage:		EXEC [dbo].[GetRequestOwnershipDirectorType] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestOwnershipDirectorType]
    @RequestOwnershipID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[RequestOwnershipDirectorTypeID]
        ,A.[DirectorTypeID]
        ,A.[RequestOwnershipID]
		,B.[Name] [DirectorType]
    FROM
        [dbo].[RequestOwnershipDirectorType] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDDirectorType] B WITH(NOLOCK) ON B.[DirectorTypeID] = A.[DirectorTypeID]
    WHERE
        A.[RequestOwnershipID] = @RequestOwnershipID;
END
GO
