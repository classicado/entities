USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAccreditationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects the details for the specified MasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[GetAccreditationDetails]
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
				,ISNULL(RA.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
                ,RA.[IsActive]
                ,RA.[EditDate]
                ,RA.[EditUser]
                ,RA.[CreatedDate]
                ,RA.[CreatedUserID]
				,ISNULL(RA.[SubmitDate], '1900/01/01') [SubmitDate]
            FROM
                [dbo].[RequestAccreditation] RA WITH(NOLOCK)
            INNER JOIN [dbo].[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = RA.[AccreditationBodyID]
            INNER JOIN [dbo].[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = RA.[StatusID]
            WHERE
                [RequestAccreditationID] = @RequestAccreditationID;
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
				,ISNULL(MA.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
                ,MA.[IsActive]
                ,MA.[EditDate]
                ,MA.[EditUser]
                ,MA.[CreatedDate]
                ,MA.[CreatedUserID]
				,'1900-01-01 00:00:00' AS [SubmitDate]
            FROM
                [MasterAccreditation] MA WITH(NOLOCK)
            INNER JOIN [dbo].[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = MA.[AccreditationBodyID]
            INNER JOIN [dbo].[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = MA.[StatusID]
            WHERE
                [MasterAccreditationID] = @MasterAccreditationID;
        END
END
GO
