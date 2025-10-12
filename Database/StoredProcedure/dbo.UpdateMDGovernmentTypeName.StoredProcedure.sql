USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateMDGovernmentTypeName]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[UpdateMDGovernmentTypeName]
(
	@GovernmentTypeID Int,
	@Name VARCHAR(200),
	@GovernmentTypeIDOut INT OUTPUT
)
AS
BEGIN
	SET NOCOUNT ON;

    UPDATE [dbo].[MDGovernmentType] SET
			[Name] = @Name
	WHERE
		[GovernmentTypeID] = @GovernmentTypeID;

	SET @GovernmentTypeIDOut = @GovernmentTypeID
END

GO
