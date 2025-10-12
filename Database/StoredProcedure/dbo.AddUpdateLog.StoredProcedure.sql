USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:           POCO Generator
-- Create date:
-- Description:      Inserts or updates a Log
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLog]
     @LogId Bigint
    ,@Date DATETIME
    ,@IPAddress VARCHAR(20)
    ,@OperatingSystem VARCHAR(100)
    ,@BrowserType VARCHAR(100)
    ,@BrowserVersion VARCHAR(100)
    ,@ScreenResulotion VARCHAR(50)
    ,@Thread VARCHAR(255)
    ,@Level VARCHAR(50)
    ,@Logger VARCHAR(255)
    ,@Message VARCHAR(4000)
    ,@Exception VARCHAR(2000)
    ,@ViewAction VARCHAR(250)
    ,@ServiceAction VARCHAR(250)
    ,@SupplierNumber VARCHAR(11)
    ,@SupplierRequestNumber VARCHAR(11)
    ,@Email VARCHAR(50)
    ,@CellphoneNumber VARCHAR(50)
       ,@RequestSupplierIdentificationID INT
       ,@MasterSupplierIdentificationID INT
    ,@LogIdOut BigInt OUTPUT
AS
    BEGIN
        SET NOCOUNT ON;

              --Only let through certain log terms due to extensive logging
              If @Thread like '%warning%' 
                     or @Thread like '%error%'
                     or @ServiceAction like '%user%'
                     or @ServiceAction like '%activate%'
                     or @ServiceAction like '%add%'
                     or @ServiceAction like '%update%'
                     or @ServiceAction like '%remove%'
                     or @ServiceAction like '%delete%'
                     or @ServiceAction like '%save%'
					 or @ServiceAction like '%BulkXML%'
                     or @Message like '%email%'
                     or @Message like '%suspend%'
                     or @Message like '%logg%'
                     or @Message like '%activate%'
                     or @Message like '%remove%'
                     or @Message like '%delete%'
                     or @Message like '%save%'
                     or @Logger like '%add%'
                     or @Logger like '%update%'
                     or @Logger like '%email%'
                     or @Logger like '%remove%'
                     or @Logger like '%delete%'
                     or @Logger like '%save%'

              BEGIN

                     --Set Supplier Request Number & Supplier Master Number
                     IF (@RequestSupplierIdentificationID) <> 0
                     SELECT 
                            @SupplierRequestNumber = [SupplierRequestNumber] 
                           ,@SupplierNumber = [SupplierNumber]
                     FROM [dbo].[RequestSupplierIdentification] WITH(NOLOCK)
                     WHERE 
                           [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

                     --Set Supplier Master Number
                     IF (@RequestSupplierIdentificationID = 0 AND @MasterSupplierIdentificationID <> 0)
                     SELECT 
                            @SupplierRequestNumber = NULL
                           ,@SupplierNumber = [SupplierNumber]
                     FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK)
                     WHERE 
                           [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

                     --Check to insert
                     IF (@LogId = 0)
                           BEGIN
                                  INSERT INTO [dbo].[Log]
                                         ([Date]
                                         ,[IPAddress]
                                         ,[OperatingSystem]
                                         ,[BrowserType]
                                         ,[BrowserVersion]
                                         ,[ScreenResulotion]
                                         ,[Thread]
                                         ,[Level]
                                         ,[Logger]
                                         ,[Message]
                                         ,[Exception]
                                         ,[ViewAction]
                                         ,[ServiceAction]
                                         ,[SupplierNumber]
                                         ,[SupplierRequestNumber]
                                         ,[Email]
                                         ,[CellphoneNumber])
                                  VALUES
                                         (@Date
                                         ,@IPAddress
                                         ,@OperatingSystem
                                         ,@BrowserType
                                         ,@BrowserVersion
                                         ,@ScreenResulotion
                                         ,@Thread
                                         ,@Level
                                         ,@Logger
                                         ,@Message
                                         ,@Exception
                                         ,@ViewAction
                                         ,@ServiceAction
                                         ,@SupplierNumber
                                         ,@SupplierRequestNumber
                                         ,@Email
                                         ,@CellphoneNumber);

                                  SET @LogIdOut = SCOPE_IDENTITY();
                           END
                     ELSE
                           BEGIN
                                  UPDATE
                                         [dbo].[Log]
                                  SET
                                         [Date] = @Date
                                     ,[IPAddress] = @IPAddress
                                     ,[OperatingSystem] = @OperatingSystem
                                     ,[BrowserType] = @BrowserType
                                     ,[BrowserVersion] = @BrowserVersion
                                     ,[ScreenResulotion] = @ScreenResulotion
                                     ,[Thread] = @Thread
                                     ,[Level] = @Level
                                     ,[Logger] = @Logger
                                     ,[Message] = @Message
                                     ,[Exception] = @Exception
                                     ,[ViewAction] = @ViewAction
                                     ,[ServiceAction] = @ServiceAction
                                     ,[SupplierNumber] = @SupplierNumber
                                     ,[SupplierRequestNumber] = @SupplierRequestNumber
                                     ,[Email] = @Email
                                     ,[CellphoneNumber] = @CellphoneNumber
                                  WHERE
                                         [LogId] = @LogId;

                                  SET @LogIdOut = @LogId
                           END
                     END
                     ELSE
                     BEGIN
                           SET @LogIdOut = 0
                     END
    END


GO
