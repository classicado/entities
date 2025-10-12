USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierActive]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ========================================================RPTSupplierCommodities===============
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierActive] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierActive]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Data --
	Declare @SupplierActive INT = (SELECT  msi.IsActive
	FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
	WHERE msi.SupplierNumber = @SupplierNumber
	AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)
						

	Declare @SupplierDeleted INT = (SELECT  msi.SupplierStateID
	FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
	WHERE msi.SupplierNumber = @SupplierNumber
	AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)

	
	DECLARE @IsProduction INT =   (SELECT CASE lower(@@servername)
										WHEN 'devcsdsqlv1\sql2012'
											THEN 1
										WHEN 'testcsdsqlv1\sql2012'
											THEN 2
										WHEN 'uatcsdsqlv1\sql2012'
											THEN 3
										WHEN 'prodcsdsqlv1\sql2012'
											THEN 4
										WHEN 'prodcsdsqlv2\sql2012'
											THEN 4
									 END )

	SELECT CASE WHEN  @SupplierActive = 0 THEN 'No' WHEN  @SupplierActive = 1 THEN 'Yes' END AS SupplierActive,
    CASE WHEN  @SupplierDeleted = 1 THEN 'No' WHEN  @SupplierDeleted = 2 THEN 'Yes' END AS SupplierDeleted,
	CASE WHEN  @IsProduction = 4 THEN 'Yes' ELSE 'No'  END AS IsProduction 

    END
GO
