USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogBatchRecordsListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SafetyNetLogBatchRecords for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogBatchRecordsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [RecordID],
        [LogID],
        [MasterBankID],
        [RecordData]
        
	FROM
        [SafetyNetLogBatchRecords]

END

GO
