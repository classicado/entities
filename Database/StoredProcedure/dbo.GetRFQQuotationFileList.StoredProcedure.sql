USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQQuotationFileList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Restriction file List
-- =============================================
CREATE   PROCEDURE [dbo].[GetRFQQuotationFileList]
(
	@RFQID int,
	@SupplierNumber varchar(50) 
)
AS
BEGIN
		SELECT
				RQF.CreatedDate,
				RQF.FileSize,
				RQF.FileURL,
				RQF.RFQQuotationFileID,
				RQF.RFQID,
				ISNULL(RQF.RFQFileID,0) as RFQFileID
		FROM 
				RFQQuotationFile RQF
				INNER JOIN RFQ R on R.RFQID = RQF.RFQID
		WHERE   R.RFQID = @RFQID
		AND RQF.Deleted = 0
		AND SupplierNumber = @SupplierNumber
END
GO
