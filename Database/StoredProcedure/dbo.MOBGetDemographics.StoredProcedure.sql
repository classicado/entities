USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetDemographics]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 17 March 2017
-- Description:	Gets the number of registered demographics 
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetDemographics] 
	
AS
BEGIN
select
	SUM(Youth) AS 'Youth',
	SUM(Military) AS 'Military',
	SUM([Disabled]) AS 'Disabled'
from 
	vMOBSupplierOwnershipNatural 
END

GO
