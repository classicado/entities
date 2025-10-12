USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateDPSAGovEmployees]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a [AddUpdateDPSAGovEmployees]
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateDPSAGovEmployees]
(  
	@IdentificationNumber varchar(20),
    @Fullnames varchar(500), 
	@Lastname varchar(500)
)
AS
	BEGIN
		SET NOCOUNT ON;
		 
		  
DECLARE @Department varchar(500) = null;
DECLARE @CreatedDate datetime = null;
DECLARE @EditDate datetime = null;
DECLARE @GovernmentTypeID int = 1; 
-- TODO : remove the hardcoded value 1. I need to check with Nhlamulo on the thinking for having this field on this table. 
--It's possible he just added this column so that the report proc does not fetch data from different places


select @Department = v.DepartmentName , @CreatedDate = v.CreatedDate , @EditDate = v.EditDate 
from GovernmentEmployeeVerification  v 
where v.IdentificationNumber = @IdentificationNumber

		INSERT INTO DPSAGovEmployees 
		(IdentificationNumber,Name,Lastname,isValid,CreatedDate,EditDate,GovernmentTypeID,Department ) 
		Values 
		(@IdentificationNumber,@Fullnames,@Lastname,1,@CreatedDate,@EditDate,@GovernmentTypeID,@Department ) 

  END

GO
