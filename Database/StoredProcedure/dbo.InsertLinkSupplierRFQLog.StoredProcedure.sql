USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[InsertLinkSupplierRFQLog]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   PROCEDURE [dbo].[InsertLinkSupplierRFQLog]
    @LinkSupplierRFQLogData dbo.LinkSupplierRFQLogType READONLY
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.LinkSupplierRFQLog (
        LinkSupplierRFQID,
        RFQID,
        MasterSupplierIdentificationID,
        MDSupplierRFQStatusID,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate,
        Deleted,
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
        Awarded,
        PriceQuoted,
        RFQAwarded,
        RespondToThisRFQ,
        Viewed,
        ReasonForNoResponseID,
        ResponseReceived
    )
    SELECT
        LinkSupplierRFQID,
        RFQID,
        MasterSupplierIdentificationID,
        MDSupplierRFQStatusID,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate,
        Deleted,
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
        Awarded,
        PriceQuoted,
        RFQAwarded,
        RespondToThisRFQ,
        Viewed,
        ReasonForNoResponseID,
        ResponseReceived
    FROM @LinkSupplierRFQLogData;
END;
GO
