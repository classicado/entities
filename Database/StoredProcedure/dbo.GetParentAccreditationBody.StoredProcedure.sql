USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetParentAccreditationBody]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects the details for the specified MasterAccreditation by code
-- =============================================
CREATE PROCEDURE [dbo].[GetParentAccreditationBody]
AS
BEGIN

select AccreditationBodyID, Name from MDAccreditationBody  

END

GO
