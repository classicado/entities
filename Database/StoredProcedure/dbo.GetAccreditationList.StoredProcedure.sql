USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAccreditationList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
 --Author:		Christo Steyn
 --Create date: 2015 / 12 / 02
 --Description:	Selects a list of all Accreditation records per supplier
 --Usage:		EXEC [dbo].[GetAccreditationList] 12291, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetAccreditationList] 
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Accreditation TABLE
			([RequestAccreditationID] INT
			,[MasterAccreditationID] INT
			,[RequestSupplierIdentificationID] INT
			,[MasterSupplierIdentificationID] INT
			,[AccreditationBodyID] INT
			,[AccreditationBody] [varchar] (1000) NOT NULL
			,[AccreditationNumber] [varchar] (1000) NOT NULL
			,[RegistrationDate] [datetime] NULL
			,[ExpiryDate] [datetime] NULL
			,[Description] [varchar](5000) NULL
			,[IsVerified] [bit] NOT NULL DEFAULT ((0))
			,[LastVerificationDate] [datetime] NULL
			,[Status] [varchar] (1000) NOT NULL
			,[StatusID] [int] NULL
			,[IsActive] [bit] NOT NULL
			,[EditDate] [datetime] NOT NULL
			,[EditUser] [int] NOT NULL
			,[CreatedDate] [datetime] NOT NULL
			,[CreatedUserID] [int] NOT NULL
			,[CanDelete] [bit])
		
    INSERT INTO @Accreditation
    SELECT
		 A.[RequestAccreditationID]
		,ISNULL(A.[MasterAccreditationID], 0) [MasterAccreditationID]
		,H.[RequestSupplierIdentificationID]
		,@MasterSupplierIdentificationID [MasterSupplierIdentificationID]
		,A.[AccreditationBodyID]
		,K.Name [AccreditationBody]
		,A.[AccreditationNumber]
		,A.[RegistrationDate]
		,A.[ExpiryDate]
		,A.[Description]
		,A.[IsVerified]
		,ISNULL(A.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
		,L.[Name] [Status]
		,A.[StatusID]
		,A.[IsActive]
		,A.[EditDate]
		,A.[EditUser]
		,A.[CreatedDate]
		,A.[CreatedUserID]
		,IIF((I.[RequestStateID] = 1 AND G.AllowRemove = 1), CAST(1 AS BIT),CAST(0 AS BIT) ) [CanDelete]
    FROM
    [dbo].[LinkRequestSupplierAccreditation] H WITH (NOLOCK)
    INNER JOIN [dbo].[RequestAccreditation] A WITH (NOLOCK) ON A.[RequestAccreditationID] = H.[RequestAccreditationID]
    INNER JOIN [dbo].[LinkRequestAccreditation] F WITH (NOLOCK) ON F.[RequestAccreditationID] = H.[RequestAccreditationID]
    INNER JOIN [dbo].[RequestDetail] G WITH (NOLOCK) ON G.[RequestDetailID] = F.[RequestDetailID]
    INNER JOIN [dbo].[Request] I WITH (NOLOCK) ON I.[RequestID] = G.[RequestID] AND I.[RequestStateID] <> 5
    INNER JOIN [dbo].[MDAccreditationBody] K WITH (NOLOCK) ON K.[AccreditationBodyID] = A.[AccreditationBodyID]
    INNER JOIN [dbo].[MDAccreditationStatus] L WITH (NOLOCK) ON L.[AccreditationStatusID] = A.[StatusID]
	LEFT JOIN [dbo].[RequestCIDBGradingInformation] RCG WITH (NOLOCK) ON A.RequestAccreditationID = RCG.RequestAccreditationID
    WHERE
        (H.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)
	
   INSERT INTO @Accreditation
    SELECT
         0 [RequestAccreditationID]
        ,ISNULL(A.[MasterAccreditationID], 0) [MasterAccreditationID]
        ,@RequestSupplierIdentificationID [RequestSupplierIdentificationID]
        ,E.[MasterSupplierIdentificationID]
        ,A.[AccreditationBodyID]
        ,K.Name [AccreditationBody]
        ,A.[AccreditationNumber]
        ,A.[RegistrationDate]
        ,A.[ExpiryDate]
        ,A.[Description]
        ,A.[IsVerified]
		,ISNULL(A.[LastVerificationDate],'1900-01-01 00:00:00') AS LastVerificationDate
        ,L.[Name] [Status]
        ,A.[StatusID]
        ,A.[IsActive]
        ,A.[EditDate]
        ,A.[EditUser]
        ,A.[CreatedDate]
        ,A.[CreatedUserID]
        ,CAST(0 AS BIT) [CanDelete]
    FROM
    [LinkMasterSupplierAccreditation] E WITH (NOLOCK)
    INNER JOIN [dbo].[MasterAccreditation] A WITH (NOLOCK) ON A.[MasterAccreditationID] = E.[MasterAccreditationID]
    INNER JOIN [dbo].[MDAccreditationBody] K WITH (NOLOCK) ON K.AccreditationBodyID = A.AccreditationBodyID
    INNER JOIN [dbo].[MDAccreditationStatus] L WITH (NOLOCK) ON L.AccreditationStatusID = A.StatusID
	LEFT JOIN [dbo].[MasterCIDBGradingInformation] MCG WITH (NOLOCK) ON A.MasterAccreditationID = MCG.MasterAccreditationID
   
    WHERE
        (E.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
        AND E.[MasterAccreditationID] NOT IN (SELECT
												[MasterAccreditationID]
											  FROM @Accreditation);
	
    SELECT
         [RequestAccreditationID]
        ,[MasterAccreditationID]
        ,[RequestSupplierIdentificationID]
        ,[MasterSupplierIdentificationID]
        ,[AccreditationBodyID]
        ,[AccreditationBody]
        ,[AccreditationNumber]
        ,[RegistrationDate]
        ,[ExpiryDate]
        ,[Description]
        ,[IsVerified]
		,[LastVerificationDate]
        ,[Status]
        ,[StatusID]
        ,[IsActive]
        ,[EditDate]
        ,[EditUser]
        ,[CreatedDate]
        ,[CreatedUserID]
        ,[CanDelete]
    FROM @Accreditation;
END
GO
