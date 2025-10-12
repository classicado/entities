USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterTGCSA]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Luke Steenkamp
-- Create date: 2019-03-15
-- Description:	Inserts or updates a MasterTGCSA
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterTGCSA]
	@MasterTGCSAID Int,
	@MasterAccreditationID Int,
	@StatusText VARCHAR(50)
	,@StarGrading INT
	,@Category VARCHAR(50)
	,@SubCategory VARCHAR(50)
	,@Url VARCHAR(50)
	,@AssessmentDate DATETIME
	,@ExpiryDate DATETIME
	,@MemberID VARCHAR(50)
	,@IdentificationNumber VARCHAR(50)
	,@CreateDate DATETIME
	,@CreateUserID INT
	,@EditDate DATETIME
	,@EditUserID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF (@MasterTGCSAID = 0)
        BEGIN
            INSERT INTO [dbo].[MasterTGCSA]
                    ([MasterAccreditationID]
                    ,[StatusText]
                    ,[StarGrading]
                    ,[Category]
                    ,[SubCategory]
                    ,[Url]
                    ,[AssessmentDate]
                    ,[ExpiryDate]
					,[MemberID]
					,[IdentificationNumber]
					,[CreateDate]
					,[CreateUserID]
					,[EditDate]
					,[EditUserID])
            VALUES
                    (@MasterAccreditationID
					,@StatusText
					,@StarGrading
					,@Category
					,@SubCategory
					,@Url
					,@AssessmentDate
					,@ExpiryDate
					,@MemberID
					,@IdentificationNumber
					,@CreateDate
					,@CreateUserID
					,@EditDate
					,@EditUserID)
        END
    ELSE
        BEGIN
		---------------------------------------------------------------------
		-- Update record
            UPDATE
                [dbo].[MasterTGCSA]
            SET
                [MasterAccreditationID] = @MasterAccreditationID
                ,[StatusText] = @StatusText
                ,[StarGrading] = @StarGrading
                ,[Category] = @Category
                ,[SubCategory] = @SubCategory
                ,[Url] = @Url
                ,[AssessmentDate] = @AssessmentDate
                ,[ExpiryDate] = @ExpiryDate
				,[MemberID] = @MemberID
				,[IdentificationNumber] = @IdentificationNumber
				,[CreateDate] = @CreateDate
				,[CreateUserID] = @CreateUserID
				,[EditDate] = @EditDate
				,[EditUserID] = @EditUserID
            WHERE
                [MasterAccreditationID] = @MasterAccreditationID;
        END
END
GO
