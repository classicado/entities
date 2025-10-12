USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplier]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplier
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplier]
    (
     @RequestID INT
    ,@RequestSupplierIdentificationID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;

--Check to insert
        IF NOT EXISTS ( SELECT
                            1
                        FROM
                            [LinkRequestSupplier] WITH(NOLOCK)
                        WHERE
                            RequestID = @RequestID AND
                            RequestSupplierIdentificationID = @RequestSupplierIdentificationID )
            BEGIN

                INSERT  INTO [dbo].[LinkRequestSupplier]
                        ([RequestID]
                        ,[RequestSupplierIdentificationID]
    
                        )
                VALUES
                        (@RequestID
                        ,@RequestSupplierIdentificationID
    
                        )

            END
    END

GO
