USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDAddressType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDAddressType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDAddressType]
     @AddressTypeID INT
    ,@Name NCHAR(20)
	,@Code VARCHAR(10)
	,@IsActive BIT
	,@EffectiveDate DATETIME
    ,@AddressTypeIDOut INT OUTPUT
AS
    BEGIN
        SET NOCOUNT ON;

		--Check to insert
        IF (@AddressTypeID = 0)
            BEGIN

                INSERT INTO [dbo].[MDAddressType]
					([AddressTypeID]
					,[Name]
					,[IsActive]
					,[Code]
					,[EffectiveDate])
				VALUES
					(@AddressTypeID
					,@Name
					,@Code
					,@IsActive
					,@EffectiveDate);

                SET @AddressTypeIDOut = SCOPE_IDENTITY();
            END
        ELSE
            BEGIN
                UPDATE [dbo].[MDAddressType]
                SET
                     [Name] = @Name
					,[Code] = @Code
					,[IsActive] = @IsActive
					,[EffectiveDate] = @EffectiveDate
                WHERE
                    [AddressTypeID] = @AddressTypeID;

                SET @AddressTypeIDOut = @AddressTypeID;
            END
    END

GO
