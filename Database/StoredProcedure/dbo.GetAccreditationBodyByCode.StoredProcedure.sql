USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAccreditationBodyByCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects the details for the specified MasterAccreditation by code
-- =============================================
CREATE PROCEDURE [dbo].[GetAccreditationBodyByCode]
    @AccreditationBody varchar(500)
AS
BEGIN

SELECT
    [AccreditationBodyID],
    [ParentAccreditationBodyID],
    [Name],
    [Description],
    [IsActive],
	[TFSTaskNumber],
	[Selectable]

FROM MDAccreditationBody 

WHERE [Name] = @AccreditationBody AND [ParentAccreditationBodyID] IS NOT NULL

END

GO
