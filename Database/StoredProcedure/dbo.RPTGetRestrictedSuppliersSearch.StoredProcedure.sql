USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRestrictedSuppliersSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTGetRestrictedSuppliersSearch]
AS
BEGIN
	SET NOCOUNT ON;
 
	SELECT DISTINCT
           rs.[Name],
		   rs.[IdentificationNumber],
		   rs.[Reason],rs.[PeriodFrom],
		   rs.[PeriodTo],rs.[AuthorisedBy],
		   rs.[IsActive],rs.[EffectiveDate],
		   --mds.[Name] as 'Restriction Type',
		   ISNULL(NULLIF(mds.[Name], ''), 'Restricted Supplier')  as 'Restriction Type'
	FROM
        [MDRestrictedSuppliers] RS WITH(NOLOCK)
		left join [SupplierRestriction] h on h.IdentificationNumber = RS.IdentificationNumber
		left join [MDSupplierRestrictionType] mds on h.MDSupplierRestrictionTypeID = mds.MDSupplierRestrictionTypeID
	WHERE
		(
			 RS.IsActive = 1    
			AND RS.PeriodTo >= cast(GETDATE()  as date)
		)
 
	ORDER BY
		[Name]
END
GO
