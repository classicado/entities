USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterCIDBGradingInformation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Delete master grading information
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterCIDBGradingInformation] 
	-- Add the parameters for the stored procedure here
		@MasterAccreditationID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	IF EXISTS(SELECT TOP 1 * FROM 
			[dbo].[MasterCIDBGradingInformation] WITH (NOLOCK)
			WHERE [MasterAccreditationID] = @MasterAccreditationID)
	BEGIN
		DELETE FROM [dbo].[MasterCIDBGradingInformation]
		WHERE [MasterAccreditationID] = @MasterAccreditationID
	END
END

GO
