USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestAddress]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date: 2015-06-29
-- Description:	Remove created state address request
-- Usage:		EXEC dbo.[DeleteRequestAddress] 1
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestAddress]
    @RequestAddressID INT
   ,@RequestRemovedOut BIT OUTPUT
AS
    BEGIN
        SET NOCOUNT ON;

        SET @RequestRemovedOut = 0

        DECLARE
            @RequestID INT
           ,@RequestDetailID INT
           ,@RequestSupplierIdentificationID INT
           ,@ErrorMessage NVARCHAR(4000)
           ,@ErrorSeverity INT
           ,@ErrorState INT

        BEGIN TRY
            BEGIN TRANSACTION
		--Get relevant Data
            SELECT
                @RequestDetailID = C.[RequestDetailID]
               ,@RequestID = C.[RequestID]
               ,@RequestSupplierIdentificationID = F.[RequestSupplierIdentificationID]
            FROM
                [dbo].[RequestAddress] A
            INNER JOIN [dbo].[LinkRequestAddress] B ON B.[RequestAddressID] = A.[RequestAddressID]
            INNER JOIN [dbo].[RequestDetail] C ON C.[RequestDetailID] = B.[RequestDetailID]
            INNER JOIN [dbo].[Request] D ON D.[RequestID] = C.[RequestID]
                                            AND D.[RequestStateID] = 1 --Created
            INNER JOIN [dbo].[LinkRequestSupplier] E ON E.[RequestID] = D.[RequestID]
            INNER JOIN [dbo].[RequestSupplierIdentification] F ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
            WHERE
                A.[RequestAddressID] = @RequestAddressID;

            IF EXISTS ( SELECT
                            1
                        FROM
                            [dbo].[RequestDetail]
                        WHERE
                            [RequestID] = @RequestID
                            AND [RequestDetailID] <> @RequestDetailID )
                BEGIN
				-- ****** Dont remove entire request *****--
                    DELETE FROM
                        [dbo].[LinkRequestAddress]
                    WHERE
                        [RequestDetailID] = @RequestDetailID
                        AND [RequestAddressID] = @RequestAddressID;
                    DELETE FROM
                        [dbo].[LinkRequestSupplierAddress]
                    WHERE
                        [RequestAddressID] = @RequestAddressID
                        AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
                    DELETE FROM
                        [dbo].[RequestAddress]
                    WHERE
                        [RequestAddressID] = @RequestAddressID;
                    DELETE FROM
                        [dbo].[RequestDetail]
                    WHERE
                        [RequestDetailID] = @RequestDetailID;
                END
            ELSE
                BEGIN
				-- Remove entire Request
                    DELETE FROM
                        [dbo].[LinkRequestAddress]
                    WHERE
                        [RequestDetailID] = @RequestDetailID
                        AND [RequestAddressID] = @RequestAddressID;
                    DELETE FROM
                        [dbo].[LinkRequestSupplierAddress]
                    WHERE
                        [RequestAddressID] = @RequestAddressID
                        AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
                    DELETE FROM
                        [dbo].[LinkRequestSupplier]
                    WHERE
                        [RequestID] = @RequestID
                        AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

                    DELETE FROM
                        [dbo].[RequestAddress]
                    WHERE
                        [RequestAddressID] = @RequestAddressID;
                    DELETE FROM
                        [dbo].[RequestDetail]
                    WHERE
                        [RequestDetailID] = @RequestDetailID;
                    DELETE FROM
                        [dbo].[LinkRequestSupplierUser]
                    WHERE
                        RequestSupplierIdentificationID = @RequestSupplierIdentificationID
                    DELETE FROM
                        [dbo].[RequestSupplierIdentification]
                    WHERE
                        [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
                    DELETE FROM
                        [dbo].[Request]
                    WHERE
                        [RequestID] = @RequestID;

                    SET @RequestRemovedOut = 1
                END

            COMMIT TRANSACTION;
        END TRY
        BEGIN CATCH
            ROLLBACK TRANSACTION;
			
            SET @ErrorMessage = ERROR_MESSAGE();
            SET @ErrorSeverity = ERROR_SEVERITY();
            SET @ErrorState = ERROR_STATE();

            RAISERROR (@ErrorMessage,
				   @ErrorSeverity,
				   @ErrorState);
            RETURN;
        END CATCH
    END

GO
