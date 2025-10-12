USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestContactType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sithembiso Makhanya
-- Create date: 2015-09-14
-- Description:	Gest a list of GetRequestContactType
-- Usage:		EXEC [dbo].[GetRequestContactType] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestContactType]
(
    @RequestContactID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[RequestContactTypeID]
        ,A.[ContactTypeID]
        ,A.[RequestContactID]
		,B.[Name] [ContactType]
		,B.[EventCode]
    FROM
        [dbo].[RequestContactType] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDContactType] B WITH(NOLOCK) ON B.[ContactTypeID] = A.[ContactTypeID]
    WHERE
        A.[RequestContactID] = @RequestContactID;
END
GO
