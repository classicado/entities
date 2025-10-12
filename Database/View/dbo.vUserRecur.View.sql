USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vUserRecur]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vUserRecur]
AS

	SELECT distinct a.*
		,cd.Name
		,cd.Surname
		,cd.Email
		,cd.CellphoneNumber
		,cd.EditDate
		,cd.CreateDate
		FROM
		(
			select 
				cd.CellphoneNumber [Value]
				,'Cell' Item
				,count(cd.CellphoneNumber) [Count]
				from [user] u
			inner join ContactDetails cd on cd.UserID=u.UserID
			group by cd.CellphoneNumber
			having count(*)>2
		)A
		INNER JOIN ContactDetails cd on cd.CellphoneNumber=a.Value
		where cd.Name not like '%Safetynet%'
			and cd.Name not like '%masterdata%'
			and cd.Name not like '%reverify%'
			and cd.Surname <> 'batch'

	union

	SELECT distinct a.*
		,cd.Name
		,cd.Surname
		,cd.Email
		,cd.CellphoneNumber
		,cd.EditDate
		,cd.CreateDate
		FROM
		(
				select 
					cd.SAIDNumber [Value]
					,'SAID' Item
					,count(cd.SAIDNumber) [Count]
					from [user] u
				inner join ContactDetails cd on cd.UserID=u.UserID
				where cd.IDTypeID=1 and u.IsAccountVerified=1 and cd.SAIDNumber <>''
				group by cd.SAIDNumber
				having count(*)>2
		)A
		INNER JOIN ContactDetails cd on cd.SAIDNumber=a.Value
		where cd.Name not like '%Safetynet%'
			and cd.Name not like '%masterdata%'
			and cd.Name not like '%reverify%'
			and cd.Surname <> 'batch'

	union

	SELECT distinct a.*
		,cd.Name
		,cd.Surname
		,cd.Email
		,cd.CellphoneNumber
		,cd.EditDate
		,cd.CreateDate
		FROM
		(
				select 
					cd.ForeignIDNumber [Value]
					,'ForeignID' Item
					, count(cd.ForeignIDNumber) [Count]
					from [user] u
				inner join ContactDetails cd on cd.UserID=u.UserID
				where cd.IDTypeID=2 and u.IsAccountVerified=1 and cd.ForeignIDNumber <>''
				group by cd.ForeignIDNumber
				having count(*)>2
		)A
		INNER JOIN ContactDetails cd on cd.ForeignIDNumber=a.Value
		where cd.Name not like '%Safetynet%'
			and cd.Name not like '%masterdata%'
			and cd.Name not like '%reverify%'
			and cd.Surname <> 'batch'

	union

	SELECT distinct a.*
		,cd.Name
		,cd.Surname
		,cd.Email
		,cd.CellphoneNumber
		,cd.EditDate
		,cd.CreateDate
		FROM
		(
				select 
					cd.ForeignPassportNumber [Value]
					,'ForeignPassport' Item
					, count(cd.ForeignPassportNumber) [Count]
					from [user] u
				inner join ContactDetails cd on cd.UserID=u.UserID
				where cd.IDTypeID=3 and u.IsAccountVerified=1 and cd.ForeignPassportNumber <>''
				group by cd.ForeignPassportNumber
				having count(*)>2
		)A
		INNER JOIN ContactDetails cd on cd.ForeignPassportNumber=a.Value
		where cd.Name not like '%Safetynet%'
			and cd.Name not like '%masterdata%'
			and cd.Name not like '%reverify%'
			and cd.Surname <> 'batch'
	
	union

	SELECT distinct a.*
		,cd.Name
		,cd.Surname
		,cd.Email
		,cd.CellphoneNumber
		,cd.EditDate
		,cd.CreateDate
		FROM
		(
				select 
					cd.WorkPermit [Value]
					,'WorkPermit' Item
					, count(cd.WorkPermit) [Count]
					from [user] u
				inner join ContactDetails cd on cd.UserID=u.UserID
				where cd.IDTypeID=9 and u.IsAccountVerified=1 and cd.WorkPermit <>''
				group by cd.WorkPermit
				having count(*)>2
		)A
		INNER JOIN ContactDetails cd on cd.WorkPermit=a.Value
		where cd.Name not like '%Safetynet%'
			and cd.Name not like '%masterdata%'
			and cd.Name not like '%reverify%'
			and cd.Surname <> 'batch'




GO
