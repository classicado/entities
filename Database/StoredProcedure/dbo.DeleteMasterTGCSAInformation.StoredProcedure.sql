USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterTGCSAInformation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Luke Steenkamp
-- Create date: 2019-05-01
-- Description:	Delete master Tourism Grading Council of South Africa information
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterTGCSAInformation] 
	-- Add the parameters for the stored procedure here
		@MasterAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	IF EXISTS(SELECT TOP 1 * FROM 
			[dbo].[MasterTGCSA] WITH (NOLOCK)
			WHERE [MasterAccreditationID] = @MasterAccreditationID)
	BEGIN
		DELETE FROM [dbo].[MasterTGCSA]
		WHERE [MasterAccreditationID] = @MasterAccreditationID
	END
END

GO
