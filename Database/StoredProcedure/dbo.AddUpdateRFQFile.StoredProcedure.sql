USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a RFQFile
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateRFQFile]
(
    @RFQFileID int,
    @RFQID int,
    @FileSize int,
    @FileURL varchar(500),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @IsMandatoryDocument bit,
    @RFQDocumentTypeTitle varchar(500),
    @MDRFQDocumentTypeID int,

    @RFQFileIDOut int Output

)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RFQFileID = 0)
BEGIN

INSERT INTO [dbo].[RFQFile]
(
    [RFQID],
    [FileSize],
    [FileURL],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate],
    [Deleted],

    IsMandatoryDocument,
    RFQDocumentTypeTitle,
    MDRFQDocumentTypeID    
)
VALUES
(
    @RFQID,
    @FileSize,
    @FileURL,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted,
    
    @IsMandatoryDocument,    
    @RFQDocumentTypeTitle,
    @MDRFQDocumentTypeID     
)

SET @RFQFileIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RFQFile]
SET
    [RFQID] = @RFQID,
    [FileSize] = @FileSize,
    [FileURL] = @FileURL,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted,

    IsMandatoryDocument = @IsMandatoryDocument,    
    RFQDocumentTypeTitle = @RFQDocumentTypeTitle,
    MDRFQDocumentTypeID = @MDRFQDocumentTypeID     
    
WHERE
    RFQFileID = @RFQFileID
    

SET @RFQFileIDOut = @RFQFileID

END
END
GO
