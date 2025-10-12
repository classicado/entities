USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactDetailsDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified ContactDetails
-- Usage: EXEC [dbo].[GetContactDetailsDetails] 1
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]

-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
-- =============================================
CREATE PROCEDURE [dbo].[GetContactDetailsDetails]
    @ContactDetailsID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
		 [ContactDetailsID]
		,[UserID]
		,[RequestContactID]
		,[Email]
		,[Name]
		,[Surname]
		,[TelephoneNumber]
		,[CellphoneNumber]
		,[FaxNumber]
		,[TollFreeNumber]
		,[WebsiteAddress]
		,[CreatedUserID]
		,[CreateDate]
		,[EditUserID]
		,[EditDate]
		,ISNULL([IDTypeID], 0) AS [IDTypeID]
		,[SAIDNumber]
		,[ForeignIDNumber]
		,[ForeignPassportNumber]
		,[WorkPermit]
    FROM
        [dbo].[ContactDetails] WITH(NOLOCK)
    WHERE
        [ContactDetailsID] = @ContactDetailsID;
END
GO
