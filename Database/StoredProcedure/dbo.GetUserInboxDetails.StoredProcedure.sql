USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserInboxDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetUserInboxDetails]
(
	@UserInboxID Uniqueidentifier,
	@UserID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

    Select
		UI.UserInboxID,
		UI.UserID,
		UI.CommunicationTypeID,
		UI.Email,
		UI.CellphoneNumber,
		UI.Body,
		UI.IsRead,
		UI.CreatedDate,
		UI.CreatedUserID,
		UI.Subject,
		CT.Name AS CommunicationTypeDescription
	From
		UserInbox UI
		INNER JOIN MDCommunicationType CT
		ON CT.CommunicationTypeID = UI.CommunicationTypeID
	where
		UI.UserInboxID = @UserInboxID
		AND UI.UserID = @UserID
END
GO
