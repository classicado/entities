USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRequestDetail]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 15 February 2016
-- Description:	Selects the MasterTax record for a given supplier
-- Usage:		EXEC [dbo].[GetSupplierRequestDetail] 1
-- =============================================
----------- Change History -----------
-- Author:		Wickus Odendaal
-- Create date: 2016-06-21
-- Description:	Added count of request details to check if any subsets where captured.
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRequestDetail]
	@RequestID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
			[RequestSupplierIdentificationID]
			,(SELECT COUNT([RequestDetailID]) FROM [dbo].[RequestDetail] WITH (NOLOCK) WHERE [RequestID] = @RequestID) [SubsetCount]
		FROM [dbo].[LinkRequestSupplier] WITH (NOLOCK)
		WHERE 
			[RequestID] = @RequestID;
    END
GO
