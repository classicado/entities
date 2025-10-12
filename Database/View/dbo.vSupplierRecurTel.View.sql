USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierRecurTel]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE VIEW [dbo].[vSupplierRecurTel]
AS


with cte (SupplierNumber,LegalName,TradingName,ID,Number,Entity)
as
(	
		select --top 100 
				 msi2.SupplierNumber
				,msd2.LegalName
				,msd2.TradingName
				,msd2.SACompanyNumber [ID]
				,mc2.CellphoneNumber [Number]
				--,'Cell' [TelType]
				,'Supplier' [Entity]
				from MasterSupplierIdentification msi2
				inner join MasterSupplierDetail msd2 on msd2.MasterSupplierIdentificationID=msi2.MasterSupplierIdentificationID
				inner join LinkMasterSupplierContact lc2 on lc2.MasterSupplierID=msi2.MasterSupplierIdentificationID
				inner join MasterContact mc2 on mc2.MasterContactID=lc2.MasterContactID
				where msi2.IsActive=1 and msi2.SupplierStateID=1 and msd2.IDTypeID=4
					and mc2.CellphoneNumber is not null
					and mc2.CellphoneNumber <> ''
				group by 
					msi2.SupplierNumber
					,msd2.LegalName
					,msd2.TradingName
					,msd2.SACompanyNumber
					,mc2.CellphoneNumber
		union
		select --top 100 
				msi2.SupplierNumber
				,msd2.LegalName
				,msd2.TradingName
				,msd2.SACompanyNumber [ID]
				,mc2.TelephoneNumber [Number]
				--,'Tel' [TelType]
				,'Supplier' [Entity]
				from MasterSupplierIdentification msi2
				inner join MasterSupplierDetail msd2 on msd2.MasterSupplierIdentificationID=msi2.MasterSupplierIdentificationID
				inner join LinkMasterSupplierContact lc2 on lc2.MasterSupplierID=msi2.MasterSupplierIdentificationID
				inner join MasterContact mc2 on mc2.MasterContactID=lc2.MasterContactID
				where msi2.IsActive=1 and msi2.SupplierStateID=1 and msd2.IDTypeID=4
					and mc2.TelephoneNumber is not null
					and mc2.TelephoneNumber <> ''
				group by 
					msi2.SupplierNumber
					,msd2.LegalName
					,msd2.TradingName
					,msd2.SACompanyNumber
					,mc2.TelephoneNumber
		union
		select --top 100 
				'N/A' SupplierNumber
				,cd2.Name + ' ' + cd2.Surname LegalName
				,'N/A' TradingName
				,cd2.SAIDNumber [ID]
				,cd2.CellphoneNumber [Number]
				--,'Cell' [TelType]
				,'User' [Entity]
				from [user] u2
				inner join ContactDetails cd2 on cd2.UserID=u2.UserID
				where u2.IsActive=1 and u2.IsAccountVerified=1
					and cd2.CellphoneNumber is not null
					and cd2.CellphoneNumber <> ''
				group by 
					cd2.Name + ' ' + cd2.Surname
					,cd2.SAIDNumber
					,cd2.CellphoneNumber
	)

select distinct
	c.SupplierNumber
	,c.LegalName
	,c.TradingName
	,c.ID
	,DuplicateSupplierTel.Number
	,DuplicateSupplierTel.Type
	,DuplicateSupplierTel.TelCount
	,DuplicateSupplierTel.SupplierTelCount
	,BINARY_CHECKSUM(DuplicateSupplierTel.TelCount,DuplicateSupplierTel.SupplierTelCount) [Sort1]
	,REPLACE(STR(DuplicateSupplierTel.TelCount, 3), SPACE(1), '0') + REPLACE(STR(DENSE_RANK() OVER(partition by DuplicateSupplierTel.TelCount order by DuplicateSupplierTel.SupplierTelCount desc,c.Number desc, c.LegalName desc,c.TradingName desc,c.suppliernumber desc), 6), SPACE(1), '0') Sort2
from cte c
inner join
	(
	select 
		--c.SupplierNumber
		--,c.LegalName
		--,c.TradingName
		c1.ID
		,c1.Number
		--,c.TelType
		--,c.Entity
		,DuplicateTel.[TelCount]
		,count(*) [SupplierTelCount]
		,case 
			when count(*)>1 then 'Branch/Regional'
			else 'Associated suppliers'
		end [Type]
		from cte c1
		inner join
		(
			select 
				UniqueTel.Number
				,count(*) [TelCount]
			from
			(	
				select * from cte
			)UniqueTel
			group by 
					UniqueTel.Number
				having count(*)>1
				--order by count(*) desc
		)DuplicateTel
			on c1.Number=DuplicateTel.Number
		Group by 
			c1.ID
			,c1.Number
			,DuplicateTel.[TelCount]
		--order by DuplicateTel.TelCount desc
	)DuplicateSupplierTel
		on c.ID=DuplicateSupplierTel.ID
		and c.Number=DuplicateSupplierTel.Number
	--order by sort2 desc
	
	--DuplicateSupplierTel.TelCount desc
--		,DuplicateSupplierTel.SupplierTelCount desc


GO
