USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDPreferredCommunicationMethod]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDPreferredCommunicationMethod
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDPreferredCommunicationMethod]
    @PreferredCommunicationMethodID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@PreferredCommunicationMethodIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@PreferredCommunicationMethodID = 0)
        BEGIN
            INSERT  INTO [dbo].[MDPreferredCommunicationMethod]
                    ([Name]
                    ,[Code]
                    ,[IsActive]
                    ,[EffectiveDate])
            VALUES
                    (@Name
                    ,@Code
                    ,@IsActive
                    ,@EffectiveDate);

            SET @PreferredCommunicationMethodIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDPreferredCommunicationMethod]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [PreferredCommunicationMethodID] = @PreferredCommunicationMethodID;

            SET @PreferredCommunicationMethodIDOut = @PreferredCommunicationMethodID;
        END
END

GO
