USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTFileMetaData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- [dbo].[RPTUploadGovernmentEmployeesFile] 3227
CREATE  PROCEDURE [dbo].[RPTFileMetaData]  
	@OoSIds varchar(max)	
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
   
	select  TOP (1) '' as  SourceFileName, FORMAT(EditDate, 'yyyyMM')  as  Period,EditDate as  CreatedDate , '' as UploadedBy
	from DPSAGovEmployees with(nolock)
	order by EditDate DESC 
	  
END
GO
