USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDCellNetworkNumberPrefix]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDCellNetworkNumberPrefix
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDCellNetworkNumberPrefix]
    @NumberPrefixID INT
   ,@NetworkID INT
   ,@Prefix VARCHAR(100)
   ,@NumberPrefixIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@NumberPrefixID = 0)
        BEGIN
            INSERT  INTO [dbo].[MDCellNetworkNumberPrefix]
				([NetworkID], [Prefix])
            VALUES
				(@NetworkID, @Prefix);

            SET @NumberPrefixIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDCellNetworkNumberPrefix]
            SET
                [NetworkID] = @NetworkID
                ,[Prefix] = @Prefix
            WHERE
                NumberPrefixID = @NumberPrefixID;

            SET @NumberPrefixIDOut = @NumberPrefixID;
        END
END

GO
