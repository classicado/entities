USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCIPCAddressExists_test]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Mboniseni Thethwayo
-- Create date: 2024-076-21
-- Description:	Check if CIPC address allready Exists
-- =============================================
CREATE  PROCEDURE [dbo].[GetCIPCAddressExists_test]
    @RequestID INT
   ,@RequestDetailActionID INT
   ,@RequestStateID INT
   ,@CreatedUserID INT
AS
BEGIN
   SELECT * FROM [dbo].[RequestDetail] with (NOLOCK)
   WHERE RequestID = @RequestID
   AND RequestDetailActionID = @RequestDetailActionID
   AND RequestStateID = @RequestStateID
   AND CreatedUserID = @CreatedUserID
END
GO
