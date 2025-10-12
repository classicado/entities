USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRequestNumber]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-08
-- Description:	Create Supplier Request Number and Get
-- Usage:		EXEC [dbo].[GetSupplierRequestNumber]
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRequestNumber]
	@SupplierRequestNumber varchar(11) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;
	
	BEGIN TRANSACTION;

	DECLARE @SecondNumber INT
			,@FirstNumber VARCHAR(4)
			,@FirstNumber1 VARCHAR(4)
			,@SystemRequestSupplierNumberID INT

	SELECT 
		@FirstNumber = [FirstNumber]
	   ,@SecondNumber = [SecondNumber]
	FROM [dbo].[SystemRequestSupplierNumber]
	WHERE [SystemRequestSupplierNumberID] = (SELECT MAX([SystemRequestSupplierNumberID]) FROM [dbo].[SystemRequestSupplierNumber]  with (TABLOCKX))

	IF (@FirstNumber) IS NOT NULL
		BEGIN
			-- Add New Number --
			--1. Check curr number
			IF (@SecondNumber) < 10000000
				BEGIN
					INSERT INTO [dbo].[SystemRequestSupplierNumber] ([FirstNumber], [SecondNumber]) VALUES (@FirstNumber, @SecondNumber + 1);
					SELECT @SystemRequestSupplierNumberID = SCOPE_IDENTITY();

					SELECT 
						@SupplierRequestNumber = [FirstNumber] + REPLICATE('0', 7 - LEN([SecondNumber])) + CAST([SecondNumber] AS VARCHAR(11))
					FROM [SystemRequestSupplierNumber]
					WHERE 
						[SystemRequestSupplierNumberID] = @SystemRequestSupplierNumberID;
				END
			ELSE
				BEGIN
					;WITH TALLY AS
					(	
					 SELECT 1 N
					 UNION ALL SELECT 2
					 UNION ALL SELECT 3
					 UNION ALL SELECT 4
					 UNION ALL SELECT 5
					 UNION ALL SELECT 6
					 UNION ALL SELECT 7
					 UNION ALL SELECT 8
					 UNION ALL SELECT 9
					 UNION ALL SELECT 10
					 UNION ALL SELECT 11
					 UNION ALL SELECT 12
					 UNION ALL SELECT 13
					 UNION ALL SELECT 14
					 UNION ALL SELECT 15
					 UNION ALL SELECT 16
					 UNION ALL SELECT 17
					 UNION ALL SELECT 18
					 UNION ALL SELECT 19
					 UNION ALL SELECT 20
					 UNION ALL SELECT 21
					 UNION ALL SELECT 22
					 UNION ALL SELECT 23
					 UNION ALL SELECT 24
					 UNION ALL SELECT 25
					 UNION ALL SELECT 26
					),
					CTE1     (A) AS (SELECT CHAR(N+64) FROM Tally WHERE N between 1 and 26),
					CTE2     (B) AS (SELECT c1.A + c2.A FROM CTE1 c1 CROSS JOIN CTE1 c2),
					CTE3     (C) AS (SELECT c3.A + c1.A + c2.A FROM CTE1 c1 CROSS JOIN CTE1 c2 CROSS JOIN CTE1 c3),
					CTE          AS (
									--SELECT A, RN = 1 FROM CTE1 UNION ALL
									 --SELECT B, RN = 2  FROM CTE2 UNION ALL
									 SELECT C, RN = 3  FROM CTE3)
					SELECT TOP 1 @FirstNumber1 = C FROM CTE WHERE C > @FirstNumber;

					INSERT INTO [dbo].[SystemRequestSupplierNumber] ([FirstNumber], [SecondNumber]) VALUES (@FirstNumber1, 1);
				
					SELECT @SystemRequestSupplierNumberID = SCOPE_IDENTITY();

					SELECT 
						@SupplierRequestNumber = [FirstNumber] + REPLICATE('0', 7 - LEN([SecondNumber])) + CAST([SecondNumber] AS VARCHAR(11))
					FROM [SystemRequestSupplierNumber]
					WHERE 
						[SystemRequestSupplierNumberID] = @SystemRequestSupplierNumberID;
				END
		END
	ELSE
	BEGIN
		-- Create 1st Supplier Number
		INSERT INTO [dbo].[SystemRequestSupplierNumber] ([FirstNumber], [SecondNumber]) VALUES ('RAAA', 1);

		SELECT @SystemRequestSupplierNumberID = SCOPE_IDENTITY();
	
		SELECT 
			@SupplierRequestNumber = [FirstNumber] + REPLICATE('0', 7 - LEN([SecondNumber])) + CAST([SecondNumber] AS VARCHAR(11))
		FROM [SystemRequestSupplierNumber]
		WHERE 
			[SystemRequestSupplierNumberID] = @SystemRequestSupplierNumberID;
	END

	

	COMMIT TRANSACTION;
END


GO
