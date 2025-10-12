USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-08-22
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[GetSupplierRestrictionDetails]
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionDetails] 
(
	@SupplierRestrictionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	
	    DECLARE @NotificationEmailList VARCHAR(MAX);

		SET @NotificationEmailList = (select
									   distinct  
										stuff((
											select ',' + u.EmailAddress
											from SupplierRestrictionEmails u
											where u.SupplierRetrictionID = @SupplierRestrictionID
											order by u.EmailAddress
											for xml path('')
										),1,1,'') as EmailList
									from SupplierRestrictionEmails)

	SELECT
		sr.SupplierRestrictionID,
		sr.GMCRefNumber,
		sr.MDSupplierRestrictionStatusID,
		sr.MDSupplierRestrictionTypeID,
		sr.MDSupplierRestrictionRejectionReasonID,
		sr.MDGovermentTypeID,
		sr.PeriodFrom,
		sr.PeriodTo,
		sr.DateInstruction,
		gt.Name as RestrictingOoS,
		@NotificationEmailList as NotificationEmailList
	FROM 
		SupplierRestriction sr
		INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
	WHERE sr.SupplierRestrictionID = @SupplierRestrictionID

END
GO
