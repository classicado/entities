USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteIndirectPossibleCollusionBatch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   PROCEDURE [dbo].[DeleteIndirectPossibleCollusionBatch]
AS
BEGIN
    SET NOCOUNT ON;
    -- This stored proc is for delete existing collusion records for all RFQs in the current batch,instead of deleting one by one 
	-- Its for leaning up the IndirectPossibleCollusion table before inserting new records
    DELETE IC
    FROM IndirectPossibleCollusion IC WITH (NOLOCK)
    INNER JOIN #SubmittedRFQs SR ON IC.RFQId = SR.RFQId
    INNER JOIN MasterSupplierIdentification MSI WITH (NOLOCK) ON IC.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID 
    WHERE MSI.SupplierNumber COLLATE Latin1_General_CI_AS = SR.SupplierNumber COLLATE Latin1_General_CI_AS;
END;
GO
