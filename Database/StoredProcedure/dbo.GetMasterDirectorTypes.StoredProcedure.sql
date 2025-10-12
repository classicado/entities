USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterDirectorTypes]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 15 February 2016
-- Description:	Selects the list of DirectorTypes for the specified MasterDirector
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterDirectorTypes]
	@MasterDirectoryID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
			[DirectorTypeID]
		FROM MasterOwnershipDirectorType
		WHERE MasterOwnershipID = @MasterDirectoryID
    END
GO
