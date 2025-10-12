USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDCellNetworks]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDCellNetworks
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDCellNetworks]
    @NetworkID INT
   ,@Description VARCHAR(500)
   ,@NetworkCode VARCHAR(50)
   ,@EventCode VARCHAR(500)
   ,@CountryID INT
   ,@NetworkIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@NetworkID = 0)
        BEGIN
            INSERT INTO [dbo].[MDCellNetworks]
				([Description]
				,[NetworkCode]
				,[EventCode]
				,[CountryID])
            VALUES
				(@Description
				,@NetworkCode
				,@EventCode
				,@CountryID);

            SET @NetworkIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDCellNetworks]
            SET
                [Description] = @Description
                ,[NetworkCode] = @NetworkCode
                ,[EventCode] = @EventCode
                ,[CountryID] = @CountryID
            WHERE
                NetworkID = @NetworkID;

            SET @NetworkIDOut = @NetworkID;
        END
END

GO
