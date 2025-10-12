USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTGCSAAccreditationDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified CIDB Accreditation
-- =============================================
CREATE PROCEDURE [dbo].[GetTGCSAAccreditationDetails]
    @RequestAccreditationID INT
   ,@MasterAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF (@RequestAccreditationID > 0)
        BEGIN
            SELECT
                 RA.[RequestAccreditationID]
                ,RA.[MasterAccreditationID]
                ,RA.[AccreditationBodyID]
                ,MDAB.[Name] [AccreditationBody]
				,MDAB.[AccreditationNumberLabel]
                ,RA.[AccreditationNumber]
                ,RA.[RegistrationDate]
                ,RA.[ExpiryDate]
                ,RA.[Description]
                ,RA.[IsVerified]
                ,RA.[StatusID]
                ,MDAS.Name [Status]
				,MDAS.Name StatusText
				,ISNULL(RA.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
				,RA.[IsActive]
                ,RA.[EditDate]
                ,RA.[EditUser]
                ,RA.[CreatedDate]
                ,RA.[CreatedUserID]
				,ISNULL(RA.[SubmitDate], '1900/01/01') [SubmitDate],
				TGCSA.StarGrading,
				TGCSA.Category,
				TGCSA.SubCategory,
				TGCSA.Url,
				TGCSA.AssessmentDate,
				TGCSA.VerificationDate,
				TGCSA.MemberID,
				TGCSA.IdentificationNumber
            FROM
                [dbo].[RequestAccreditation] RA WITH(NOLOCK)
            INNER JOIN [dbo].[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = RA.[AccreditationBodyID]
            INNER JOIN [dbo].[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = RA.[StatusID]
			LEFT JOIN RequestTGCSA TGCSA ON RA.RequestAccreditationID = TGCSA.RequestAccreditationID
            WHERE
                RA.[RequestAccreditationID] = @RequestAccreditationID;
        END
    ELSE
        BEGIN		
            SELECT
                 0 [RequestAccreditationID]
                ,MA.[MasterAccreditationID]
                ,MA.[AccreditationBodyID]
                ,MDAB.[Name] [AccreditationBody]
				,MDAB.[AccreditationNumberLabel]
                ,MA.[AccreditationNumber]
                ,MA.[RegistrationDate]
                ,MA.[ExpiryDate]
                ,MA.[Description]
                ,MA.[IsVerified]
                ,MA.[StatusID]
                ,MDAS.Name [Status]
				,MDAS.Name StatusText
				,ISNULL(MA.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
                ,MA.[IsActive]
                ,MA.[EditDate]
                ,MA.[EditUser]
                ,MA.[CreatedDate]
                ,MA.[CreatedUserID]
				,'1900-01-01 00:00:00' AS [SubmitDate],
				TGCSA.StarGrading,
				TGCSA.Category,
				TGCSA.SubCategory,
				TGCSA.Url,
				TGCSA.AssessmentDate,
				TGCSA.VerificationDate,
				TGCSA.MemberID,
				TGCSA.IdentificationNumber
            FROM
                [MasterAccreditation] MA WITH(NOLOCK)
            INNER JOIN [dbo].[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = MA.[AccreditationBodyID]
            INNER JOIN [dbo].[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = MA.[StatusID]
			LEFT JOIN MasterTGCSA TGCSA ON MA.MasterAccreditationID = TGCSA.MasterAccreditationID
            WHERE
                MA.[MasterAccreditationID] = @MasterAccreditationID;
        END
END
GO
