USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDOoSEmailMismatchReasonList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-27
-- Description:	Get lift of email mismatch reasons
-- =============================================
CREATE PROCEDURE [dbo].[GetMDOoSEmailMismatchReasonList]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	SELECT * 
	FROM [dbo].[MDOoSEmailMismatchReason] WITH(NOLOCK)
	WHERE [IsActive] = 1 AND [EffectiveDate] < GETDATE()
END

GO
