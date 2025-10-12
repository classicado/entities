USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBySupplier]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified Request
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBySupplier] 
	@SupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         R.[RequestID]
        ,[RequestActionID]
        ,[RequestStateID]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
		,ISNULL([SubmitDate], '1900/01/01') [SubmitDate]
    FROM
        [dbo].[Request] R WITH(NOLOCK)
	INNER JOIN LinkRequestSupplier LRS WITH(NOLOCK) ON LRS.RequestID = R.RequestID
    WHERE
        LRS.RequestSupplierIdentificationID = @SupplierIdentificationID AND R.RequestStateID <> 5
END
GO
