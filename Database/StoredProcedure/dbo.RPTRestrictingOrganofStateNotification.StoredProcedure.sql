USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRestrictingOrganofStateNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--- [dbo].[RPTRestrictingOrganofStateNotification] 464
CREATE PROCEDURE [dbo].[RPTRestrictingOrganofStateNotification]
	-- Add the parameters for the stored procedure here
@SupplierRestrictionID int

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;	

	SELECT j.LegalName,
		   j.TradingName,
		   j.IdentificationNumber as [Company Regristration],
		   convert(varchar,j.[DateInstruction],105) as InstructionReceived,
		   convert(varchar,j.[PeriodFrom],105) as PeriodFrom,
		   convert(varchar,j.[PeriodTo],105) as PeriodTo,
		   rj.[Name] as RestrictionReason,
		   gv.[Name] as RestrictionOrganOfState,
		   j.IdentificationNumber as CompanyRegistrationNuumber, 
		   
		 --  	CASE 
			--	WHEN (DATEDIFF(DAY, J.PeriodFrom, J.PeriodTo)%356%31 < 30 
			--	AND (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/730 %12 = 0)  
			--	AND (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766  = 0))
			--	THEN CONCAT(DATEDIFF(DAY,J.PeriodFrom,J.PeriodTo)%356%31, ' Day(s)')

			--	WHEN (DATEDIFF(DAY, J.PeriodFrom, J.PeriodTo)%356%31 > 0  
			--	AND (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/730 %12 > 0)
			--	AND (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766  < 1 ))
			--	THEN CONCAT(DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/730 %12, ' Month(s)')
			--	+'  ' + CONCAT(DATEDIFF(DAY, PeriodFrom,PeriodTo)%356%31, ' Day(s)')

			--	WHEN (DATEDIFF(DAY, J.PeriodFrom, J.PeriodTo)%356%31 = 0  
			--	AND (DATEDIFF(hour,J.PeriodFrom,PeriodTo)/730 %12 > 0)
			--	AND (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766  = 0 ))
			--	THEN CONCAT(DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/730 %12, ' Month(s)')
		
			--	WHEN (DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766 > 0)
			--	THEN	(CASE WHEN (DATEDIFF(MONTH, J.PeriodFrom, J.PeriodTo) % 12 = 0) 
			--		THEN CONCAT(DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766  ,' Year(s)') 
			--		ELSE CONCAT(DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/8766 ,' Year(s)') 
			--		+ ' ' + CONCAT(DATEDIFF(hour,J.PeriodFrom,J.PeriodTo)/730 % 12 , ' Month(s)')    END)

			--END AS PeriodRestricted,

			--TEDIFF(YEAR, PeriodFrom, PeriodTo) ,' Year(s)' AS PeriodRestricted,
		

			--SELECT DATEDIFF(YEAR , '2022/01/01', '2023/12/31' ) AS G

		   CASE 
				 WHEN (DATEDIFF(YEAR, PeriodFrom, PeriodTo) < 1) THEN '1 Year' ELSE CONCAT(DATEDIFF(YEAR, PeriodFrom, PeriodTo) , ' Year(s)')
				-- WHEN (DATEDIFF(DAY, PeriodFrom, PeriodTo) > 30 AND (DATEDIFF(MONTH, PeriodFrom, PeriodTo) < 12)) THEN CONCAT(DATEDIFF(MONTH, PeriodFrom, PeriodTo) ,' Month(s)')  
				-- WHEN (DATEDIFF(MONTH, PeriodFrom, PeriodTo) > 12)  THEN	(CASE WHEN (DATEDIFF(MONTH, PeriodFrom, PeriodTo) % 12 = 0) THEN CONCAT(DATEDIFF(YEAR, PeriodFrom, PeriodTo) ,' Year(s)') 
				---ELSE CONCAT(DATEDIFF(YEAR, PeriodFrom, PeriodTo) ,' Year(s)') + ' ' + CONCAT(DATEDIFF(MONTH, PeriodFrom, PeriodTo) % 12, ' Month(s)')  END)
		   END AS PeriodRestricted,	   
		   (SELECT 
				DISTINCT  
				stuff((
					SELECT ',' + u.EmailAddress
					FROM SupplierRestrictionEmails u
					WHERE u.SupplierRetrictionID = @SupplierRestrictionID
					ORDER BY u.EmailAddress
					FOR XML PATH('')
				),1,1,'') AS EmailList
				FROM SupplierRestrictionEmails) AS NotifyingEmails
	FROM            SupplierRestriction j
	INNER JOIN MDSupplierRestrictionType y ON j.MDSupplierRestrictionTypeID = y.MDSupplierRestrictionTypeID  
	INNER JOIN MDGovernmentType gv ON gv.GovernmentTypeID = j.MDGovermentTypeID
	INNER JOIN MDSupplierRestrictionRejectionReason rj ON rj.MDSupplierRestrictionRejectionReasonID = j.MDSupplierRestrictionRejectionReasonID
	WHERE SupplierRestrictionID = @SupplierRestrictionID
    
END
GO
