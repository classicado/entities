USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDUnitMeasure]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Christo Steyn
-- Create date: 
-- Description:	Get the commodity master data
-- =======================================================================

CREATE PROCEDURE [dbo].[GetMDUnitMeasure]
AS
BEGIN
	SET NOCOUNT ON;
			SELECT 
				MDUnitMeasureId
				,[Description]
			FROM [dbo].[MDUnitMeasure]

END
GO
