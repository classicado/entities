USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestTGCSA]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Luke Steenkamp
-- Create date: 2019-03-15
-- Description:	Gets GetRequestTGCSA
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestTGCSA]
	@RequestAccreditationID INT
AS
BEGIN
    SELECT 
	RequestTGCSAID
	,RequestAccreditationID
	,StatusText
	,StarGrading
	,Category
	,SubCategory
	,[Url]
	,AssessmentDate
	,ExpiryDate
	,VerificationDate
	,MemberID
	,IdentificationNumber
	,CreateDate
	,CreateUserID
	,EditDate
	,EditUserID
	FROM 
		RequestTGCSA
	WHERE
		RequestAccreditationID = @RequestAccreditationID
END
GO
