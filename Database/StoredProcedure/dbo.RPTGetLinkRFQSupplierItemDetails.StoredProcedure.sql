USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetLinkRFQSupplierItemDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
* Author : SINIKIWWE JUMBA
* Editor : ADOLF MAPADIMENG
* Procedure Name: RPTGetLinkRFQSupplierItemDetails
* Description: Retrieves RFQ supplier item details with pricing and grand totals for specified suppliers
* Parameters: 
*    @RFQID - Unique identifier for the RFQ
*    @SupplierNumbers - Comma-separated list of supplier numbers
* Returns: Result set containing supplier item details and grand totals
* Modified: 2025-04-02
*/
Create   PROCEDURE [dbo].[RPTGetLinkRFQSupplierItemDetails] 
(    
    @RFQID UNIQUEIDENTIFIER,  
    @SupplierNumbers varchar(50)
)
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Declare variables for split supplier numbers
    DECLARE @SupplierNumber1 varchar(11),
            @SupplierNumber2 varchar(11),
            @SupplierNumber3 varchar(11)

    -- Create temp table to hold split values
    DECLARE @SplitSuppliers TABLE (
        RowNum int IDENTITY(1,1),
        SupplierNumber varchar(11)
    )

-- Split the comma-separated supplier numbers, order them, and insert into the temp table
INSERT INTO @SplitSuppliers (SupplierNumber)
SELECT VALUE 
FROM dbo.SPLIT_DELIMITED_STRING(@SupplierNumbers, ',')
WHERE RTRIM(LTRIM(VALUE)) <> ''
ORDER BY CAST(SUBSTRING(Value, 5, LEN(Value)) AS INT) ASC;


    -- Assign split values to variables
    SELECT @SupplierNumber1 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 1
    SELECT @SupplierNumber2 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 2
    SELECT @SupplierNumber3 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 3

    -- Main Query
    SELECT DISTINCT 
        RFD.RFQItemDetailId,
        RFD.ItemCode,
        RFD.Description,
        LRF.UnitMeasureId,

        -- Slot 1 Supplier Data (with ISNULL to handle missing data)
        ISNULL((
            SELECT TOP 1 SupplierNumber 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber1
        ), 'N/A') as 'Slot-1-SupplierNumber',

        ISNULL((
            SELECT TOP 1 ItemDetailUnitPrice 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber1
        ), 0) as 'Slot-1-ItemDetailUnitPrice',

        ISNULL((
            SELECT TOP 1 Quantity 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber1
        ), 0) as 'Slot-1-Quantity',

        -- Slot 1 GrandTotal
        ISNULL((
            SELECT SUM(L1.ItemDetailUnitPrice)
            FROM LinkRFQSupplierItemDetail L1 WITH (NOLOCK)
            INNER JOIN LinkRFQItemDetail LRF_Inner WITH (NOLOCK) 
                ON LRF_Inner.LinkRFQItemDetailId = L1.LinkRFQItemDetailID
            WHERE L1.SupplierNumber = @SupplierNumber1
            AND EXISTS (
                SELECT 1 FROM RFQItemDetail RFD_Inner WITH (NOLOCK)
                WHERE RFD_Inner.RFQItemDetailId = LRF_Inner.RFQItemDetailID
            )
        ), 0) as 'Slot-1-GrandTotalPerSupplier',

        -- Slot 2 Supplier Data (with ISNULL to handle missing data)
        ISNULL((
            SELECT TOP 1 SupplierNumber 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber2
        ), 'N/A') as 'Slot-2-SupplierNumber',

        ISNULL((
            SELECT TOP 1 ItemDetailUnitPrice 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber2
        ), 0) as 'Slot-2-ItemDetailUnitPrice',

        ISNULL((
            SELECT TOP 1 Quantity 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber2
        ), 0) as 'Slot-2-Quantity',

        -- Slot 2 GrandTotal
        ISNULL((
            SELECT SUM(L2.ItemDetailUnitPrice)
            FROM LinkRFQSupplierItemDetail L2 WITH (NOLOCK)
            INNER JOIN LinkRFQItemDetail LRF_Inner WITH (NOLOCK) 
                ON LRF_Inner.LinkRFQItemDetailId = L2.LinkRFQItemDetailID
            WHERE L2.SupplierNumber = @SupplierNumber2
            AND EXISTS (
                SELECT 1 FROM RFQItemDetail RFD_Inner WITH (NOLOCK)
                WHERE RFD_Inner.RFQItemDetailId = LRF_Inner.RFQItemDetailID
            )
        ), 0) as 'Slot-2-GrandTotalPerSupplier',

        -- Slot 3 Supplier Data (with ISNULL to handle missing data)
        ISNULL((
            SELECT TOP 1 SupplierNumber 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber3
        ), 'N/A') as 'Slot-3-SupplierNumber',

        ISNULL((
            SELECT TOP 1 ItemDetailUnitPrice 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber3
        ), 0) as 'Slot-3-ItemDetailUnitPrice',

        ISNULL((
            SELECT TOP 1 Quantity 
            FROM LinkRFQSupplierItemDetail WITH (NOLOCK)
            WHERE LinkRFQItemDetailID = LRF.LinkRFQItemDetailId 
            AND SupplierNumber = @SupplierNumber3
        ), 0) as 'Slot-3-Quantity',

        -- Slot 3 GrandTotal
        ISNULL((
            SELECT SUM(L3.ItemDetailUnitPrice)
            FROM LinkRFQSupplierItemDetail L3 WITH (NOLOCK)
            INNER JOIN LinkRFQItemDetail LRF_Inner WITH (NOLOCK) 
                ON LRF_Inner.LinkRFQItemDetailId = L3.LinkRFQItemDetailID
            WHERE L3.SupplierNumber = @SupplierNumber3
            AND EXISTS (
                SELECT 1 FROM RFQItemDetail RFD_Inner WITH (NOLOCK)
                WHERE RFD_Inner.RFQItemDetailId = LRF_Inner.RFQItemDetailID
            )
        ), 0) as 'Slot-3-GrandTotalPerSupplier' ,

		 MD.Description as 'UnitMeasureDescription'

    FROM 
        RFQItemDetail RFD WITH (NOLOCK)
        INNER JOIN LinkRFQItemDetail LRF WITH (NOLOCK) 
            ON LRF.RFQItemDetailID = RFD.RFQItemDetailId

	   -- Join MDUnitMeasure to get the Description
        LEFT JOIN MDUnitMeasure MD WITH (NOLOCK)
            ON LRF.UnitMeasureId = MD.MDUnitMeasureId
    WHERE 
        LRF.CSDRFQCode = @RFQID
    ORDER BY 
        RFD.RFQItemDetailId;

END
GO
