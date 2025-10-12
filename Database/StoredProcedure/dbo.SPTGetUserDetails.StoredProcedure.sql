USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetUserDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-12-02
-- Description:	Get User Details for support purposes
-- Usage:		EXEC dbo.[SPTGetUserDetails] null, null, null, '082806'
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetUserDetails]
    @Email VARCHAR(50) = NULL
   ,@IDNumber VARCHAR(50) = NULL
   ,@NameSurname VARCHAR(250) = NULL
   ,@CellNumber VARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT TOP 50
        CD.[UserID]
        ,CD.[Email]
        ,CD.[Name]
        ,CD.[Surname]
        ,CD.[CellphoneNumber]
        ,CD.[SAIDNumber]
        ,CD.[ForeignIDNumber]
        ,CD.[ForeignPassportNumber]
		,CD.[WorkPermit]
        ,U.[LockoutEnabled]
        ,U.[LoginRetry]
        ,U.[IsActive]
        ,U.[SuspendTime]
        ,U.[SuspendCount]
        ,U.[IsAccountVerified],
		isnull(FinalActiveSupplierLimit,5) as FinalActiveSupplierLimit,
		isnull(FinalInactiveSupplierLimit,5) as FinalInactiveSupplierLimit,

		lmt.EditDate, lmt.TFSNumber,
		(select [name] + ' '+ surname from [ContactDetails] e where e.UserID = lmt.EditUserID ) as EditedBy
    FROM dbo.[ContactDetails] CD WITH (NOLOCK)
    INNER JOIN dbo.[User] U WITH (NOLOCK) ON U.[UserID] = CD.[UserID]
	LEFT JOIN [UserSupplierLimit] lmt on U.[UserID] = lmt.UserID
	WHERE
		(
			(@CellNumber IS NOT	NULL AND CD.[CellphoneNumber] LIKE '%' + @CellNumber + '%')
			OR
			@CellNumber IS NULL
		)
		AND
		(
			(@Email IS NOT	NULL AND CD.[Email] LIKE '%' + @Email + '%')
			OR
			@Email IS NULL
		)
		AND
		(
			(@IDNumber IS NOT NULL AND 
				(CD.[SAIDNumber] LIKE '%' + @IDNumber + '%'
					OR CD.[ForeignIDNumber] LIKE '%' + @IDNumber + '%'
					OR CD.[ForeignPassportNumber] LIKE '%' + @IDNumber + '%')
			)
			OR
			@IDNumber IS NULL
		)
		AND
		(
			(@NameSurname IS NOT NULL AND 
				(CD.[Name] LIKE '%' + @NameSurname + '%'
					OR  CD.[Surname] LIKE '%' + @NameSurname + '%')
			)
			OR
			@NameSurname IS NULL
		)

END
GO
