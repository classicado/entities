USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterSupplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-04-28
-- Description:	Delete master records from CSD
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterSupplier]
@SupplierNumber VARCHAR(11)
AS
BEGIN
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SET NOCOUNT ON;

    DECLARE
        @RequestID INT
        ,@MasterSupplierIdentificationID INT
        ,@ErrorMessage NVARCHAR(4000)
        ,@ErrorSeverity INT
        ,@ErrorState INT;

    BEGIN TRY
        BEGIN TRANSACTION;
        SET @MasterSupplierIdentificationID = (SELECT 
		                                             [MasterSupplierIdentificationID]
                                                FROM
													[dbo].[MasterSupplierIdentification]
                                                WHERE
													[SupplierNumber] = @SupplierNumber);

		--------------------------------
		--Delete Request
		--------------------------------
        SELECT
            @RequestID = R.RequestID
        FROM
            [dbo].[RequestSupplierIdentification] RSI
        INNER JOIN [dbo].[MasterSupplierIdentification] MSI ON RSI.[MasterSupplierIdentificationID] = MSI.[MasterSupplierIdentificationID]
        INNER JOIN [dbo].[LinkRequestSupplier] LRS ON LRS.[RequestSupplierIdentificationID] = RSI.[RequestSupplierIdentificationID]
        INNER JOIN [dbo].[Request] R ON R.[RequestID] = LRS.[RequestID]
        INNER JOIN [dbo].[MDRequestState] RS ON RS.[RequestStateID] = R.[RequestStateID]
        WHERE
            MSI.[SupplierNumber] = @SupplierNumber
            AND RS.[Name] <> 'Closed';

        IF (@RequestID > 0)
            BEGIN
                EXEC [dbo].[DeleteRequest] @RequestID;
            END

			--------------------------------
			--Delete Master Tables
			--------------------------------
	
			-- Address --
			DECLARE @LinkMasterSupplierAddress TABLE
            ([MasterSupplierID] INT
            ,[MasterAddressID] INT);

			INSERT INTO @LinkMasterSupplierAddress
            SELECT
                    [MasterSupplierID]
                    ,[MasterAddressID]
                FROM
                    [dbo].[LinkMasterSupplierAddress]
                WHERE
                    [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierAddress]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterAddress]
        WHERE
            [MasterAddressID] IN (SELECT
                                    [MasterAddressID]
                                FROM
                                    @LinkMasterSupplierAddress);

		-- Bank Account --
        DECLARE @LinkMasterBankAccount TABLE
            ([MasterSupplierIdentificationID] INT
            ,[MasterBankAccountID] INT);


        INSERT INTO @LinkMasterBankAccount
        SELECT
            [MasterSupplierIdentificationID]
            ,[MasterBankAccountID]
        FROM
            [dbo].[LinkMasterBankAccount]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterBankAccount]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

		DELETE FROM MasterBankAccountVerificationResponse where
		MasterBankAccountID in (SELECT
                                        [MasterBankAccountID]
                                    FROM
                                        @LinkMasterBankAccount)

        DELETE FROM
            [dbo].[MasterBankAccount]
        WHERE
            [MasterBankAccountID] IN (SELECT
                                        [MasterBankAccountID]
                                    FROM
                                        @LinkMasterBankAccount);

		-- Contacts Table --
        DECLARE @LinkMasterSupplierContact TABLE
        ([MasterContactID] INT
        ,[MasterSupplierID] INT);

        INSERT INTO @LinkMasterSupplierContact
        SELECT
             [MasterContactID]
            ,[MasterSupplierID]
        FROM
            [dbo].[LinkMasterSupplierContact]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierContact]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID
        
		DELETE FROM
            [dbo].[LinkMasterContactUser]
        WHERE
            [MasterContactID] IN (SELECT
                                    [MasterContactID]
                                FROM
                                    @LinkMasterSupplierContact);
        
		DELETE FROM
            [dbo].[LinkMasterContactType]
        WHERE
            [MasterContactID] IN (SELECT
										[MasterContactID]
                                    FROM
										@LinkMasterSupplierContact);


        DELETE FROM
            [dbo].[MasterContact]
        WHERE
            [MasterContactID] IN (SELECT
                                    [MasterContactID]
                                FROM
                                    @LinkMasterSupplierContact);

		-- Ownership Details --
        DECLARE @LinkMasterSupplierOwnership TABLE
			([MasterOwnershipID] INT
			,[MasterSupplierID] INT);

        INSERT INTO @LinkMasterSupplierOwnership
        SELECT
            [MasterOwnershipID]
            ,[MasterSupplierID]
        FROM
            [dbo].[LinkMasterSupplierOwnership]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierOwnership]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterOwnershipDirectorType]
        WHERE
            [MasterOwnershipID] IN (SELECT
										[MasterOwnershipID]
                                    FROM
										@LinkMasterSupplierOwnership);

        DELETE FROM
            [dbo].[MasterOwnership]
        WHERE
            [MasterOwnershipID] IN (SELECT
										[MasterOwnershipID]
                                    FROM
										@LinkMasterSupplierOwnership);

		-- TAX --
        DECLARE @LinkMasterSupplierTax TABLE
            ([MasterTaxID] INT
            ,[MasterSupplierID] INT);

        INSERT  INTO @LinkMasterSupplierTax
        SELECT
            [MasterTaxID]
            ,[MasterSupplierID]
        FROM
            [dbo].[LinkMasterSupplierTax]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierTax]
        WHERE
            [MasterSupplierID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterTax]
        WHERE
            [MasterTaxID] IN (SELECT
                                [MasterTaxID]
                            FROM
                                @LinkMasterSupplierTax);

		-- Association --
        DELETE FROM
            [dbo].[MasterSupplierAssociation]
        WHERE
            [MasterSupplierIdentificationIDRequested] = @MasterSupplierIdentificationID;
        
		DELETE FROM
            [dbo].[MasterSupplierAssociation]
        WHERE
            [MasterSupplierIdentificationIDRequestor] = @MasterSupplierIdentificationID;

		-- Commodities --
        DECLARE @LinkMasterSupplierCommodity TABLE
        ([MasterSupplierIdentificationID] INT
        ,[MasterCommodityID] INT);

        INSERT INTO @LinkMasterSupplierCommodity
        SELECT
            [MasterSupplierIdentificationID]
            ,[MasterCommodityID]
        FROM
            [dbo].[LinkMasterSupplierCommodity]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DECLARE @MasterCommodityGroup TABLE
        ([MasterCommodityGroupID] INT
        ,[MasterCommodityID] INT
        ,[SegmentID] INT);

        INSERT INTO @MasterCommodityGroup
        SELECT
            [MasterCommodityGroupID]
            ,[MasterCommodityID]
            ,[SegmentID]
        FROM
            [dbo].[MasterCommodityGroup]
        WHERE
            [MasterCommodityID] IN (SELECT
										[MasterCommodityID]
                                    FROM
										@LinkMasterSupplierCommodity);

        DELETE FROM
            [LinkMasterSupplierCommodity]
        WHERE
            MasterSupplierIdentificationID = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterCommodityGroupItem]
        WHERE
            MasterCommodityGroupID IN (SELECT
											[MasterCommodityGroupID]
                                        FROM
											@MasterCommodityGroup);

        DELETE FROM
            [dbo].[MasterCommodityGroup]
        WHERE
            MasterCommodityID IN (SELECT
										[MasterCommodityID]
                                   FROM
										@MasterCommodityGroup);

        DELETE FROM
            [dbo].[MasterCommodityLocation]
        WHERE
            [MasterCommodityID] IN (SELECT
                                    [MasterCommodityID]
                                    FROM
										@MasterCommodityGroup);

        DELETE FROM
            [dbo].[MasterCommodityProvince]
        WHERE
            [MasterCommodityID] IN (SELECT
										[MasterCommodityID]
                                    FROM
										@MasterCommodityGroup);

        DELETE FROM
            [dbo].[MasterCommodity]
        WHERE
            [MasterCommodityID] IN (SELECT
										[MasterCommodityID]
                                    FROM
										@MasterCommodityGroup);
	

		-- Notifications --
        DECLARE @LinkMasterSupplierNotification TABLE
        ([MasterSupplierIdentificationID] INT
        ,[MasterNotificationID] INT);

        INSERT INTO @LinkMasterSupplierNotification
        SELECT
            [MasterSupplierIdentificationID]
            ,[MasterNotificationID]
        FROM
            [dbo].[LinkMasterSupplierNotification]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierNotification]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterNotification]
        WHERE
            [MasterNotificationID] IN (SELECT
											[MasterNotificationID]
                                        FROM
											@LinkMasterSupplierNotification);

		-- Accreditations --
        DECLARE @LinkMasterSupplierAccreditation TABLE
		([MasterSupplierIdentificationID] INT
		,[MasterAccreditationID] INT);

        INSERT INTO @LinkMasterSupplierAccreditation
        SELECT
            [MasterSupplierIdentificationID]
            ,[MasterAccreditationID]
        FROM
            [dbo].[LinkMasterSupplierAccreditation]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierAccreditation]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterAccreditation]
        WHERE
            [MasterAccreditationID] IN (SELECT
											[MasterAccreditationID]
                                        FROM
											@LinkMasterSupplierAccreditation);

		-- Supplier Flags --
        DECLARE @LinkMasterSupplierSupplierFlag TABLE
        ([MasterSupplierFlagID] INT
        ,[MasterSupplierIdentificationID] INT);

		INSERT INTO @LinkMasterSupplierSupplierFlag
        SELECT
            [MasterSupplierFlagID]
            ,[MasterSupplierIdentificationID]
        FROM
            [dbo].[LinkMasterSupplierSupplierFlag]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierSupplierFlag]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterSupplierFlag]
        WHERE
            [MasterSupplierFlagID] IN (SELECT
											[MasterSupplierFlagID]
                                        FROM
											@LinkMasterSupplierSupplierFlag);

		-- B-BBEE --
        DECLARE @LinkMasterSupplierBBBEEDetails TABLE
        ([MasterSupplierIdentificationID] INT
        ,[MasterBBBEEDetailsID] INT);

        INSERT INTO @LinkMasterSupplierBBBEEDetails
        SELECT
             [MasterSupplierIdentificationID]
            ,[MasterBBBEEDetailsID]
        FROM
            [dbo].[LinkMasterSupplierBBBEEDetails]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[LinkMasterSupplierBBBEEDetails]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
		         
	   DELETE MBDB
	   FROM [dbo].[MasterBBBEEDemographicsBreakdownDetails] MBDB
		   INNER JOIN [dbo].[MasterBBBEEGenderClassificationDetails] MBGC 
			 ON MBGC.[MasterBBBEEGenderClassificationID] = MBDB.[MasterBBBEEGenderClassificationID]
        WHERE
            MBGC.[MasterBBBEEDetailsID] IN (SELECT
											MasterBBBEEDetailsID
                                        FROM
											@LinkMasterSupplierBBBEEDetails);
        DELETE FROM
            [dbo].[MasterBBBEEGenderClassificationDetails]
        WHERE
            [MasterBBBEEDetailsID] IN (SELECT
											MasterBBBEEDetailsID
                                        FROM
											@LinkMasterSupplierBBBEEDetails);

        DELETE FROM
            [dbo].[MasterBBBEESBDDetails]
        WHERE
            [MasterBBBEEDetailsID] IN (SELECT
											MasterBBBEEDetailsID
                                        FROM
											@LinkMasterSupplierBBBEEDetails);
											        
		DELETE FROM
            [dbo].[MasterBBBEEDetails]
        WHERE
            [MasterBBBEEDetailsID] IN (SELECT
											[MasterBBBEEDetailsID]
                                        FROM
											@LinkMasterSupplierBBBEEDetails);
		-- Industry Classification Detais --
		DELETE FROM 
			[dbo].[MasterIndustryClassification]
		WHERE 
			[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

		-- User Details
        DELETE FROM
            [dbo].[LinkMasterSupplierUser]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

		-- Supplier details --
        DELETE FROM
            [dbo].[LinkMasterSupplierIdentification]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        DELETE FROM
            [dbo].[MasterSupplierDetail]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

		-- SI Details --
        DELETE FROM
            [dbo].[MasterSupplierIdentification]
        WHERE
            [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
			
        SET @ErrorMessage = ERROR_MESSAGE();
        SET @ErrorSeverity = ERROR_SEVERITY();
        SET @ErrorState = ERROR_STATE();

        RAISERROR (@ErrorMessage,@ErrorSeverity,@ErrorState);
        RETURN;
    END CATCH
END
GO
