USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Phumudzo Mamphaga
-- Create date: 
-- =======================================================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionList]
(
	@searchParam VARCHAR(500),
	@myToDo bit,
	@selectedStatus VARCHAR(500),
	@userId int
)
AS

BEGIN
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	-------INSERT INTO LOG TABLE----------------
    INSERT INTO [dbo].[SupplierRestrictionLog]
		([GMCRefNumber]
		,[PeriodFrom]
		,[PeriodTo]
		,[DateInstruction]
		,[MDSupplierRestrictionStatusID]
		,[MDGovermentTypeID]
		,[CompanyIDNumber]
		,[LegalName]
		,[TradingName]
		,[SupplierType]
		,[SupplierSubType]
		,[CreatedUserID]
		,[CreatedDate]
		--,[EditUserID]
		--,[EditDate]
		,[IsActive]
		,[Deleted]
		,[SupplierNumber]
		,[MDSupplierRestrictionTypeID]
		,[IdentificationNumber]
		,[IDTypeId]
		,[MDSupplierRestrictionRejectionReasonID]
		,LogCreatedDate
		,AuthorisedBy
		,AuthorisedDate
		,SupplierRestrictionID)
		SELECT
	     [GMCRefNumber]
		,[PeriodFrom]
		,[PeriodTo]
		,[DateInstruction]
		,(select MDSupplierRestrictionStatusID
										 from MDSupplierRestrictionStatus 
										 where EventCode = 'EXPIRED')
		,[MDGovermentTypeID]
		,[CompanyIDNumber]
		,[LegalName]
		,[TradingName]
		,[SupplierType]
		,[SupplierSubType]
		,(SELECT UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za')
		,GETDATE()
		--,[EditUserID]
		--,[EditDate]
		,[IsActive]
		,[Deleted]
		,[SupplierNumber]
		,[MDSupplierRestrictionTypeID]
		,[IdentificationNumber]
		,[IDTypeId]
		,[MDSupplierRestrictionRejectionReasonID]
		,GETDATE()
		,AuthorisedBy
		,AuthorisedDate
		,SupplierRestrictionID
		FROM SupplierRestriction
		where GETDATE() > PeriodTo
		AND MDSupplierRestrictionStatusID <> (select MDSupplierRestrictionStatusID
										 from MDSupplierRestrictionStatus 
										 where EventCode = 'EXPIRED')
	    AND MDSupplierRestrictionStatusID = (select MDSupplierRestrictionStatusID
										 from MDSupplierRestrictionStatus 
										 where EventCode = 'RESTRICTED')

	-----------Update SupplierRestriction------------------
	UPDATE SupplierRestriction
	set MDSupplierRestrictionStatusID = (select MDSupplierRestrictionStatusID
										from MDSupplierRestrictionStatus 
										where EventCode = 'EXPIRED'),
	EditDate = GETDATE(),
	EditUserID = (SELECT UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za')
	where GETDATE() > PeriodTo
	AND MDSupplierRestrictionStatusID <> (select MDSupplierRestrictionStatusID
										from MDSupplierRestrictionStatus 
										where EventCode = 'EXPIRED')
	AND MDSupplierRestrictionStatusID = (select MDSupplierRestrictionStatusID
										from MDSupplierRestrictionStatus 
										where EventCode = 'RESTRICTED')


	IF (@myToDo = 1)
		BEGIN

			 Declare @Role_EventCode varchar(100);
		
			--Get user role
			 select @Role_EventCode = u.EventCode
			 from UserRole u
			 inner join LinkUserRole l on u.RoleID = l.RoleID
			 inner join ContactDetails mc on l.UserID = mc.UserID
			 where u.EventCode IN ('RESTRICTION_AUTHORISER','RESTRICTION_CREATOR', 'RESTRICTION_ESCALATOR')
			 and mc.UserID = @userId

			  IF (@Role_EventCode = 'RESTRICTION_CREATOR')
			  BEGIN
				SELECT
				sr.GMCRefNumber,
				sr.LegalName,
				sr.IdentificationNumber,
				srr.Reason,
				sr.TradingName,
				sr.SupplierNumber,
				sr.SupplierType as SupplierType,
				sr.PeriodFrom,
				sr.PeriodTo,
				sr.[DateInstruction],
				gt.Name as RestrictingOos,
				srt.Name as RestrictionType,
				srs.Name as Status,
				sr.CreatedUserID,
				sr.SupplierRestrictionID,
				sr.CreatedDate
			FROM 
				SupplierRestriction sr
				INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
				INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
				LEFT JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
				LEFT JOIN MDSupplierRestrictionRejectionReason srr on srr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
			WHERE
				((sr.LegalName LIKE '%' + @searchParam + '%'  )
				OR (sr.TradingName LIKE '%' + @searchParam + '%')
				OR (sr.SupplierNumber LIKE '%' + @searchParam + '%')
				OR (sr.IdentificationNumber = @searchParam))
			    AND (srs.EventCode IN ('REVISION','RESTRICTION_CREATED'))
				AND sr.CreatedUserID = @userId
				AND sr.Deleted = 0
				AND sr.IsActive = 1
				order by srs.SortingID asc, sr.EditDate desc
			  END

			  IF (@Role_EventCode = 'RESTRICTION_AUTHORISER')
			  BEGIN
					  SELECT
						sr.GMCRefNumber,
						sr.LegalName,
						sr.IdentificationNumber,
						srr.Reason,
						sr.TradingName,
						sr.SupplierNumber,
						sr.SupplierType as SupplierType,
						sr.PeriodFrom,
						sr.PeriodTo,
						sr.[DateInstruction],
						gt.Name as RestrictingOos,
						srt.Name as RestrictionType,
						srs.Name as Status,
						sr.CreatedUserID,
						sr.SupplierRestrictionID
					FROM 
						SupplierRestriction sr
						INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
						INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
						LEFT JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
						LEFT JOIN MDSupplierRestrictionRejectionReason srr on srr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
					WHERE
						((sr.LegalName LIKE '%' + @searchParam + '%'  )
						OR (sr.TradingName LIKE '%' + @searchParam + '%')
						OR (sr.SupplierNumber LIKE '%' + @searchParam + '%')
						OR (sr.IdentificationNumber = @searchParam))
						AND (srs.EventCode IN ('RESTRICTION_AWAITING', 'REMOVAL_AWAITING'))
						AND sr.Deleted = 0
						AND sr.IsActive = 1
						order by srs.SortingID asc, (CASE WHEN sr.EditDate IS NULL THEN sr.CreatedDate END) asc
			  END
		END

	ELSE IF (@searchParam = '' AND @selectedStatus = '0' AND @myToDo = 0)
	BEGIN

		    select first.GMCRefNumber,
				first.LegalName,
				first.IdentificationNumber,
				first.Reason,
				first.TradingName,
				first.SupplierNumber,
				first.SupplierType as SupplierType,
				first.PeriodFrom,
				first.PeriodTo,
				first.DateInstruction,
				first.RestrictingOos as RestrictingOos,
				first.RestrictionType as RestrictionType,
				first.Status as Status,
				first.CreatedUserID,
				first.SupplierRestrictionID,
				first.SortingID
				from (		SELECT Top 1000000
				sr.GMCRefNumber,
				sr.LegalName,
				sr.IdentificationNumber,
				srr.Reason,
				sr.TradingName,
				sr.SupplierNumber,
				sr.SupplierType as SupplierType,
				sr.PeriodFrom,
				sr.PeriodTo,
				gt.Name as RestrictingOos,
				srt.Name as RestrictionType,
				srs.Name as Status,
				sr.CreatedUserID,
				sr.SupplierRestrictionID,
				sr.DateInstruction,
				srs.SortingID
			FROM 
				SupplierRestriction sr
				INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
				INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
				LEFT JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
				LEFT JOIN MDSupplierRestrictionRejectionReason srr on srr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
				Where sr.Deleted = 0
				AND sr.IsActive = 1
				order by srs.SortingID asc, (CASE WHEN sr.EditDate IS NULL THEN sr.CreatedDate END) desc) first
	END
	ELSE
		BEGIN
			  select 				first.GMCRefNumber,
				first.LegalName,
				first.IdentificationNumber,
				first.Reason,
				first.TradingName,
				first.SupplierNumber,
				first.SupplierType as SupplierType,
				first.PeriodFrom,
				first.PeriodTo,
			    first.DateInstruction,
				first.RestrictingOos as RestrictingOos,
				first.RestrictionType as RestrictionType,
				first.Status as Status,
				first.CreatedUserID,
				first.SupplierRestrictionID,
				first.SortingID
			  from (SELECT Top 1000000
				sr.GMCRefNumber,
				sr.LegalName,
				sr.IdentificationNumber,
				srr.Reason,
				sr.TradingName,
				sr.SupplierNumber,
				sr.SupplierType as SupplierType,
				sr.PeriodFrom,
				sr.PeriodTo,
				gt.Name as RestrictingOos,
				srt.Name as RestrictionType,
				srs.Name as Status,
				sr.CreatedUserID,
				sr.SupplierRestrictionID,
				sr.DateInstruction,
				srs.SortingID
			FROM 
				SupplierRestriction sr
				INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
				INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
				INNER JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
				LEFT JOIN MDSupplierRestrictionRejectionReason srr on srr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
			WHERE
				((sr.LegalName LIKE '%' + @searchParam + '%'  )
				OR (sr.TradingName LIKE '%' + @searchParam + '%')
				OR (sr.SupplierNumber LIKE '%' + @searchParam + '%')
				OR (sr.IdentificationNumber = @searchParam))
				AND (srs.MDSupplierRestrictionStatusID = @selectedStatus or @selectedStatus = '0')
				AND sr.Deleted = 0
				AND sr.IsActive = 1
				AND  srs.EventCode <> 'EXPIRED'
				order by srs.SortingID asc, (CASE WHEN sr.EditDate IS NULL THEN sr.CreatedDate END) desc) first
				union all
				select 			last.GMCRefNumber,
				last.LegalName,
				last.IdentificationNumber,
				last.Reason,
				last.TradingName,
				last.SupplierNumber,
				last.SupplierType as SupplierType,
				last.PeriodFrom,
				last.PeriodTo,
				last.DateInstruction,
				last.RestrictingOos as RestrictingOos,
				last.RestrictionType as RestrictionType,
				last.Status as Status,
				last.CreatedUserID,
				last.SupplierRestrictionID,
				last.SortingID
			  from (SELECT Top 1000000
				sr.GMCRefNumber,
				sr.LegalName,
				sr.IdentificationNumber,
				srr.Reason,
				sr.TradingName,
				sr.SupplierNumber,
				sr.SupplierType as SupplierType,
				sr.PeriodFrom,
				sr.PeriodTo,
				gt.Name as RestrictingOos,
				srt.Name as RestrictionType,
				srs.Name as Status,
				sr.CreatedUserID,
				sr.SupplierRestrictionID,
				sr.DateInstruction,
				srs.SortingID
			FROM 
				SupplierRestriction sr
				INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
				INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
				INNER JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
				LEFT JOIN MDSupplierRestrictionRejectionReason srr on srr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
			WHERE
				((sr.LegalName LIKE '%' + @searchParam + '%'  )
				OR (sr.TradingName LIKE '%' + @searchParam + '%')
				OR (sr.SupplierNumber LIKE '%' + @searchParam + '%')
				OR (sr.IdentificationNumber = @searchParam))
				AND (srs.MDSupplierRestrictionStatusID = @selectedStatus or @selectedStatus = '0')
				AND sr.Deleted = 0
				AND sr.IsActive = 1
				AND  srs.EventCode = 'EXPIRED'
				order by srs.SortingID asc, (CASE WHEN sr.EditDate IS NULL THEN sr.CreatedDate END) desc) last
		END
END
GO
