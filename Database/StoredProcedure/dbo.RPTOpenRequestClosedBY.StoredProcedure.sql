USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOpenRequestClosedBY]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTOpenRequestClosedBY]
AS
BEGIN
	    SET NOCOUNT ON;


		SELECT distinct f.[RequestClosedBy] as 'Value' 
			  ,u.Name +' '+ u.Surname as 'Name'
		FROM 
			ClosedOpenRequestLog f
			inner join ContactDetails u on u.UserID = f.[RequestClosedBy]
END
GO
