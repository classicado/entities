USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SoftDeleteRFQOOSCommunication]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date: 2025-08-06 11:25:02
-- Description:	Soft deletes the specified RFQOOSCommunication
-- =============================================
CREATE     PROCEDURE [dbo].[SoftDeleteRFQOOSCommunication]
(
    @RFQOOSCommunicationID int,
    @DeletedByUserEmail VARCHAR(300),
    @IsDeleted BIT
)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [dbo].[RFQOOSCommunication]
    SET
        [IsDeleted] = @IsDeleted,
        [DeletedDate] = GETDATE(),
        [DeletedByUserEmail] = @DeletedByUserEmail
    WHERE [RFQOOSCommunicationID] = @RFQOOSCommunicationID
END
GO
