USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQFile]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RPTGetRFQFile]
(
    @RFQID int
    
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RFQFileID],
        [RFQID],
         (CASE WHEN [FileSize] < 1000000 THEN
                   CONCAT(FORMAT([FileSize] / 1024.0,'N2'), 'kb')
                ELSE 
                   CONCAT(FORMAT([FileSize] / 1048576.0, 'N2'), 'mb')
                END) AS [FileSize],
        [FileURL],
        [CreatedUserID],
        (SELECT DISTINCT TOP 1 A.Email FROM ContactDetails A where A.UserID= CreatedUserID) as 'UploadedBy',
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted],
        (SELECT CONCAT('javascript:void(window.open(''',(SELECT CASE @@SERVERNAME WHEN 'devcsdsqlv1\sql2012'
                                            THEN 'https://dev.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                        WHEN 'testcsdsqlv1\sql2012'
                                            THEN 'https://test.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                        WHEN 'uatcsdsqlv1\sql2012'
                                            THEN 'https://uat.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                        WHEN 'uatcsdsqlv2\sql2012'
                                            THEN 'https://uat.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                        WHEN 'prodcsdsqlv1\sql2012'
                                            THEN 'https://secure.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                        WHEN 'prodcsdsqlv2\sql2012'
                                            THEN 'https://secure.csd.gov.za/MyRFQ/DownloadFile?RFQFileID='
                                     END ))) AS [Links],
    (SELECT CONCAT('&CSDRFQCode=',(SELECT CSDRFQCode FROM RFQ WHERE RFQID = @RFQID ),'''))')) AS [CSDRFQCode]
 
    FROM
        [RFQFile]
    WHERE
        RFQID = @RFQID
        AND Deleted = 0

        ORDER BY [CreatedDate] DESC
END
GO
