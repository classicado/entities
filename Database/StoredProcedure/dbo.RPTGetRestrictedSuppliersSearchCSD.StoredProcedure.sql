USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRestrictedSuppliersSearchCSD]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[RPTGetRestrictedSuppliersSearchCSD]
(
  @CreateDateFrom datetime,
  @CreateDateTo datetime,
  @RegistrationNumber Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT DISTINCT
					[Name],[IdentificationNumber],[Reason],[PeriodFrom],[PeriodTo],[AuthorisedBy],[IsActive]
				FROM
					[MDRestrictedSuppliers] RS WITH(NOLOCK)
		
				WHERE
					(
						RS.IdentificationNumber = (CASE WHEN @RegistrationNumber = '' THEN RS.IdentificationNumber ELSE @RegistrationNumber END)
						AND 
						(RS.PeriodFrom >= @CreateDateFrom    and RS.PeriodTo <= @CreateDateTo)
						AND RS.IsActive = 1
						AND RS.PeriodTo <= cast(GETDATE()  as date)
					)
			
				ORDER BY
					[Name]
END
GO
