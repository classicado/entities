USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTClosedOpenRequest]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTOosUploadsAudit] 3227, NULL, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTOosUploadsAudit] 3227 
-- =============================================
CREATE  PROCEDURE [dbo].[RPTClosedOpenRequest]  
	 @LoggedUser INT = NULL 
	,@StartDate DATETIME= NULL
	,@EndDate DATETIME= NULL
	,@SupplierNumber varchar(13)
	,@RequestedBY varchar(max)
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		select
	       [SupplierNumber]
           ,[LegalName]
           ,(select top 1 Email from ContactDetails where UserID = [RequestClosedBy]) as RequestClosedBy
           ,[RequestClosedDate]
           ,[TaskNumber]
           ,[RequestNumber]
			from [dbo].[ClosedOpenRequestLog]
			where (SupplierNumber = @SupplierNumber or @SupplierNumber IS NULL or @SupplierNumber = '')
			AND (
			(    convert(date,RequestClosedDate , 103) >= convert(date,@StartDate , 103) 
				AND convert(date,RequestClosedDate , 103) <= convert(date,@EndDate , 103) )
				OR  COALESCE(@StartDate,@EndDate) IS NULL
			)
		   AND ([RequestClosedBy] in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@RequestedBY,','))
			OR @RequestedBY = null or @RequestedBY = '')
		
END
GO
