USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSupplierFlag]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateRequestSupplierFlag]
     @SupplierFlagTypeID INT
    ,@Value BIT
    ,@RequestSubsetID INT
    ,@MasterSubsetID INT
    ,@SubsetTypeID INT
    ,@IsActive BIT
    ,@EditDate DATETIME
    ,@EditUser INT
    ,@CreatedDate DATETIME
    ,@CreatedUserID INT
    ,@MasterSupplierFlagID INT
	,@LastValidationDate Datetime
	,@Reason nvarchar(MAX) =''
    ,@ReasonRem nvarchar(MAX) =''
	,@AddNew bit = 0
	,@RequestSupplierFlagIDOut INT OUTPUT
    ,@IsEdit BIT OUTPUT
	,@SubmitDate DATETIME = null
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	DECLARE @OLDFlag BIT;
    DECLARE @RequestSupplierFlagID INT;

IF (@SupplierFlagTypeID = 2) 
BEGIN 
	 IF (@AddNew = 1) 
	 BEGIN
			IF (@MasterSubsetID > 0)
				BEGIN
					--Check if there is a master record
					SELECT
						@MasterSupplierFlagID = [MasterSupplierFlagID]
					FROM
						[dbo].[MasterSupplierFlag] WITH (NOLOCK)
					WHERE
						[MasterSubsetID] = @MasterSubsetID
						AND [SubsetID] = @SubsetTypeID
						AND [SupplierFlagTypeID] = @SupplierFlagTypeID;
				END
			ELSE
				SET @MasterSupplierFlagID = 0;

	 		INSERT INTO [dbo].[RequestSupplierFlag]
					([SupplierFlagTypeID]
					,[Value]
					,[RequestSubsetID]
					,[MasterSubsetID]
					,[SubsetID]
					,[IsActive]
					,[EditDate]
					,[EditUser]
					,[CreatedDate]
					,[CreatedUserID]
					,[LastValidationDate]
					,[MasterSupplierFlagID]
					,[SubmitDate]
					,[RestrictionReason]
					,[RemoveReason])
				VALUES
					(@SupplierFlagTypeID
					,@Value
					,@RequestSubsetID
					,@MasterSubsetID
					,@SubsetTypeID
					,@IsActive
					,@EditDate
					,@EditUser
					,@CreatedDate
					,@CreatedUserID
					,@LastValidationDate
					,@MasterSupplierFlagID
					,@SubmitDate
					,@Reason
					,@ReasonRem);

			SET @RequestSupplierFlagIDOut = SCOPE_IDENTITY();
			SET @IsEdit = 0;
	 END 	 
	 ELSE 
		BEGIN 

				IF (@RequestSupplierFlagID IS NULL OR @RequestSupplierFlagID = 0)
					BEGIN
						--Check if there is already a request record for this flag
						SELECT
							@RequestSupplierFlagID = [RequestSupplierFlagID]
						FROM
							[dbo].[RequestSupplierFlag] WITH (NOLOCK)
						WHERE
							[RequestSubsetID] = @RequestSubsetID
							AND [MasterSubsetID] = @MasterSubsetID
							AND [SubsetID] = @SubsetTypeID
							AND [SupplierFlagTypeID] = @SupplierFlagTypeID
					END

					 UPDATE
						 [dbo].[RequestSupplierFlag]
						 SET 						
								 [IsActive] = @IsActive
								,[EditDate] = @EditDate
								,[EditUser] = @EditUser
								,[LastValidationDate] = @LastValidationDate
								,[MasterSupplierFlagID] = @MasterSupplierFlagID
								,[SubmitDate] = @SubmitDate
							WHERE
								[RequestSubsetID] = @RequestSubsetID
								AND [MasterSubsetID] = @MasterSubsetID
								AND [SubsetID] = @SubsetTypeID
								AND [SupplierFlagTypeID] = @SupplierFlagTypeID;
    
							SET @RequestSupplierFlagIDOut = @RequestSupplierFlagID;
							SET @IsEdit = 1;
		END 

END
ELSE
BEGIN

		IF (@RequestSupplierFlagID IS NULL OR @RequestSupplierFlagID = 0)
			BEGIN
				--Check if there is already a request record for this flag
				SELECT
					@RequestSupplierFlagID = [RequestSupplierFlagID]
				FROM
					[dbo].[RequestSupplierFlag] WITH (NOLOCK)
				WHERE
					[RequestSubsetID] = @RequestSubsetID
					AND [MasterSubsetID] = @MasterSubsetID
					AND [SubsetID] = @SubsetTypeID
					AND [SupplierFlagTypeID] = @SupplierFlagTypeID
			END
	
		--Check to insert
		IF (@RequestSupplierFlagID IS NULL OR @RequestSupplierFlagID = 0)
		BEGIN
            IF (@MasterSubsetID > 0)
						BEGIN
							--Check if there is a master record
							SELECT
								@MasterSupplierFlagID = [MasterSupplierFlagID]
							FROM
								[dbo].[MasterSupplierFlag] WITH (NOLOCK)
							WHERE
								[MasterSubsetID] = @MasterSubsetID
								AND [SubsetID] = @SubsetTypeID
								AND [SupplierFlagTypeID] = @SupplierFlagTypeID;
						END
			ELSE

			SET @MasterSupplierFlagID = 0;

			INSERT INTO [dbo].[RequestSupplierFlag]
				([SupplierFlagTypeID]
				,[Value]
				,[RequestSubsetID]
				,[MasterSubsetID]
				,[SubsetID]
				,[IsActive]
				,[EditDate]
				,[EditUser]
				,[CreatedDate]
				,[CreatedUserID]
				,[LastValidationDate]
				,[MasterSupplierFlagID]
				,[SubmitDate]
				,[RestrictionReason]
				,[RemoveReason])
			VALUES
				(@SupplierFlagTypeID
				,@Value
				,@RequestSubsetID
				,@MasterSubsetID
				,@SubsetTypeID
				,@IsActive
				,@EditDate
				,@EditUser
				,@CreatedDate
				,@CreatedUserID
				,@LastValidationDate
				,@MasterSupplierFlagID
				,@SubmitDate
				,@Reason
				,@ReasonRem);

			SET @RequestSupplierFlagIDOut = SCOPE_IDENTITY();
			SET @IsEdit = 0;
	  END
ELSE
			BEGIN
        UPDATE
            [dbo].[RequestSupplierFlag]
		SET 
			 [Value] = @Value
			,[IsActive] = @IsActive
            ,[EditDate] = @EditDate
            ,[EditUser] = @EditUser
			,[LastValidationDate] = @LastValidationDate
            ,[MasterSupplierFlagID] = @MasterSupplierFlagID
			,[SubmitDate] = @SubmitDate
		WHERE
            [RequestSubsetID] = @RequestSubsetID
            AND [MasterSubsetID] = @MasterSubsetID
            AND [SubsetID] = @SubsetTypeID
			AND [SupplierFlagTypeID] = @SupplierFlagTypeID;
    
        SET @RequestSupplierFlagIDOut = @RequestSupplierFlagID;
		SET @IsEdit = 1;
	END
END
END
GO
