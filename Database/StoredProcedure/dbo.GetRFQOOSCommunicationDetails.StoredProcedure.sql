USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQOOSCommunicationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date: 2025-08-06 11:25:02
-- Description:	Selects the details for the specified RFQOOSCommunication
-- =============================================
CREATE       PROCEDURE [dbo].[GetRFQOOSCommunicationDetails]
(
    @RFQID int
)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        [RFQOOSCommunicationID],
        [RFQID],
        [Description],
        [CreatedUserID],
        [EditedUserID],
        [CreatedByUserEmail],
        [CreatedDate],
        [EditedByUserEmail],
        [EditedDate],
        [DeletedByUserEmail],
        [DeletedDate],
        [IsDeleted]
    FROM [dbo].[RFQOOSCommunication]
    WHERE [RFQID] = @RFQID
END
GO
