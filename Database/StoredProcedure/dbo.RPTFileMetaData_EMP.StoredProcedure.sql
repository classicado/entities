USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTFileMetaData_EMP]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- [dbo].[RPTUploadGovernmentEmployeesFile] 3227
CREATE  PROCEDURE [dbo].[RPTFileMetaData_EMP]  
	@OoSIds varchar(max)	
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

	SELECT        TOP (1) SourceFileName, Period, CreatedDate,
                             (SELECT        Email
                               FROM            ContactDetails AS c
                               WHERE        (UserID = f.UserID)) AS 'UploadedBy'
	FROM            CentralSupplierDBUploads.dbo.GovernmentEmployeeFiles AS f 
	where f.MDGovernmentTypeID IN (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,',')) 
			

	ORDER BY CreatedDate DESC

	  
END
GO
