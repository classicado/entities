USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAccreditationGradeByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Get request grading information
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAccreditationGradeByCode]
	-- Add the parameters for the stored procedure here
		@Code VARCHAR(10)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT 
		 AccreditationGradeID
		,Name
		,Description
		,Code
		,IsActive
		,EffectiveDate
	FROM 
		 [dbo].MDAccreditationGrade WITH (NOLOCK)
	WHERE Code = @Code
END

GO
