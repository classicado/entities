USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierCommodityQuestionnareComments]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierCommodityQuestionnareComments] 
(
	@SupplierCommodityQuestionnareID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT c.[Name] , c.Surname , CONVERT(varchar,scc.CreatedDate, 120) as CreateDates, scc.Comment FROM 
			ContactDetails c
	INNER JOIN 
			SupplierCommodityQuestionnareComment scc ON c.UserID = scc.CreatedUserId 
	INNER JOIN
			SupplierCommodityQuestionnare sq on sq.SupplierCommodityQuestionnareID = scc.SupplierCommodityQuestionnareID
	WHERE	scc.SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnareID

END
GO
