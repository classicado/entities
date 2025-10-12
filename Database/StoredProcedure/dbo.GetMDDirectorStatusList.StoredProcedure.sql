USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorStatusList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 2 July 2015
-- Description:	Get list of all Director Statusses
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorStatusList]

AS
BEGIN
BEGIN
	SET NOCOUNT ON;

	SELECT
        a.[DirectorStatusID],
        a.[Name]
	FROM
        [dbo].[MDDirectorStatus] a WITH (NOLOCK)
	WHERE a.IsActive = 1
	ORDER BY Name
END
END

GO
