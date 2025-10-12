USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTDataMigrationExtractUser]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 22 Jan 2016
-- Description:	exec [dbo].[RPTDataMigrationExtract] 1
-- =============================================
CREATE PROCEDURE [dbo].[RPTDataMigrationExtractUser]

AS
BEGIN
				SET transaction isolation level read uncommitted;




	SELECT  b.Email,
				b.Name,
				b.Surname,
				b.TelephoneNumber,
				b.CellphoneNumber,
				b.FaxNumber,
				b.TollFreeNumber ,
				b.WebsiteAddress,
				b.SAIDNumber,
				b.ForeignIDNumber,
				b.ForeignPassportNumber
		FROM	[USER] a  WITH (NOLOCK)
	INNER JOIN  ContactDetails b  WITH (NOLOCK)
		ON		a.UserID = b.UserID
		AND     a.IsActive = 1

		

 END
GO
