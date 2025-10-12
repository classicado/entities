USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCellNetworkLocal]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/02/29
-- Description:	Check if Cellphone Number is local
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCellNetworkLocal]
	 @CellphoneNumber VARCHAR(50)
	,@IsLocalOut BIT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	SET @CellphoneNumber = REPLACE(REPLACE(REPLACE(REPLACE(@CellphoneNumber, '-', ''), ')', ''), '(', ''), ' ', '')

	IF EXISTS (SELECT TOP 1 1 
				FROM
					[dbo].[MDCellNetworkNumberPrefix] WITH(NOLOCK)
				WHERE
					(CHARINDEX([Prefix], @CellphoneNumber) = 1))
		SET @IsLocalOut = 1;
	ELSE
		SET @IsLocalOut = 0;
END

GO
