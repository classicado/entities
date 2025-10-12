USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQComment]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Comment History
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetRFQComment] 
(
	@RFQID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		rc.Comment,
		rc.CreatedDate,
		cd.Name,
		cd.Surname,
		cd.Email,
		rf.RFQID

	FROM 
		RFQComment rc
		INNER JOIN ContactDetails cd on rc.CreatedUserId = cd.UserID
		INNER JOIN RFQ rf on rc.CSDRFQCode = rf.CSDRFQCode
	WHERE rf.RFQID = @RFQID
	AND rc.Comment IS NOT NULL
	ORDER BY rc.CreatedDate DESC

END
GO
