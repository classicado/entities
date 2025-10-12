USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpFilter]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	National/Province dropdown
-- =============================================
CREATE PROCEDURE [dbo].[RPTGovEmpFilter] 
@loggedUser int,
@OosSuperUser VARCHAR(10)

AS
BEGIN

	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		DECLARE @MyloggedUser int =@loggedUser
		DECLARE @MyOosSuperUser VARCHAR(10) = @OosSuperUser

IF   @MyOosSuperUser = 'Yes'
		BEGIN
		SELECT   distinct c.Name as Criteria,c.SupplierSubClassificationID as CriteriaID

		FROM [dbo].[MasterOrganOfStateMapping] A
		inner join LinkIndicator b on b.GovernmentTypeID =a.GovernmentTypeID
		inner join MDSupplierSubClassification c on b.SupplierSubClassificationID = c.SupplierSubClassificationID

		UNION 
		SELECT 'Country wide',0
		ORDER BY CriteriaID,Criteria

		END
		ELSE BEGIN  
		SELECT   distinct c.Name as Criteria
				,c.SupplierSubClassificationID as CriteriaID
		FROM [dbo].[MasterOrganOfStateMapping] A
		inner join dbo.LinkIndicator b on b.GovernmentTypeID =a.GovernmentTypeID
		inner join dbo.MDSupplierSubClassification c on b.SupplierSubClassificationID = c.SupplierSubClassificationID
		inner join dbo.LinkOrganOfStateUser  losu on losu.OrganOfStateID = a.GovernmentTypeID and losu.UserID = @MyloggedUser
	END 
END
GO
