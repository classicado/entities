USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestBBBEEDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-09-07
-- Description:	Remove RequestBBBEEDetails & dependants
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestBBBEEDetails] 
	@RequestBBBEEDetailsID INT
AS
BEGIN
    -- B-BBEE --
    DELETE RBDB
    FROM
	   [dbo].[RequestBBBEEDemographicsBreakdownDetails] RBDB
	   INNER JOIN [RequestBBBEEGenderClassificationDetails] RBGC
	   ON RBGC.[RequestBBBEEGenderClassificationID] = RBDB.[RequestBBBEEGenderClassificationID]
	   INNER JOIN [RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = RBGC.[RequestBBBEEDetailsID]
	   INNER JOIN [LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE RBGC
    FROM
	   [dbo].[RequestBBBEEGenderClassificationDetails] RBGC
	   INNER JOIN [RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = RBGC.[RequestBBBEEDetailsID]
	   INNER JOIN [LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE RERD
    FROM
	   [dbo].[RequestBBBEEEquityRaceDemographic] RERD
	   INNER JOIN [RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = RERD.[RequestBBBEEDetailsID]
	   INNER JOIN [LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE RBE
    FROM
	   [dbo].[RequestBBBEEElements] RBE
	   INNER JOIN [RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = RBE.[RequestBBBEEDetailsID]
	   INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE LRSBD
    FROM
	   [dbo].[LinkRequestSupplierBBBEEDetails] LRSBD
	   INNER JOIN [RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = LRSBD.[RequestBBBEEDetailsID]
	   INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE RBSD
    FROM
	   [dbo].[RequestBBBEESBDDetails] RBSD
	   INNER JOIN [dbo].[RequestBBBEEDetails] RB
	   ON RB.[RequestBBBEEDetailsID] = RBSD.[RequestBBBEEDetailsID]
	   INNER JOIN [dbo].[LinkRequestBBBEEDetails] LRBD
	   ON LRBD.[RequestBBBEEDetailsID] = RB.[RequestBBBEEDetailsID]
    WHERE
	   RB.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE LRBD
    FROM
	   [dbo].[LinkRequestBBBEEDetails] LRBD
    WHERE
	   LRBD.[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;

    DELETE FROM [RequestBBBEEDetails] WHERE [RequestBBBEEDetailsID] = @RequestBBBEEDetailsID;
END

GO
