USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTListOfGovernmentEmployees]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects all goverment employee
-- =============================================
CREATE PROCEDURE [dbo].[RPTListOfGovernmentEmployees]
	 @empId varchar(100)	 
	,@loggedUser INT = NULL 
	,@OoSIds varchar(max) 
AS
BEGIN

	SET NOCOUNT ON;
	Declare @period datetime;
	
	SELECT TOP (1) @period = Cast(Period+'11' as date )
	FROM            CentralSupplierDBUploads.dbo.GovernmentEmployeeFiles AS f 
	where f.MDGovernmentTypeID  IN (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
	ORDER BY CreatedDate DESC

	select
	t.Name as Department
	,gv.IdentificationNumber
	,(select top 1 [Name] from DPSAGovEmployees where IdentificationNumber = gv.IdentificationNumber ) as 'Name'
	,(select top 1 [Lastname] from DPSAGovEmployees where IdentificationNumber = gv.IdentificationNumber ) as 'Surname'
	,gv.CreatedDate
	,gv.EditDate

	from GovernmentEmployeeVerification gv WITH(NOLOCK)
	inner join [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeDPSADepartment] d WITH(NOLOCK) on d.DepartmentName COLLATE Latin1_General_CI_AS = gv.DepartmentName
    inner join MDGovernmentType t WITH(NOLOCK) on d.DepartmentCode COLLATE Latin1_General_CI_AS = t.DPSAdepartmentCode
	Where (gv.IdentificationNumber = @empId or @empId = '' or @empId IS NULL)
	and (t.GovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
	and ( (month(gv.CreatedDate) = month(GETDATE()) and year(gv.CreatedDate) = year(GETDATE()))
	      OR (month(gv.EditDate) = month(GETDATE()) and year(gv.EditDate) = year(GETDATE()) ))

ORDER BY CreatedDate DESC

END
GO
