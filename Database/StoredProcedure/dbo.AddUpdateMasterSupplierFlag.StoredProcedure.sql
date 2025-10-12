USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierFlag]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierFlag]
    @MasterSupplierFlagID INT
   ,@SupplierFlagTypeID INT
   ,@Value BIT
   ,@MasterSubsetID INT
   ,@SubsetTypeID INT
   ,@IsActive BIT
   ,@EditDate DATETIME
   ,@EditUser INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@LastValidationDate DATETIME
   ,@Reason nvarchar(MAX) =''
   ,@ReasonRem nvarchar(MAX) =''
   ,@MasterSupplierFlagIDOut INT OUTPUT
   ,@IsEdit BIT OUTPUT
   
AS
BEGIN
    SET NOCOUNT ON;

	IF (@MasterSupplierFlagID IS NULL OR @MasterSupplierFlagID = 0)	
	BEGIN 
					SELECT
							@MasterSupplierFlagID = MasterSupplierFlagID
					FROM
							[dbo].[MasterSupplierFlag] WITH (NOLOCK)
					WHERE
							[MasterSubsetID] = @MasterSubsetID
							AND [SubsetID] = @SubsetTypeID
							AND [SupplierFlagTypeID] = @SupplierFlagTypeID;
	END
		
	
			
	--Check to insert
    IF (@MasterSupplierFlagID IS NULL OR @MasterSupplierFlagID = 0)
        BEGIN
            INSERT INTO [dbo].[MasterSupplierFlag]
				([SupplierFlagTypeID]
				,[Value]
				,[MasterSubsetID]
				,[SubsetID]
				,[IsActive]
				,[EditDate]
				,[EditUser]
				,[CreatedDate]
				,[CreatedUserID]
				,[LastValidationDate]
				,[RestrictionReason]
				,[RemoveReason])
            VALUES
				(@SupplierFlagTypeID
				,@Value
				,@MasterSubsetID
				,@SubsetTypeID
				,@IsActive
				,@EditDate
				,@EditUser
				,@CreatedDate
				,@CreatedUserID
				,@LastValidationDate
				,@Reason
				,@ReasonRem);

            SET @MasterSupplierFlagIDOut = SCOPE_IDENTITY();
            SET @IsEdit = 0;
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterSupplierFlag]
            SET
                 [SupplierFlagTypeID] = @SupplierFlagTypeID
				,[Value] = @Value
                ,[MasterSubsetID] = @MasterSubsetID
                ,[SubsetID] = @SubsetTypeID
                ,[IsActive] = @IsActive
                ,[EditDate] = @EditDate
                ,[EditUser] = @EditUser
				,[RestrictionReason] = @Reason
				,[RemoveReason] = @ReasonRem
                ,[LastValidationDate] = @LastValidationDate
            WHERE
                [MasterSupplierFlagID] = @MasterSupplierFlagID;
    
            SET @MasterSupplierFlagIDOut = @MasterSupplierFlagID;
            SET @IsEdit = 1;
        END
END
GO
