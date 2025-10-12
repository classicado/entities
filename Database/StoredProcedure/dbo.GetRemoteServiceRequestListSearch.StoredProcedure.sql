USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRemoteServiceRequestListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RemoteServiceRequest for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRemoteServiceRequestListSearch]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RemoteServiceRequestID],
        [RemoteServiceID],
        [RequestReference],
        [RequestMessage],
        [ResponseMessage],
		[RequestDate]        
	FROM
        [RemoteServiceRequest]  WITH(NOLOCK)
	ORDER BY
		[RequestReference]
END

GO
