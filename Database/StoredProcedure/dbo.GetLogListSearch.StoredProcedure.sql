USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLogListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all Log for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLogListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        LogId,
		Date,
        IPAddress,
        OperatingSystem,
        BrowserType,
        BrowserVersion,
        ScreenResulotion,
        Thread,
        Level,
        Logger,
        Message,
        Exception,
        ViewAction,
        ServiceAction,
        SupplierNumber,
        SupplierRequestNumber,
        Email,
        CellphoneNumber
        
	FROM
        Log WITH(NOLOCK)
	WHERE
		(
			Message Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Message
END

GO
