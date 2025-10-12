USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGETMDGovernmentEmployeeFileStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTGETMDGovernmentEmployeeFileStatus]
AS
BEGIN
	    SET NOCOUNT ON;
		SELECT [MDGovernmentEmployeeFileStatusID] as 'Value' 
			  ,[Name] as 'Name' 
		FROM [CentralSupplierDBUploads].[dbo].[MDGovernmentEmployeeFileStatus]
END
GO
