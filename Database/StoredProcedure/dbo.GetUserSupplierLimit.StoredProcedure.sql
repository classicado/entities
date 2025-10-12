USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserSupplierLimit]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--[GetUserSupplierLimit] 11694,1,'1998/063946/23'
CREATE PROCEDURE [dbo].[GetUserSupplierLimit]
	@UserID INT,
	@ConfigBuild  VARCHAR(250)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

		--Check for limits that have already been set for a given user.
		DECLARE @FinalActiveSupplierLimit INT, @FinalInactiveSupplierLimit INT

		SELECT 
			@FinalActiveSupplierLimit = usl.FinalActiveSupplierLimit,
			@FinalInactiveSupplierLimit = usl.FinalInactiveSupplierLimit
		FROM UserSupplierLimit usl
		WHERE usl.UserID = @UserID


		--if there are no limits set for a given user then get the default limits.
		IF (ISNULL(@FinalActiveSupplierLimit,0)=0 AND ISNULL(@FinalInactiveSupplierLimit,0)=0)
		BEGIN
				SELECT @FinalActiveSupplierLimit = Value
				FROM 
					SystemConfiguration sc
				WHERE
					sc.[Key] = 'DEFAULT_ACTIVE_SUPPLIER_COUNT' AND
					sc.ConfigBuild = @ConfigBuild


				SELECT @FinalInactiveSupplierLimit = Value
				FROM 
					SystemConfiguration sc
				WHERE
					sc.[Key] = 'DEFAULT_INACTIVE_SUPPLIER_COUNT' AND
					sc.ConfigBuild = @ConfigBuild
		END

		SELECT 
			@FinalActiveSupplierLimit AS FinalActiveSupplierLimit,
			@FinalInactiveSupplierLimit AS FinalInactiveSupplierLimit
END
GO
