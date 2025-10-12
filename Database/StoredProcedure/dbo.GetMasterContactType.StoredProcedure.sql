USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterContactType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sithembiso Makhanya
-- Create date: 2015-09-14
-- Description:	Gest a list of GetMasterContactType
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterContactType]
(
    @MasterContactID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[MasterContactTypeID]
		,A.[MasterContactID]
        ,A.[ContactTypeID]
        ,B.[Code] [ContactTypeCode]
		,B.[Name] [ContactType]
    FROM
        [dbo].[MasterContactType] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDContactType] B WITH(NOLOCK) ON B.[ContactTypeID] = A.[ContactTypeID]
    WHERE
        A.[MasterContactID] = @MasterContactID;
END
GO
