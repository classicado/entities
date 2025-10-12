USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTActionLog]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTActionLog] 1, NULL, '2015/08/01', '2016/01/14'
-- =============================================
CREATE PROCEDURE [dbo].[RPTActionLog]
	 @LoggedUser INT
	,@UserID INT = NULL
	,@StartDate DATETIME
	,@EndDate DATETIME
	,@SupplierNumber VARCHAR(11) = NULL
	,@SupplierRequestNumber VARCHAR(11) = NULL
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

    DECLARE @EndDateTime DATETIME
			,@Email VARCHAR(50);
    
	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME);
	SET @Email = (SELECT [Email] FROM [dbo].[ContactDetails] WITH(NOLOCK) WHERE [UserID] = @LoggedUser);
    
	DECLARE @ActionLog TABLE (
	 [SupplierNumber] VARCHAR(11)
	,[SupplierReferenceNumber] VARCHAR(11)
	,[Action] VARCHAR(50)
	,[UserID] VARCHAR(50)
	,[CellphoneNumber] VARCHAR(50)
	,[Date] DATETIME);

	DECLARE @TBLSupplierNumber TABLE (
		[SupplierNumber] VARCHAR(11));

	DECLARE @TBLContactDetails TABLE (
		[Email] VARCHAR(50));

	IF (@SupplierNumber IS NULL AND @SupplierRequestNumber IS NULL AND @UserID IS NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--all three null
	BEGIN
		-- Get Request Log Actions --
		INSERT INTO @TBLSupplierNumber
			([SupplierNumber])
		SELECT DISTINCT 
			A.[SupplierRequestNumber] 
		FROM [RequestSupplierIdentification] A WITH(NOLOCK)
		INNER JOIN (SELECT 
						[RequestSupplierIdentificationID] 
					FROM [LinkRequestSupplierUser] WITH(NOLOCK) 
					WHERE 
						[UserID] = @LoggedUser) B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID];

		INSERT INTO @TBLSupplierNumber
			([SupplierNumber])
		SELECT DISTINCT 
			C.[SupplierNumber] 
		FROM [MasterSupplierIdentification] C WITH(NOLOCK)
		INNER JOIN (SELECT [masterSupplierIdentificationID] FROM [LinkMasterSupplierUser] WITH(NOLOCK) 
		WHERE  
			[UserID] = @LoggedUser) D ON D.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID];

		INSERT INTO @TBLContactDetails
			([Email])
		SELECT DISTINCT
			A.[Email]
		FROM [ContactDetails] A WITH(NOLOCK)
		INNER JOIN (SELECT DISTINCT 
						[UserID]
						FROM [LinkRequestSupplierUser]  WITH(NOLOCK) 
						WHERE 
						[RequestSupplierIdentificationID] IN (SELECT DISTINCT 
																	[RequestSupplierIdentificationID]
																FROM [LinkRequestSupplierUser] WITH(NOLOCK)
																WHERE UserID = @LoggedUser)
					) B ON B.[UserID] = A.UserID;

		INSERT INTO @ActionLog
		SELECT
			 al.[SupplierNumber]
			,al.[SupplierRequestNumber]
			,sba.[Name] [Action]
			,al.[Email]
			,al.[CellphoneNumber]
			,al.[Date]
		FROM [dbo].[Log] al WITH (NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] sba ON sba.[ServiceAction] = al.[ServiceAction]
		WHERE 
			al.[date] BETWEEN @StartDate AND @EndDateTime
			AND (al.[SupplierNumber] IN (SELECT [SupplierNumber] FROM @TBLSupplierNumber) OR al.[SupplierRequestNumber] IN (SELECT [SupplierNumber] FROM @TBLSupplierNumber))
	
		INSERT INTO @ActionLog
		SELECT		
			 al.[SupplierNumber]
			,al.[SupplierRequestNumber]
			,sba.[Name]
			,al.[Email]
			,al.[CellphoneNumber]
			,al.[Date]
		FROM [dbo].[Log] al WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] sba ON sba.[ServiceAction] = al.[ServiceAction]
		INNER JOIN @TBLContactDetails cd ON cd.[Email] = al.[Email]
		WHERE
			al.[Date] BETWEEN @StartDate AND @EndDateTime;
	
		UPDATE @ActionLog SET 
			 [SupplierNumber] = CASE WHEN [SupplierNumber] = '' THEN NULL ELSE [SupplierNumber] END
			,[SupplierReferenceNumber] = CASE WHEN [SupplierReferenceNumber] = '' THEN NULL ELSE [SupplierReferenceNumber] END;
	
		SELECT DISTINCT
			ISNULL([SupplierNumber], 'N/A') [SupplierNumber]
		   ,ISNULL([SupplierReferenceNumber], 'N/A') [SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY 
			[Date] DESC;
	END
ELSE IF (@SupplierRequestNumber IS NULL AND @UserID IS NULL AND @SupplierNumber IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--@SupplierNumber only
	BEGIN
		INSERT INTO @ActionLog
		SELECT 
			 [SupplierNumber]
			,[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE 
			[Date] BETWEEN @StartDate AND @EndDateTime
			AND [SupplierNumber] = @SupplierNumber
		
		UPDATE @ActionLog SET 
			 [SupplierReferenceNumber] = CASE WHEN [SupplierReferenceNumber] = '' THEN NULL ELSE [SupplierReferenceNumber] END;

		SELECT 
		    [SupplierNumber]
		   ,ISNULL([SupplierReferenceNumber], 'N/A') [SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY
			[Date] DESC;
	END       
ELSE IF (@SupplierNumber IS NULL AND @UserID IS NULL AND @SupplierRequestNumber IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--@SupplierRequestNumber only
	BEGIN
		INSERT INTO @ActionLog
		SELECT 
			 A.[SupplierNumber]
			,A.[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE 
			[Date] BETWEEN @StartDate AND @EndDateTime
			AND [SupplierRequestNumber] = @SupplierRequestNumber;

		UPDATE @ActionLog SET 
			 [SupplierNumber] = CASE WHEN [SupplierNumber] = '' THEN NULL ELSE [SupplierNumber] END;
			
		SELECT 
		    ISNULL([SupplierNumber], 'N/A') [SupplierNumber]
		   ,[SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY
			[Date] DESC;
	END
ELSE IF (@SupplierNumber IS NULL AND @SupplierRequestNumber IS NULL AND @UserID IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--@UserID only
	BEGIN
		INSERT INTO @TBLSupplierNumber
		SELECT DISTINCT 
			A.[SupplierRequestNumber] 
		FROM [RequestSupplierIdentification] A WITH(NOLOCK)
		INNER JOIN (SELECT 
						[RequestSupplierIdentificationID] 
					FROM [LinkRequestSupplierUser] WITH(NOLOCK) 
					WHERE 
						[UserID] = @UserID) B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID];

		INSERT INTO @TBLSupplierNumber
		SELECT DISTINCT 
			C.[SupplierNumber] 
		FROM [MasterSupplierIdentification] C WITH(NOLOCK)
		INNER JOIN (SELECT [MasterSupplierIdentificationID] FROM [LinkMasterSupplierUser] WITH(NOLOCK) 
		WHERE  
			[UserID] = @UserID) D ON D.[MasterSupplierIdentificationID] = C.[MasterSupplierIdentificationID];

		INSERT INTO @ActionLog
		SELECT
			 A.[SupplierNumber]
			,A.[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE 
			A.[Date] BETWEEN @StartDate AND @EndDateTime
			AND (A.[SupplierNumber] IN (SELECT [SupplierNumber] FROM @TBLSupplierNumber) OR A.[SupplierRequestNumber] IN (SELECT [SupplierNumber] FROM @TBLSupplierNumber));

		UPDATE @ActionLog SET 
			  [SupplierNumber] = CASE WHEN [SupplierNumber] = '' THEN NULL ELSE [SupplierNumber] END
			 ,[SupplierReferenceNumber] = CASE WHEN [SupplierReferenceNumber] = '' THEN NULL ELSE [SupplierReferenceNumber] END;

		SELECT 
			ISNULL([SupplierNumber], 'N/A') [SupplierNumber]
		   ,ISNULL([SupplierReferenceNumber], 'N/A') [SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY
			[Date] DESC;
	END
ELSE IF (@SupplierRequestNumber IS NULL AND @UserID IS NOT NULL AND @SupplierNumber IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--@SupplierNumber + @UserID
	BEGIN
		SELECT 
			 A.[SupplierNumber]
			,ISNULL(A.[SupplierRequestNumber], 'N/A') [SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE
			[Date] BETWEEN @StartDate AND @EndDateTime
			AND [SupplierNumber] = @SupplierNumber
		ORDER BY
			A.[Date] DESC;
	END
ELSE IF (@SupplierNumber IS NULL AND @UserID IS NOT NULL AND @SupplierRequestNumber IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	-- @UserID + @SupplierRequestNumber
	BEGIN
		SELECT 
			 ISNULL(A.[SupplierNumber], 'N/A') [SupplierNumber]
			,A.[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE
			[Date] BETWEEN @StartDate AND @EndDateTime
			AND [SupplierRequestNumber] = @SupplierRequestNumber
		ORDER BY
			A.[Date] DESC;
	END
ELSE IF (@UserID  IS NULL AND @SupplierNumber IS NOT NULL AND @SupplierRequestNumber IS NOT NULL)
	--------------------------------------------------------------------------------------------------------------------------
	--@SupplierNumber  + @SupplierRequestNumber
	BEGIN
		INSERT INTO @ActionLog
		SELECT
			 A.[SupplierNumber]
			,A.[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date]
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE 
			A.[Date] BETWEEN @StartDate AND @EndDateTime
			AND (A.[SupplierNumber] = @SupplierNumber OR A.[SupplierRequestNumber] = @SupplierRequestNumber);

		UPDATE @ActionLog SET 
			  [SupplierNumber] = CASE WHEN [SupplierNumber] = '' THEN NULL ELSE [SupplierNumber] END
			 ,[SupplierReferenceNumber] = CASE WHEN [SupplierReferenceNumber] = '' THEN NULL ELSE [SupplierReferenceNumber] END;

		SELECT 
			ISNULL([SupplierNumber], 'N/A') [SupplierNumber]
		   ,ISNULL([SupplierReferenceNumber], 'N/A') [SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY
			[Date] DESC;
	END
ELSE
	--------------------------------------------------------------------------------------------------------------------------
	--@SupplierNumber + @SupplierRequestNumber + @UserID
	BEGIN
		SET @Email = (SELECT [Email] FROM [dbo].[ContactDetails] WITH(NOLOCK) WHERE [UserID] = @UserID);
		
		INSERT INTO @ActionLog
		SELECT 
			A.[SupplierNumber]
			,A.[SupplierRequestNumber]
			,B.[Name] [Action]
			,A.[Email] [UserID]
			,A.[CellphoneNumber] 
			,A.[Date] 
		FROM [dbo].[Log] A WITH(NOLOCK)
		INNER JOIN [dbo].[SystemBusinessActionTerm] B WITH(NOLOCK) ON B.[ServiceAction] = A.[ServiceAction]
		WHERE 
			A.[Date] BETWEEN @StartDate AND @EndDateTime
			AND (A.[SupplierNumber] = @SupplierNumber OR A.[SupplierRequestNumber] = @SupplierRequestNumber)
			AND A.[Email] = @Email;

		UPDATE @ActionLog SET 
			[SupplierNumber] = CASE WHEN [SupplierNumber] = '' THEN NULL ELSE [SupplierNumber] END
			,[SupplierReferenceNumber] = CASE WHEN [SupplierReferenceNumber] = '' THEN NULL ELSE [SupplierReferenceNumber] END;

		SELECT 
			ISNULL([SupplierNumber], 'N/A') [SupplierNumber]
		   ,ISNULL([SupplierReferenceNumber], 'N/A') [SupplierReferenceNumber]
		   ,[Action]
		   ,[UserID]
		   ,[CellphoneNumber]
		   ,[Date] 
		FROM @ActionLog
		ORDER BY
			[Date] DESC;
	END
END
GO
