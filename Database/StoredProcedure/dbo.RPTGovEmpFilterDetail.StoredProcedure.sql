USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpFilterDetail]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	Details of the filter
-- =============================================
CREATE PROCEDURE [dbo].[RPTGovEmpFilterDetail] 
@Filter VARCHAR(100),
@OosSuperUser varchar(10),
@loggedUser int

AS
BEGIN


	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

DECLARE		@MyFilter VARCHAR(100) = @Filter
DECLARE		@MyOosSuperUser varchar(10) = @OosSuperUser
DECLARE		@MyloggedUser int = @loggedUser


IF @MyFilter = 'Country wide'
	BEGIN

			select  'All' as department

	END 
ELSE
IF @MyOosSuperUser = 'Yes'
	BEGIN
			SELECT a.DepartmentFromDPSA AS department
			FROM [dbo].[MasterOrganOfStateMapping] A
			INNER JOIN LinkIndicator b ON b.GovernmentTypeID =a.GovernmentTypeID
			INNER JOIN MDSupplierSubClassification c ON b.SupplierSubClassificationID = c.SupplierSubClassificationID
			AND C.Name = @MyFilter
			ORDER BY a.DepartmentFromDPSA
	END
 
ELSE
	BEGIN

			SELECT   DISTINCT a.DepartmentFromDPSA AS department
			FROM [dbo].[MasterOrganOfStateMapping] A
			INNER JOIN LinkIndicator b ON b.GovernmentTypeID =a.GovernmentTypeID
			INNER JOIN MDSupplierSubClassification c ON b.SupplierSubClassificationID = c.SupplierSubClassificationID
			INNER JOIN LinkOrganOfStateUser  losu ON losu.OrganOfStateID = a.GovernmentTypeID 
			AND losu.UserID = @MyloggedUser
			AND C.Name = @MyFilter

	END

END
GO
