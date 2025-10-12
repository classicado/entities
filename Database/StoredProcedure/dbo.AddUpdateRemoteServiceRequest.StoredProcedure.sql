USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRemoteServiceRequest]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RemoteServiceRequest
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRemoteServiceRequest]
    @RemoteServiceRequestID Bigint
   ,@RemoteServiceID INT
   ,@RequestReference UNIQUEIDENTIFIER
   ,@RequestMessage TEXT
   ,@ResponseMessage TEXT
   ,@RequestDate DATETIME
   ,@RequestFailed BIT
   ,@ExceptionMessage TEXT
   ,@ServiceURL VARCHAR(255)
   ,@RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@RemoteServiceRequestIDOut Bigint OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RemoteServiceRequestID = 0)
        BEGIN
            INSERT  INTO [dbo].[RemoteServiceRequest]
                    ([RemoteServiceID]
                    ,[RequestReference]
                    ,[RequestMessage]
                    ,[ResponseMessage]
                    ,[RequestDate]
                    ,[RequestFailed]
                    ,[ExceptionMessage]
					,[ServiceURL]
					,[RequestSupplierIdentificationID]
					,[MasterSupplierIdentificationID])
            VALUES
                    (@RemoteServiceID
                    ,@RequestReference
                    ,@RequestMessage
                    ,@ResponseMessage
                    ,@RequestDate
                    ,@RequestFailed
                    ,@ExceptionMessage
					,@ServiceURL
					,@RequestSupplierIdentificationID
					,@MasterSupplierIdentificationID);

            SET @RemoteServiceRequestIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RemoteServiceRequest]
            SET
                [RemoteServiceID] = @RemoteServiceID
                ,[RequestReference] = @RequestReference
                ,[RequestMessage] = @RequestMessage
                ,[ResponseMessage] = @ResponseMessage
                ,[RequestDate] = @RequestDate
                ,[RequestFailed] = @RequestFailed
                ,[ExceptionMessage] = @ExceptionMessage
				,[ServiceURL] = @ServiceURL
				,[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
				,[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
            WHERE
                [RemoteServiceRequestID] = @RemoteServiceRequestID;

            SET @RemoteServiceRequestIDOut = @RemoteServiceRequestID;
        END
END
GO
