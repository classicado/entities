USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditSIStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-09-30
-- Description : RPT Audit SI Status
-- Usage:		[dbo].[RPTAuditSIStatus]
-- =============================================
CREATE PROCEDURE [dbo].[RPTAuditSIStatus]

 @SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME

AS
    BEGIN
        SET NOCOUNT ON;   
	    
		SET transaction isolation level read uncommitted;

		DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)


	    DECLARE @Requestid INT = (SELECT TOP 1 RequestSupplierIdentificationID FROM  RequestSupplierIdentification rsdl INNER JOIN  MasterSupplierIdentification msdl
								ON     msdl.MasterSupplierIdentificationID = rsdl.MasterSupplierIdentificationID
								AND    msdl.MasterSupplierIdentificationID = @MastersupplieridentificationID
										WHERE rsdl.SupplierNumber = @SupplierNumber AND msdl.IsActive = 0 AND Len(rsdl.SupplierInactiveReason) > 0 ORDER BY RequestSupplierIdentificationID DESC)

	    IF (@Requestid IS NULL)
		BEGIN 
		
				SELECT		  msi.[SupplierNumber],
					CASE WHEN msi.[IsActive] = 0 
						THEN 'No'  WHEN msi.[IsActive] = '' THEN NULL ELSE 'Yes' END AS [Issupplieractive],
					CASE WHEN msi.[SupplierInactiveReason]= '' 
						THEN NULL ELSE msi.[SupplierInactiveReason]  END AS [Supplierinactivereason],
								mss.Name as [Supplierstate],
					CASE WHEN msi.[SupplierInactiveDate]= '' 
						THEN NULL ELSE msi.[SupplierInactiveDate]  END AS [Supplierinactivedate],
							dctde.[Email] AS [Editeduser],
							convert(varchar, msi.EditDate,113) AS [Editeddate]
				FROM       [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
				INNER JOIN dbo.MasterSupplierDetail msdl WITH (NOLOCK)
					ON     msdl.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					AND    msi.MasterSupplierIdentificationID = @MastersupplieridentificationID
			  	INNER JOIN    [dbo].[ContactDetails] dctdc  WITH (NOLOCK)
				ON      msi.CreateUserID = dctdc.[UserID]
				INNER JOIN    [dbo].[ContactDetails] dctde  WITH (NOLOCK)
						ON      msi.[EditUserID] = dctde.[UserID]
				INNER JOIN MDSupplierState mss on msi.SupplierStateID = mss.SupplierStateID
				where ( convert(date,msi.SupplierInactiveDate , 103) <= convert(date,@EffectiveDate , 103) or
					   msi.[SupplierInactiveDate]= '' or msi.[SupplierInactiveDate] is null
					)
		END 
		ELSE
		   BEGIN

				SELECT TOP 1  msi.[SupplierNumber],
							CASE WHEN msi.[IsActive] = 0 
								THEN 'No'  WHEN msi.[IsActive] = '' THEN NULL ELSE 'Yes' END AS [Issupplieractive],
							CASE WHEN rsdl.[SupplierInactiveReason]= '' 
								THEN NULL ELSE REPLACE(rsdl.[SupplierInactiveReason], 'Delete reason:', '')   END AS [Supplierinactivereason],
										mss.Name as [Supplierstate],
							CASE WHEN msi.[SupplierInactiveDate]= '' 
								THEN NULL ELSE  msi.[SupplierInactiveDate]  END AS [Supplierinactivedate],
									dctde.[Email] AS [Editeduser],
									convert(varchar, msi.EditDate,113) AS [Editeddate]
				FROM       [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
				INNER JOIN dbo.MasterSupplierDetail msdl WITH (NOLOCK)
					ON     msdl.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					AND    msi.MasterSupplierIdentificationID = @MastersupplieridentificationID
			     INNER JOIN dbo.RequestSupplierIdentification rsdl WITH (NOLOCK)
					ON     msdl.MasterSupplierIdentificationID = rsdl.MasterSupplierIdentificationID
					AND    rsdl.IsActive = 0 AND Len(rsdl.SupplierInactiveReason) > 0
				INNER JOIN    [dbo].[ContactDetails] dctdc  WITH (NOLOCK)
				ON      rsdl.CreateUserID = dctdc.[UserID]
				INNER JOIN    [dbo].[ContactDetails] dctde  WITH (NOLOCK)
						ON      rsdl.[EditUserID] = dctde.[UserID]
				INNER JOIN MDSupplierState mss on msi.SupplierStateID = mss.SupplierStateID
				where ( convert(date,msi.SupplierInactiveDate , 103) <= convert(date,@EffectiveDate , 103) or
					   msi.[SupplierInactiveDate]= '' or msi.[SupplierInactiveDate] is null
					)
				ORDER BY rsdl.RequestSupplierIdentificationID Desc
		 END
END
GO
