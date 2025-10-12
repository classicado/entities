USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestCIDBGradingInformation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Delete request grading information
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestCIDBGradingInformation] 
	-- Add the parameters for the stored procedure here
		@RequestAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


	IF EXISTS(SELECT TOP 1 * FROM 
			[dbo].[RequestCIDBGradingInformation] WITH (NOLOCK)
			WHERE [RequestAccreditationID] = @RequestAccreditationID)
	BEGIN
		DELETE FROM [dbo].[RequestCIDBGradingInformation]
		WHERE [RequestAccreditationID] = @RequestAccreditationID
	END
END

GO
