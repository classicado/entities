USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSARSTaxErrorStatuses]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Warren Williams
-- Create date: 09/07/2015
-- Description:	Description,The proc will return error messages only based on the syslog table in the msdb database. Based on today's date
-- Parameters:	Expecting SSIS Package Name, default package name SQL Server Agent Job = NotificationSARSTax
-- Filtered:	The stored procedure is filtered to view today's date only
-- =============================================
CREATE PROCEDURE [dbo].[GetSARSTaxErrorStatuses]
(
	@SSISName varchar(250)	
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
      name
	 ,run_date     
	 ,step_id
     ,step_name
     ,message
     ,CASE WHEN run_status = 1 THEN 'Sucsess'
           ELSE CASE WHEN message LIKE '%The step was cancelled%'
                     THEN 'Canceled'
                     ELSE 'Failed'
                END
      END runstatus
   FROM msdb.dbo.sysjobs j  WITH(NOLOCK)
		JOIN msdb.dbo.sysjobhistory jh WITH(NOLOCK) ON j.job_id = jh.job_id
	WHERE run_status <> 1 AND Name = @SSISName AND run_date = CAST(CONVERT(char(8), GETDATE(), 112) as int)
	ORDER BY run_date DESC
END
GO
