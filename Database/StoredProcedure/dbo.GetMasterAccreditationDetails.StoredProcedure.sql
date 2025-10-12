USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAccreditationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects the details for the specified MasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterAccreditationDetails]
    @MasterAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         MA.[MasterAccreditationID]
        ,MA.[AccreditationBodyID]
        ,MDAB.[Name] [AccreditationBody]
        ,MA.[AccreditationNumber]
        ,MA.[RegistrationDate]
        ,MA.[ExpiryDate]
        ,MA.[Description]
        ,MA.[IsVerified]
        ,MA.[StatusID]
        ,MDAS.Name [Status]
        ,MA.[IsActive]
        ,MA.[EditDate]
        ,MA.[EditUser]
        ,MA.[CreatedDate]
        ,MA.[CreatedUserID]
    FROM
        [MasterAccreditation] MA WITH(NOLOCK)
    INNER JOIN [dbo].[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = MA.[AccreditationBodyID]
    INNER JOIN [dbo].[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = MA.[StatusID]
    WHERE
        MA.[MasterAccreditationID] = @MasterAccreditationID;
END
GO
