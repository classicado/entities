USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkSupplierRFQ]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a LinkSupplierRFQ
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkSupplierRFQ]
(
    @LinkSupplierRFQID int,
    @RFQID int,
    @MasterSupplierIdentificationID int,
    @MDSupplierRFQStatusID int,
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @LinkSupplierRFQIDOut int Output,
    
	@SearchUserID [int] = NULL,
	@RowNumber [bigint]  = NULL,
	@SearchDateTime [datetime] = NULL, 
	@SupplierNumber [varchar](20) = NULL,
	@LegalName [varchar](500) = NULL,
	@TradingName [varchar](500) = NULL,
	@Name [varchar](150) = NULL,
	@Surname [varchar](150) = NULL,
	@EmailAddress [varchar](150) = NULL,
	@CellphoneNumber [varchar](30) = NULL,
	@Handpicked bit = null,
	@MDRFQRemoveSupplierMotivationID int = null,
	@MDRFQIncludeSupplierMotivationID int = null
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@LinkSupplierRFQID = 0)
BEGIN

INSERT INTO [dbo].[LinkSupplierRFQ]
(
    [RFQID],
    [MasterSupplierIdentificationID],
    [MDSupplierRFQStatusID],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate],
    [Deleted],

	SearchUserID,
	RowNumber,
	SearchDateTime,
	SupplierNumber,
	LegalName,
	TradingName,
	Name,
	Surname,
	EmailAddress,
	CellphoneNumber,
	Handpicked,
	MDRFQRemoveSupplierMotivationID,
	MDRFQIncludeSupplierMotivationID
    
)
VALUES
(
    @RFQID,
    @MasterSupplierIdentificationID,
    @MDSupplierRFQStatusID,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted,

	@SearchUserID,
	@RowNumber,
	@SearchDateTime,
	@SupplierNumber,
	@LegalName,
	@TradingName,
	@Name,
	@Surname,
	@EmailAddress,
	@CellphoneNumber,
	@Handpicked,
	@MDRFQRemoveSupplierMotivationID,
	@MDRFQIncludeSupplierMotivationID
    
)

SET @LinkSupplierRFQIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[LinkSupplierRFQ]
SET
    [RFQID] = @RFQID,
    [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID,
    [MDSupplierRFQStatusID] = @MDSupplierRFQStatusID,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted,
	SearchUserID = @SearchUserID,
	RowNumber = @RowNumber,
	SearchDateTime = @SearchDateTime,
	SupplierNumber = @SupplierNumber,
	LegalName = @LegalName,
	TradingName = @TradingName,
	Name = @Name,
	Surname = @Surname,
	EmailAddress = @EmailAddress,
	CellphoneNumber = @CellphoneNumber,
	Handpicked = @Handpicked,
	MDRFQRemoveSupplierMotivationID = @MDRFQRemoveSupplierMotivationID,
	MDRFQIncludeSupplierMotivationID = @MDRFQIncludeSupplierMotivationID
    
WHERE
    LinkSupplierRFQID = @LinkSupplierRFQID
    

SET @LinkSupplierRFQIDOut = @LinkSupplierRFQID

END
END
GO
