USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTGCSADetailsList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Luke Steenkamp
-- Create date: 2019-05-13
-- Description:	Selects all tourism grading council details for a specific supplier
-- Usage:		EXEC [dbo].[GetTGCSADetailsList] 0, 53
-- =============================================
CREATE PROCEDURE [dbo].[GetTGCSADetailsList]
	 @MasterAccreditationID INT
	,@MasterSupplierIdentificationID INT
	,@RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

	DECLARE @IsPrefferedMaster BIT;
	SET @IsPrefferedMaster = 0;

	IF EXISTS (SELECT 1 FROM [dbo].[MasterTGCSA] A WITH(NOLOCK)
				WHERE 
					A.[MasterAccreditationID] = @MasterAccreditationID
			)
		SET @IsPrefferedMaster = 1;
	
	CREATE TABLE #TGCSADeltailsList
	(
		RequestTGCSAID Int Null,
		RequestAccreditationID int null,
		StatusText Varchar(50) null,
		StarGrading int,
		Category varchar(50),
		SubCategory varchar(50),
		[Url] varchar(500),
		AssessmentDate datetime,
		ExpiryDate datetime,
		VerificationDate datetime,
		MemberID varchar(50),
		CreatedUserID int,
		CreatedDate datetime,
		EditUserID int,
		EditDate datetime,
		IdentificationNumber varchar(50)
	)

	--Request
	INSERT INTO #TGCSADeltailsList
    SELECT 
		A.RequestTGCSAID,
		A.RequestAccreditationID,
		A.StatusText,
		A.StarGrading,
		A.Category,
		A.SubCategory,
		A.[Url],
		A.AssessmentDate,
		A.ExpiryDate,
		A.VerificationDate,
		A.MemberID,
		A.CreateUserID,
		A.CreateDate,
		A.EditUserID,
		A.EditDate,
		A.IdentificationNumber
	FROM [dbo].[RequestTGCSA] A WITH(NOLOCK)
	INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = A.[RequestAccreditationID]
	WHERE
		A.[RequestAccreditationID] = @RequestAccreditationID
	
	--Master Data--
	INSERT INTO #TGCSADeltailsList
	SELECT 
		 0 [RequestBankAccountID],
		A.MasterTGCSAID,
		A.MasterAccreditationID,
		A.StatusText,
		A.StarGrading,
		A.Category,
		A.SubCategory,
		A.[Url],
		A.AssessmentDate,
		A.ExpiryDate,
		A.VerificationDate,
		A.MemberID,
		A.CreateUserID,
		A.CreateDate,
		A.EditUserID,
		A.EditDate,
		A.IdentificationNumber
	FROM [dbo].[MasterTGCSA] A  WITH(NOLOCK)
	WHERE
		A.[MasterAccreditationID] = @MasterSupplierIdentificationID
	ORDER BY
		[StatusText] DESC;

	SELECT * FROM #TGCSADeltailsList
END
GO
