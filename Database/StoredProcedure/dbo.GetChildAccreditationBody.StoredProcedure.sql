USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetChildAccreditationBody]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects the details for the specified MasterAccreditation by code
-- =============================================
CREATE PROCEDURE [dbo].[GetChildAccreditationBody]
@ParentAccreditationBodyID int
AS

BEGIN
IF(@ParentAccreditationBodyID = 0)
BEGIN
select AccreditationBodyID, Name from MDAccreditationBody where ParentAccreditationBodyID is not null and Selectable = 0
END
ELSE
BEGIN
select AccreditationBodyID, Name from MDAccreditationBody where ParentAccreditationBodyID = @ParentAccreditationBodyID
END
END

GO
