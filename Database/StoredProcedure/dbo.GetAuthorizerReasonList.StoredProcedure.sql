USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAuthorizerReasonList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-08-10
-- Description:	Check if there is an existing GMC ref number with the same GMC ref.
-- =============================================
CREATE PROCEDURE [dbo].[GetAuthorizerReasonList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDAuthorizerRejectionReasonID]
        ,[Reason]
	 ,[EVENT_CODE]
    FROM
        [dbo].[MDAuthorizerRejectionReason] WITH (NOLOCK)
END
GO
