USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQComment2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Comment History
-- =============================================
-- [dbo].[RPTGetRFQComment2]  'RFQ1110-02'

CREATE   PROCEDURE [dbo].[RPTGetRFQComment2] 
(
	--@RFQID int
	  @RFQ_Number varchar(50) =NULL
)
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and deleted = 0 )  -- Newly implimented varibale.....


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
	WHERE rf.RFQID = @RFQID and rf.Deleted = 0
	AND rc.Comment IS NOT NULL
    ORDER BY rc.CreatedDate DESC

END
GO
