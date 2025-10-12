USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreferredCommunicationMethodDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDPreferredCommunicationMethod
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreferredCommunicationMethodDetails]
	@PreferredCommunicationMethodID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
	    [PreferredCommunicationMethodID]
	   ,[Name]
	   ,[Code]
	   ,[IsActive]
	   ,[EffectiveDate]
	FROM
        [dbo].[MDPreferredCommunicationMethod] WITH (NOLOCK)
	WHERE
		[PreferredCommunicationMethodID] = @PreferredCommunicationMethodID
	ORDER BY [Name];
END


GO
