USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQEvaluationDetailsByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQEvaluationDetailsByCode]
(
    @CSDRFQCode uniqueidentifier
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        r.[RFQAwardingFileID] ,
		r.[RFQID] ,
		r.[FileSize] ,
		r.[FileURL] ,
		r.[CSDRFQCode] ,
		(SELECT Email FROM ContactDetails where UserID= r.CreatedUserID) as 'UploadedBy',
		r.[CreatedDate] ,
		r.[EditUserID] ,
		r.[EditDate] ,
		r.[Deleted] ,
		r.[CreatedUserID] 

    FROM  dbo.[RFQAwardingFile] r 
       
    WHERE
        CSDRFQCode = @CSDRFQCode
        
END
GO
