USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckGovernmentTypeExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-06
-- Description:	Check if there is an existing government breakdown with the same name or code.
-- =============================================
CREATE PROCEDURE [dbo].[CheckGovernmentTypeExists]
	-- Add the parameters for the stored procedure here
	@Name VARCHAR(5000),
	@GovernmentTypeID INT = 0
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @NameExist BIT = 0;
	DECLARE @GovernmentTypeName VARCHAR(250);

	SELECT @GovernmentTypeName = [Name] 
	FROM [dbo].[MDGovernmentType] WITH(NOLOCK)
	WHERE GovernmentTypeID = @GovernmentTypeID

	IF EXISTS (SELECT 1 FROM MDGovernmentType WITH(NOLOCK) WHERE Name LIKE @Name)
	BEGIN
		IF ISNULL(@GovernmentTypeName,'') != @Name
			BEGIN
				SET @NameExist = 1
			END
	END
	SELECT @NameExist NameExist
END


GO
