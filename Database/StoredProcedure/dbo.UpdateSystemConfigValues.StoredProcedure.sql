USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSystemConfigValues]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTRFQ] 3227, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTRFQ] 3227 
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSystemConfigValues]
   @TempTable AS dbo.SystemConfigurationUDT READONLY,
   @configBuild nvarchar (250)
AS
BEGIN
	UPDATE
		SC
	SET
		SC.Value = S.mvalue
	FROM
		SystemConfiguration SC
		INNER JOIN @TempTable S
		ON SC.[Key]  = S.mkey
	Where SC.ConfigBuild = @configBuild
END

GO
