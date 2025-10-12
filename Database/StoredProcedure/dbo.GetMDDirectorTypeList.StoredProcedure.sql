USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorTypeList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 2 July 2015
-- Description:	Retrieve a list of all the DirectorTypes
--				from the MasterData tables
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorTypeList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [DirectorTypeID]
        ,[Name]
		,CASE WHEN Code = 'ZZ'
			THEN 1
		ELSE 0 END AS SortOrder
    FROM
        [dbo].[MDDirectorType] WITH (NOLOCK)
    WHERE
        [IsActive] = 1
		AND [Name] NOT IN ('Invalid ID or Passport Number Provided', 'Invalid Appointment Date Provided')
    ORDER BY
        3 Desc, [Name]
END
GO
