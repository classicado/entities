USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditSupplierActive]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditSupplierActive]
	@SupplierNumber varchar (11)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Data --
	Declare @SupplierActive INT = (SELECT  msi.IsActive
	FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
	WHERE msi.SupplierNumber = @SupplierNumber)
						

	Declare @SupplierDeleted INT = (SELECT  msi.SupplierStateID
	FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
	WHERE msi.SupplierNumber = @SupplierNumber)

	
	DECLARE @IsProduction INT =   (SELECT CASE lower(@@servername)
										WHEN 'devcsdsqlv1\sql2012'
											THEN 1
										WHEN 'testcsdsqlv1\sql2012'
											THEN 2
										WHEN 'uatcsdsqlv1\sql2012'
											THEN 3
										WHEN 'uatcsdsqlv2\sql2012'
											THEN 3
										WHEN 'prodcsdsqlv1\sql2012'
											THEN 4
										WHEN 'prodcsdsqlv2\sql2012'
											THEN 5
									 END )

--set @IsProduction = 4

	SELECT CASE WHEN  @SupplierActive = 0 THEN 'No' WHEN  @SupplierActive = 1 THEN 'Yes' END AS SupplierActive,
    CASE WHEN  @SupplierDeleted = 1 THEN 'No' WHEN  @SupplierDeleted = 2 THEN 'Yes' END AS SupplierDeleted,
	CASE WHEN  @IsProduction IN( 4,5) THEN 'Yes' ELSE 'No'  END AS IsProduction ,
	CASE WHEN  @SupplierActive = 0 and @SupplierDeleted = 2 THEN 'Yes' WHEN @SupplierActive = 0 THEN 'No' when @SupplierActive = 1  THEN 'Yes'  END AS OverallSupplierActive

    END
GO
