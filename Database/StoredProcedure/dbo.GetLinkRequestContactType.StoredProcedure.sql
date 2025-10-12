USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestContactType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sithembiso Makhanya
-- Create date: 2015-09-14
-- Description:	Gest a list of GetLinkRequestContactType
-- Usage:		EXEC [dbo].[GetLinkRequestContactType] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestContactType]
(
    @RequestContactID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[LinkRequestContactTypeID]
        ,A.[ContactTypeID]
        ,A.[RequestContactID]
		,B.[Name] [ContactType]
		,B.[EventCode]
    FROM
        [dbo].[LinkRequestContactType] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDContactType] B WITH(NOLOCK) ON B.[ContactTypeID] = A.[ContactTypeID]
    WHERE
        A.[RequestContactID] = @RequestContactID;
END
GO
