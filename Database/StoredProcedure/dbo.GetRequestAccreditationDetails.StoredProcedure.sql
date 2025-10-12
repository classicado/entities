USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestAccreditationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects the details for the specified RequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestAccreditationDetails]
    @RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         RA.[RequestAccreditationID]
        ,RA.[AccreditationBodyID]
        ,MDAB.[Name] [AccreditationBody]
        ,RA.[AccreditationNumber]
        ,RA.[RegistrationDate]
        ,RA.[ExpiryDate]
        ,RA.[Description]
        ,RA.[IsVerified]
        ,RA.[StatusID]
        ,MDAS.Name [Status]
        ,RA.[IsActive]
        ,RA.[EditDate]
        ,RA.[EditUser]
        ,RA.[CreatedDate]
        ,RA.[CreatedUserID]
        ,RA.[MasterAccreditationID]
		,ISNULL(RA.[SubmitDate], '1900/01/01') [SubmitDate]
    FROM
        [RequestAccreditation] RA WITH(NOLOCK)
    INNER JOIN MDAccreditationBody MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = RA.[AccreditationBodyID]
    INNER JOIN MDAccreditationStatus MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = RA.[StatusID]
    WHERE
        [RequestAccreditationID] = @RequestAccreditationID;
END
GO
