USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetLinkRFQSupplierGrandTotals]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
* Author      : SINIKIWE JUMBA
* Editor      : ADOLF MAPADIMENG
* Procedure Name: RPTGetLinkRFQSupplierGrandTotals
* Description : 
*   Retrieves grand totals for specified suppliers in an RFQ by summing unit price (from LinkRFQSupplierItemDetail)
*   multiplied by quantity (from LinkRFQItemDetail).
*
* Parameters: 
*   @RFQID            - UNIQUEIDENTIFIER: Unique identifier for the RFQ.
*   @SupplierNumbers  - VARCHAR(50): Comma-separated list of supplier numbers (up to 3 suppliers).
*
* Returns: 
*   Single row containing:
*   - Grand totals for up to three suppliers in the specified RFQ.
*
* Modified: 2024-04-02
*/
CREATE   PROCEDURE [dbo].[RPTGetLinkRFQSupplierGrandTotals]
(
    @RFQID UNIQUEIDENTIFIER,  
    @SupplierNumbers VARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    -- Declare variables for split supplier numbers
    DECLARE @SupplierNumber1 VARCHAR(11),
            @SupplierNumber2 VARCHAR(11),
            @SupplierNumber3 VARCHAR(11);

    -- Create a temp table to hold split supplier numbers
    DECLARE @SplitSuppliers TABLE (
        RowNum INT IDENTITY(1,1),
        SupplierNumber VARCHAR(11)
    );

-- Split the comma-separated supplier numbers, order them, and insert into the temp table
INSERT INTO @SplitSuppliers (SupplierNumber)
SELECT VALUE 
FROM dbo.SPLIT_DELIMITED_STRING(@SupplierNumbers, ',')
WHERE RTRIM(LTRIM(VALUE)) <> ''
ORDER BY CAST(SUBSTRING(Value, 5, LEN(Value)) AS INT) ASC;



    -- Assign split values to variables
    SELECT @SupplierNumber1 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 1;
    SELECT @SupplierNumber2 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 2;
    SELECT @SupplierNumber3 = SupplierNumber 
    FROM @SplitSuppliers WHERE RowNum = 3;

    -- Return aggregated grand totals for up to three suppliers
    SELECT 
        ISNULL((
            SELECT SUM(L1.ItemDetailUnitPrice * LI.Quantity)
            FROM LinkRFQSupplierItemDetail L1 WITH (NOLOCK) -- L1 refers to the first supplier's data
            INNER JOIN LinkRFQItemDetail LI WITH (NOLOCK) 
                ON LI.LinkRFQItemDetailId = L1.LinkRFQItemDetailId
            WHERE L1.SupplierNumber = @SupplierNumber1 
            AND LI.CSDRFQCode = @RFQID
        ), 0) AS 'Supplier1_GrandTotal',

        ISNULL((
            SELECT SUM(L2.ItemDetailUnitPrice * LI.Quantity)
            FROM LinkRFQSupplierItemDetail L2 WITH (NOLOCK) -- L2 refers to the second supplier's data
            INNER JOIN LinkRFQItemDetail LI WITH (NOLOCK) 
                ON LI.LinkRFQItemDetailId = L2.LinkRFQItemDetailId
            WHERE L2.SupplierNumber = @SupplierNumber2 
            AND LI.CSDRFQCode = @RFQID
        ), 0) AS 'Supplier2_GrandTotal',

        ISNULL((
            SELECT SUM(L3.ItemDetailUnitPrice * LI.Quantity)
            FROM LinkRFQSupplierItemDetail L3 WITH (NOLOCK) -- L3 refers to the third supplier's data
            INNER JOIN LinkRFQItemDetail LI WITH (NOLOCK) 
                ON LI.LinkRFQItemDetailId = L3.LinkRFQItemDetailId
            WHERE L3.SupplierNumber = @SupplierNumber3 
            AND LI.CSDRFQCode = @RFQID
        ), 0) AS 'Supplier3_GrandTotal';
END;
GO
