USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAssociationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date:
-- Description:	Selects the details for the specified Association
-- Usage:		EXEC [dbo].[GetAssociationDetails] 0,14,0,'MAAA0000001','02'
--				EXEC GetAssociationDetails 7,0,0,0,7,'',''
-- =============================================
CREATE PROCEDURE [dbo].[GetAssociationDetails]
    @AssociationID INT
   ,@RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@MasterSubSet INT
   ,@RequestSubSet INT
   ,@SupplierNumber VARCHAR(100)
   ,@AssociationCode VARCHAR(10)
AS
    BEGIN
        SET NOCOUNT ON;

        IF (LEN(@SupplierNumber) <= 0)
            IF ISNULL(@RequestSubSet, 0) > 0
                SELECT
                    A.RequestAssociationID [AssociationID]
                   ,B.SupplierNumber
                   ,A.RequestSupplierIdentificationIDRequestor [SupplierIdentificationIDRequestor]
                   ,A.RequestSupplierIdentificationIDRequested [SupplierIdentificationIDRequested]
                   ,CASE WHEN B.MasterSupplierIdentificationID > 0
                         THEN (SELECT
                                E.LegalName
                               FROM
                                MasterSupplierDetail E WITH (NOLOCK)
                               WHERE
                                B.MasterSupplierIdentificationID = E.MasterSupplierIdentificationID
                              )
                         WHEN B.MasterSupplierIdentificationID = 0
                         THEN C.LegalName
                    END [SupplierName]
                   ,A.AssociationTypeID
                   ,D.Code
                   ,A.EditDate
                   ,A.EditUserID
                   ,D.Name [AssociationTypeName]
                   ,E.Name [AssociationStatusName]
                   ,A.AssociationStatusID
                   ,CD.Email [EditedBy]
                   ,B.MasterSupplierIdentificationID
                   ,A.CreatedDate
                   ,CDC.Email [CreatedBy]
                   ,A.CreatedUserID
				   ,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate]
                FROM
                    [dbo].RequestSupplierAssociation A WITH (NOLOCK)
                INNER JOIN RequestSupplierIdentification B WITH (NOLOCK) ON A.RequestSupplierIdentificationIDRequested = B.RequestSupplierIdentificationID
                LEFT JOIN RequestSupplierDetail C WITH (NOLOCK) ON B.RequestSupplierIdentificationID = C.RequestSupplierIdentificationID
                INNER JOIN MDAssociation D ON A.AssociationTypeID = D.AssociationID
                INNER JOIN MDAssociationStatus E WITH (NOLOCK) ON E.AssociationStatusID = A.AssociationStatusID
                LEFT JOIN ContactDetails CD WITH (NOLOCK) ON CD.UserID = A.EditUserID
                LEFT JOIN ContactDetails CDC WITH (NOLOCK) ON CDC.CreatedUserID = A.CreatedUserID
                WHERE
                    A.RequestAssociationID = @RequestSubSet;
            ELSE
                SELECT
                    A.MasterAssociationID [AssociationID]
                   ,B.SupplierNumber
                   ,A.MasterSupplierIdentificationIDRequestor [SupplierIdentificationIDRequestor]
                   ,A.MasterSupplierIdentificationIDRequested [SupplierIdentificationIDRequested]
                   ,C.LegalName [SupplierName]
                   ,A.AssociationTypeID
                   ,D.Code
                   ,A.EditDate
                   ,A.EditUserID
                   ,D.Name [AssociationTypeName]
                   ,E.Name [AssociationStatusName]
                   ,A.AssociationStatusID
                   ,CD.Email [EditedBy]
                   ,B.MasterSupplierIdentificationID
                   ,A.CreatedDate
                   ,CDC.Email [CreatedBy]
                   ,A.CreatedUserID
				   ,'1900-01-01 00:00:00' AS [SubmitDate]
                FROM
                    [dbo].MasterSupplierAssociation A WITH (NOLOCK)
                INNER JOIN MasterSupplierIdentification B WITH (NOLOCK) ON A.MasterSupplierIdentificationIDRequested = B.MasterSupplierIdentificationID
                LEFT JOIN MasterSupplierDetail C WITH (NOLOCK) ON B.MasterSupplierIdentificationID = C.MasterSupplierIdentificationID
                INNER JOIN MDAssociation D WITH (NOLOCK) ON A.AssociationTypeID = D.AssociationID
                INNER JOIN MDAssociationStatus E WITH (NOLOCK) ON E.AssociationStatusID = A.AssociationStatusID
                INNER JOIN ContactDetails CD WITH (NOLOCK) ON CD.UserID = A.EditUserID
                LEFT JOIN ContactDetails CDC WITH (NOLOCK) ON CDC.CreatedUserID = A.CreatedUserID
                WHERE
                    A.MasterAssociationID = @MasterSubSet
                    OR B.SupplierNumber = @SupplierNumber
                    AND A.AssociationStatusID NOT IN (4, 3);
        ELSE
			--Request
            SELECT
                A.RequestAssociationID [AssociationID]
               ,B.SupplierNumber
               ,A.RequestSupplierIdentificationIDRequestor [SupplierIdentificationIDRequestor]
               ,A.RequestSupplierIdentificationIDRequested [SupplierIdentificationIDRequested]
               ,CASE WHEN B.MasterSupplierIdentificationID > 0
                     THEN (SELECT
                            E.LegalName
                           FROM
                            MasterSupplierDetail E WITH (NOLOCK)
                           WHERE
                            B.MasterSupplierIdentificationID = E.MasterSupplierIdentificationID
                          )
                     WHEN B.MasterSupplierIdentificationID = 0
                     THEN C.LegalName
                END [SupplierName]
               ,A.AssociationTypeID
               ,D.Code
               ,A.EditDate
               ,A.EditUserID
               ,D.Name [AssociationTypeName]
               ,E.Name [AssociationStatusName]
               ,A.AssociationStatusID
               ,CD.Email [EditedBy]
               ,B.MasterSupplierIdentificationID
               ,A.CreatedDate
               ,CDC.Email [CreatedBy]
               ,A.CreatedUserID
			   ,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate]
            FROM
                [dbo].RequestSupplierAssociation A WITH (NOLOCK)
            INNER JOIN RequestSupplierIdentification B WITH (NOLOCK) ON A.RequestSupplierIdentificationIDRequested = B.RequestSupplierIdentificationID
            LEFT JOIN RequestSupplierDetail C WITH (NOLOCK) ON B.RequestSupplierIdentificationID = C.RequestSupplierIdentificationID
            INNER JOIN MDAssociation D ON A.AssociationTypeID = D.AssociationID
            INNER JOIN MDAssociationStatus E ON E.AssociationStatusID = A.AssociationStatusID
            LEFT JOIN ContactDetails CD WITH (NOLOCK) ON CD.UserID = A.EditUserID
            LEFT JOIN ContactDetails CDC WITH (NOLOCK) ON CDC.CreatedUserID = A.CreatedUserID
            WHERE
                B.SupplierNumber = @SupplierNumber
                AND A.RequestSupplierIdentificationIDRequestor = @RequestSupplierIdentificationID
                AND a.AssociationStatusID NOT IN (4, 3)
            UNION ALL
			--Mater
            SELECT
                A.MasterAssociationID [AssociationID]
               ,B.SupplierNumber
               ,A.MasterSupplierIdentificationIDRequestor [SupplierIdentificationIDRequestor]
               ,A.MasterSupplierIdentificationIDRequested [SupplierIdentificationIDRequested]
               ,CASE WHEN B.MasterSupplierIdentificationID > 0
                     THEN (SELECT
                            E.LegalName
                           FROM
                            MasterSupplierDetail E WITH (NOLOCK)
                           WHERE
                            B.MasterSupplierIdentificationID = E.MasterSupplierIdentificationID
                          )
                     WHEN B.MasterSupplierIdentificationID = 0
                     THEN C.LegalName
                END [SupplierName]
               ,A.AssociationTypeID
               ,D.Code
               ,A.EditDate
               ,A.EditUserID
               ,D.Name [AssociationTypeName]
               ,E.Name [AssociationStatusName]
               ,A.AssociationStatusID
               ,CD.Email [EditedBy]
               ,B.MasterSupplierIdentificationID
               ,A.CreatedDate
               ,CDC.Email [CreatedBy]
               ,A.CreatedUserID
			   ,'1900-01-01 00:00:00' AS [SubmitDate]
            FROM
                [dbo].MasterSupplierAssociation A WITH (NOLOCK)
            INNER JOIN MasterSupplierIdentification B WITH (NOLOCK) ON A.MasterSupplierIdentificationIDRequested = B.MasterSupplierIdentificationID
            LEFT JOIN MasterSupplierDetail C WITH (NOLOCK) ON B.MasterSupplierIdentificationID = C.MasterSupplierIdentificationID
            INNER JOIN MDAssociation D ON A.AssociationTypeID = D.AssociationID
            INNER JOIN MDAssociationStatus E WITH (NOLOCK) ON E.AssociationStatusID = A.AssociationStatusID
            LEFT JOIN ContactDetails CD WITH (NOLOCK) ON CD.UserID = A.EditUserID
            LEFT JOIN ContactDetails CDC WITH (NOLOCK) ON CDC.CreatedUserID = A.CreatedUserID
            WHERE
                B.SupplierNumber = @SupplierNumber
                AND A.MasterSupplierIdentificationIDRequestor = @MasterSupplierIdentificationID
                AND a.AssociationStatusID NOT IN (4, 3);
    END
GO
