USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateTGCSA]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Luke Steenkamp
-- Create date: 2019-03-15
-- Description:	Inserts or updates a TGCSA
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateTGCSA]
	@StatusText VARCHAR(50)
	,@StarGrading INT
	,@Category VARCHAR(50)
	,@SubCategory VARCHAR(50)
	,@Url VARCHAR(50)
	,@AssessmentDate DATETIME
	,@ExpiryDate DATETIME
	,@VerificationDate DATETIME
	--,@ExistResult INT
	,@MemberID VARCHAR(50)
	,@IdentificationNumber VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
	DECLARE
	@ExistResult INT,
	@RequestAccreditationID INT


	BEGIN
		SET @ExistResult = (SELECT COUNT([MemberID]) FROM [dbo].[RequestTGCSA] WITH(NOLOCK) WHERE [RequestAccreditationID] = @MemberID);
	END

	BEGIN
		SET @RequestAccreditationID = (SELECT TOP(1) RequestAccreditationID FROM [dbo].[RequestAccreditation] WITH(NOLOCK) WHERE [AccreditationNumber] = @MemberID);
	END

    IF (@ExistResult = 0)
        BEGIN
            INSERT INTO [dbo].[RequestTGCSA]
                    ([RequestAccreditationID]
                    ,[StatusText]
                    ,[StarGrading]
                    ,[Category]
                    ,[SubCategory]
                    ,[Url]
                    ,[AssessmentDate]
                    ,[ExpiryDate]
                    ,[VerificationDate]
					,[MemberID]
					,[IdentificationNumber])
            VALUES
                    (@RequestAccreditationID
					,@StatusText
					,@StarGrading
					,@Category
					,@SubCategory
					,@Url
					,@AssessmentDate
					,@ExpiryDate
					,@VerificationDate
					,@MemberID
					,@IdentificationNumber);
        END
    ELSE
        BEGIN
		---------------------------------------------------------------------
		-- Update record
            UPDATE
                [dbo].[RequestTGCSA]
            SET
                [RequestAccreditationID] = @RequestAccreditationID
                ,[StatusText] = @StatusText
                ,[StarGrading] = @StarGrading
                ,[Category] = @Category
                ,[SubCategory] = @SubCategory
                ,[Url] = @Url
                ,[AssessmentDate] = @AssessmentDate
                ,[ExpiryDate] = @ExpiryDate
                ,[VerificationDate] = @VerificationDate
				,[MemberID] = @MemberID
				,[IdentificationNumber] = @IdentificationNumber
            WHERE
                [RequestAccreditationID] = @RequestAccreditationID;
        END
END
GO
