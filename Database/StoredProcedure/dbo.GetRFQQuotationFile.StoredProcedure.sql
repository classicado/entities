USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQQuotationFile]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
	-- Author:		Abram Mmako
	-- Description:	Get Restriction file List
	-- =============================================
	CREATE   PROCEDURE [dbo].[GetRFQQuotationFile]
	(
		@RFQQuotationFileID int
	)
	AS
	BEGIN
			SELECT
					SRF.CreatedDate,
					SRF.FileSize,
					SRF.FileURL,
					SRF.RFQQuotationFileID,
					SRF.RFQID,
					SRF.SupplierNumber
			FROM 
					RFQQuotationFile SRF 
			WHERE   SRF.RFQQuotationFileID = @RFQQuotationFileID
	END
GO
