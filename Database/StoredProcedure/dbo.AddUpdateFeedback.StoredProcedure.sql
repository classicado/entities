USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateFeedback]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		<Warren Williams>
-- Create date: <13/07/2015>
-- Description:	<Add Feedback from any source to the database. Currently capturing feedback from Web Application>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateFeedback]
(
	@FeedbackId Int,
	@CreateDate Date,
	@EmailAddress varchar(255),
	@Source varchar(255),
	@Name varchar(250),
	@Surname varchar(250),
	@ContactNumber varchar(50),
	@Description varchar(MAX),
	@SupplierNumber Varchar(11),
	@ProvinceID Int,
	@FeedbackIdOut int OUTPUT
)
	
AS
BEGIN
	
	SET NOCOUNT ON;

INSERT INTO [dbo].[Feedback]
(	[CreateDate],
	[EmailAddress],
	[Source],
	[Name],
	[Surname],
	[ContactNumber],
	[Description],
	[SupplierNumber],
	[ProvinceID]
)
VALUES
(
	@CreateDate,
	@EmailAddress,
	@Source,
	@Name,
	@Surname,
	@ContactNumber,
	@Description,
	@SupplierNumber,
	@ProvinceID
)
SET @FeedbackIDOut = SCOPE_IDENTITY()
    
END


GO
