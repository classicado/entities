USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGETGovernmentEmployeeFileUploderUsers]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTGETGovernmentEmployeeFileUploderUsers]
@OoSIds varchar(max)
AS
BEGIN
	    SET NOCOUNT ON;

		select OrganOfStateID INTO #LinkOrganOfStateUser
		from MultiLinkOrganOfStateUser where OrganOfStateID IN (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		UNION
		select distinct OrganOfStateID from [LinkOrganOfStateUser] where OrganOfStateID IN (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))

		SELECT distinct f.UserID as 'Value' 
			  ,u.Name +' '+ u.Surname as 'Name'
		FROM 
			[CentralSupplierDBUploads].[dbo].GovernmentEmployeeFiles f
			inner join ContactDetails u on u.UserID = f.UserID
		where f.MDGovernmentTypeID IN (select OrganOfStateID from #LinkOrganOfStateUser)
END
GO
