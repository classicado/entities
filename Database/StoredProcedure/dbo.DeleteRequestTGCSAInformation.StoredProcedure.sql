USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestTGCSAInformation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Luke Steenkamp	
-- Create date: 2019-06-20
-- Description:	Delete request tgcsa
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestTGCSAInformation] 
	-- Add the parameters for the stored procedure here
		@RequestAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


	IF EXISTS(SELECT TOP 1 * FROM 
			[dbo].[RequestTGCSA] WITH (NOLOCK)
			WHERE [RequestAccreditationID] = @RequestAccreditationID)
	BEGIN
		DELETE FROM [dbo].[RequestTGCSA]
		WHERE [RequestAccreditationID] = @RequestAccreditationID
	END
END

GO
