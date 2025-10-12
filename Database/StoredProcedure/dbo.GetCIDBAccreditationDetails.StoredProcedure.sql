USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCIDBAccreditationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Selects the details for the specified CIDB Accreditation
-- =============================================
CREATE PROCEDURE [dbo].[GetCIDBAccreditationDetails]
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
				,ISNULL(rcidb.[IsPotentiallyEmerging],0) AS IsPotentiallyEmerging
				,IIF(RCIDB.IsPotentiallyEmerging=1,'PE ','')+(SELECT	
					STUFF((SELECT ',' +  RTRIM(ag.Code) + RTRIM(ac.Code)
					FROM 
						LinkRequestSupplierAccreditationGrade LRAG 
						INNER JOIN MDAccreditationGrade AG ON LRAG.AccreditationGradeID = AG.AccreditationGradeID
						INNER JOIN LinkRequestSupplierAccreditationClass LRAC ON LRAG.LinkRequestSupplierAccreditationGradeID = LRAC.LinkRequestSupplierAccreditationGradeID
						INNER JOIN MDAccreditationClass AC ON LRAC.AccreditationClassID = AC.AccreditationClassID 
					WHERE 
						LRAG.RequestSupplierAccreditationID =  RA.RequestAccreditationID
					FOR XML PATH(''), TYPE).value('.','NVARCHAR(MAX)'),1,1,'')) AS GradingDesignation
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
			LEFT JOIN RequestCIDBGradingInformation RCIDB ON RA.RequestAccreditationID = RCIDB.RequestAccreditationID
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
				,ISNULL(MA.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
				,ISNULL(MCIDB.[IsPotentiallyEmerging],0) AS IsPotentiallyEmerging
				,IIF(MCIDB.IsPotentiallyEmerging=1,'PE ','')+(SELECT	
					STUFF((SELECT ',' +  RTRIM(ag.Code) + RTRIM(ac.Code)
					FROM 
						LinkMasterSupplierAccreditationGrade LMAG 
						INNER JOIN MDAccreditationGrade AG ON LMAG.AccreditationGradeID = AG.AccreditationGradeID
						INNER JOIN LinkMasterSupplierAccreditationClass LMAC ON LMAG.LinkMasterSupplierAccreditationGradeID = LMAC.LinkMasterSupplierAccreditationGradeID
						INNER JOIN MDAccreditationClass AC ON LMAC.AccreditationClassID = AC.AccreditationClassID 
					WHERE 
						LMAG.MasterSupplierAccreditationID =  MA.[MasterAccreditationID]
					FOR XML PATH(''), TYPE).value('.','NVARCHAR(MAX)'),1,1,'')) AS GradingDesignation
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
			LEFT JOIN MasterCIDBGradingInformation MCIDB ON MA.MasterAccreditationID = MCIDB.MasterAccreditationID
            WHERE
                MA.[MasterAccreditationID] = @MasterAccreditationID;
        END
END
GO
