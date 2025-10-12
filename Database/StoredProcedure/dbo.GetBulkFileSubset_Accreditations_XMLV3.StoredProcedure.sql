USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Accreditations_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Accreditations_XMLV3 'MAAA0000394'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Accreditations_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
 
      (
                     SELECT   ab.MasterAccreditationID [AccreditationID]
                                  ,ab.AccreditationNumber -- v2 2017-01-14 order only
								  ,ab.[Description]
                                  ,ab.RegistrationDate 
                                  ,ab.ExpiryDate
                                  ,Case when ab.IsVerified = 1 then 'true' when ab.IsVerified = 0 then 'false' end as IsVerified
								  ,Case when ab.IsVerified = 1 then convert(varchar(30), ab.LastVerificationDate,126) when ab.IsVerified = 0 then 'FuturePlaceHolder' end as LastVerificationDate -- v2 2018-02-01
                                  ,Case when ab.IsActive = 1 then 'true' when ab.IsActive = 0 then 'false' end as IsActive
                                  ,d.Code  as StatusCode
                                  --,d.[Name] AS StatusName -- v2 2017-01-14
                                  ,(select AccreditationBody.Code AS AccreditationBodyCode
                                                --,AccreditationBody.[name] AS AccreditationBodyName -- v2 2017-01-14
                                  --,(select AccreditationBodyParent.Code AS AccreditationBodyParentCode  -- v2 2017-01-14
                                  --              ,AccreditationBodyParent.name AS AccreditationBodyParentName
                                  --       FROM                 MasterAccreditation a
                                  --       INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                  --       ON                         b.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
                                  --       AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                  --       INNER JOIN           [dbo].[MDAccreditationBody] c
                                  --       ON                         a.AccreditationBodyID = c.AccreditationBodyID
                                  --       INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBodyParent
                                  --       ON                         c.ParentAccreditationBodyID = AccreditationBodyParent.AccreditationBodyID
                                  --       WHERE
                                  --       ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                  --       FOR XML AUTO ,ELEMENTS , TYPE)
                                         FROM                 MasterAccreditation a
                                         INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                                         ON                         b.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                                         AND                        a.MasterAccreditationID = b.MasterAccreditationID
                                         INNER JOIN           [dbo].[MDAccreditationBody] AccreditationBody
                                         ON                         a.AccreditationBodyID = AccreditationBody.AccreditationBodyID
                                         WHERE
                                         ab.[MasterAccreditationID] = a.[MasterAccreditationID]
                                         FOR XML AUTO ,ELEMENTS , TYPE)
                                  ,ab.CreatedDate
                                  ,ab.EditDate
                     FROM                 MasterAccreditation ab
                     INNER JOIN           [dbo].[LinkMasterSupplierAccreditation] b   WITH (NOLOCK) 
                     ON                         b.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                     AND                        ab.MasterAccreditationID = b.MasterAccreditationID
                     INNER JOIN           [dbo].[MDAccreditationStatus] d
                     ON                         ab.StatusID = d.AccreditationStatusID

                     FOR XML PATH('Accreditation'), ROOT ('Accreditations'), ELEMENTS XSINIL, TYPE
              )
    
 ) as COL_XML
 
END

GO
