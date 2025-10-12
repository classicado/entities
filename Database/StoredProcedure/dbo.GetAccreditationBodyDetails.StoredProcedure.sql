USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAccreditationBodyDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-29
-- Description:	Get accreditation body
-- =============================================
CREATE PROCEDURE [dbo].[GetAccreditationBodyDetails]
	-- Add the parameters for the stored procedure here
	@AccreditationBodyID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[MDAccreditationBody] WITH (NOLOCK)
	WHERE [AccreditationBodyID] = @AccreditationBodyID
END

GO
