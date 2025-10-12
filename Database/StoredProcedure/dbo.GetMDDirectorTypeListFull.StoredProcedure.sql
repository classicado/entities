USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorTypeListFull]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 18 August 2016
-- Description:	Retrieve a list of all the DirectorTypes including type not from CIPC
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorTypeListFull]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [DirectorTypeID]
        ,[Name]
    FROM
        [dbo].[MDDirectorType] WITH (NOLOCK)
    WHERE
        [IsActive] = 1
    ORDER BY
        [Name];
END
GO
