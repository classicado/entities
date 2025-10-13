USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[fn_GenerateGovernmentBreakdownCode]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-16
-- Description:	Generate Government Breakdown Code
-- =============================================
CREATE FUNCTION [dbo].[fn_GenerateGovernmentBreakdownCode]
(
	-- Add the parameters for the function here
	@SupplierSubClassificationID INT
)
RETURNS VARCHAR(10)
AS
BEGIN
	DECLARE @LastCode VARCHAR(10);
	DECLARE @CodeNumeric VARCHAR(10);
	DECLARE @LastCodeCopy VARCHAR(10);
	DECLARE @IsCodeNumeric BIT;
	DECLARE @Number INT;
	DECLARE @NewCode VARCHAR(10)

	SELECT @IsCodeNumeric = ISNUMERIC(ISNULL(MAX(g.Code),'')), @LastCode = MAX(g.Code) FROM MDGovernmentType g
	JOIN LinkIndicator l
	ON l.GovernmentTypeID = g.GovernmentTypeID
	WHERE l.SupplierSubClassIFicatiONID = @SupplierSubClassificationID

	SET @LastCodeCopy = @LastCode;
	SET @CodeNumeric = @LastCode;

	IF @IsCodeNumeric = 1
	BEGIN
		IF PATINDEX('%[a-Z]%',@LastCode) > 1
			BEGIN
				DECLARE @StripAlphabet VARCHAR(10) = SUBSTRING(@LastCode,PATINDEX('%[a-Z]%',@LastCode)+1,LEN(@LastCode))
				SET @LastCode = SUBSTRING(@LastCode,PATINDEX('%[^a-Z]%',@LastCode),PATINDEX('%[a-Z]%',@LastCode))
				SET @Number = CAST(@StripAlphabet AS INT) + 1
				SET @NewCode = @LastCode + CAST(@Number AS VARCHAR(10))
			END
		ELSE
			BEGIN
				SET @Number = CAST(@LastCode AS INT) + 1
				SET @NewCode = RIGHT('0'+CAST(@Number AS VARCHAR(10)),LEN(@LastCode))
			END
	END
	ELSE
	BEGIN
		WHILE PATINDEX('%[^a-Z]%', @LastCode) > 0
		BEGIN
			SET @LastCode = STUFF(@LastCode, PATINDEX('%[^a-Z]%', @LastCode), 1, '')
		END
	
		IF LEN(@LastCode) = 1 AND ISNUMERIC(SUBSTRING(@LastCodeCopy,1,1)) = 1 AND SUBSTRING(@LastCodeCopy,1,1) != @LastCode
			BEGIN
				SET @CodeNumeric = SUBSTRING(@LastCodeCopy,CHARINDEX(@LastCode, @LastCodeCopy)+1,LEN(@LastCodeCopy));
			
				SET @Number = CAST(@CodeNumeric AS INT) + 1;

				DECLARE @LENGTH INT = LEN(@CodeNumeric)

				IF(@Number % 10 = 0 AND @LENGTH < 3 AND @Number >= 100)
					SET @NewCode = SUBSTRING(@LastCodeCopy,1,1) + @LastCode + RIGHT('0'+CAST(@Number AS VARCHAR(10)),@LENGTH + 1)
				ELSE
					SET @NewCode = SUBSTRING(@LastCodeCopy,1,1) + @LastCode + RIGHT('0'+CAST(@Number AS VARCHAR(10)),@LENGTH)
			END
		ELSE
			BEGIN
				WHILE PATINDEX('%[^0-9]%', @LastCodeCopy) > 0
				BEGIN
					SET @LastCodeCopy = STUFF(@LastCodeCopy, PATINDEX('%[^0-9]%', @LastCodeCopy), 1, '')
				END

				SET @CodeNumeric = @LastCodeCopy;

				IF LEN(@CodeNumeric) > 0
					BEGIN
						SET @Number = CAST(@CodeNumeric AS INT) + 1;

						SET @NewCode = @LastCode + RIGHT('0'+CAST(@Number AS VARCHAR(10)),LEN(@CodeNumeric)+1)
					END
				ELSE
					BEGIN
						SET @NewCode = NULL
					END
			END
	END

	RETURN @NewCode
END
GO
