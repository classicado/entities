USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogCheckSupplierIsActiveNothingSent]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogCheckSupplierIsActiveNothingSent]
(
	@SupplierNumber Varchar(50),
	@IsActive Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @IsActive = CAST(0 AS BIT)
	Declare @SupplierStatus Varchar(10), @BatchDate DateTime

	--Get last supplier status
    select top 1 
		@SupplierStatus = S.SupplierStatus,
		@BatchDate = B.BatchDate
	from 
		SafetyNetLogBatch B
		inner join SafetyNetLogBatchV2Suppliers s 
			on s.LogID = b.LogID
	where 
		UploadDownload = 'DOWNLOAD' 
		and SupplierNumber = @SupplierNumber 
		and IsComplete = 1
	order by
		BatchDate desc

	if(@SupplierStatus = 'A')
	BEGIN
		SET @IsActive = CAST(1 AS BIT)
	END

	--If the supplier is active, check that no other request is waiting for a reply uploaded after last response
	if(@IsActive = 1)
	BEGIN
		if EXISTS (
			SELECT TOP 1 *
			FROM SafetyNetLogBatch B
				inner join SafetyNetLogBatchV2Suppliers s 
					on s.LogID = b.LogID
			where 
				UploadDownload = 'UPLOAD' 
				and SupplierNumber = @SupplierNumber 
				and IsComplete = 1
				AND B.BatchDate > @BatchDate
		)
		BEGIN
			SET @IsActive = CAST(0 AS BIT)
		END
	END
END
GO
