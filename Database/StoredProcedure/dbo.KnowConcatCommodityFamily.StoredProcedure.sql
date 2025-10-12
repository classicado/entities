USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowConcatCommodityFamily]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the relationships between MasterData
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowConcatCommodityFamily]

@CommodityFamily varchar(15)

AS
BEGIN
	SET NOCOUNT ON;

Create table Commodity 
(CommsID [int] IDENTITY(1,1) NOT NULL,
GrandParent varchar (max),
Parent varchar (max),
Child varchar (max),
Parentcode varchar(15))

insert into Commodity (GrandParent)
select '{"ID": "'+ mdcf.Code +'", "Name"" "'+ mdcf.name + '", "Code": "' +mdcf.Code+'", "Parent": '+ 'Null'+ '},' AS GrandParent
from [dbo].[MDCommodityFamily] mdcf
inner join [dbo].[MDCommodityClass] mdcc
on SUBSTRING(mdcc.code, 1, 4) = SUBSTRING(mdcf.code, 1, 4)
inner join [dbo].[MDCommodity] mdc
on SUBSTRING(mdc.code, 1, 6) = SUBSTRING(mdcc.code, 1, 6)
AND mdcf.Code = @CommodityFamily

insert into Commodity (Parentcode, Parent) 
select distinct mdcc.Code as Parentcode,'{"ID": "'+ mdcc.Code +'", "Name"" "'+ mdcc.name + '", "Code": "' +mdcc.Code+'", "Parent": '+ mdcf.Code+ '},' AS Parent
from [dbo].[MDCommodityFamily] mdcf
inner join [dbo].[MDCommodityClass] mdcc
on SUBSTRING(mdcc.code, 1, 4) = SUBSTRING(mdcf.code, 1, 4)
inner join [dbo].[MDCommodity] mdc
on SUBSTRING(mdc.code, 1, 6) = SUBSTRING(mdcc.code, 1, 6)
AND mdcf.Code = @CommodityFamily

 
insert into Commodity (Child,Parentcode) 
select '{"ID": "'+ mdc.Code +'", "Name"" "'+ mdc.name + '", "Code": "' +mdc.Code+'", "Parent": '+ mdcc.Code+ '},' AS Child,mdcc.Code as Parentcode
from [dbo].[MDCommodityFamily] mdcf
inner join [dbo].[MDCommodityClass] mdcc
on SUBSTRING(mdcc.code, 1, 4) = SUBSTRING(mdcf.code, 1, 4)
inner join [dbo].[MDCommodity] mdc
on SUBSTRING(mdc.code, 1, 6) = SUBSTRING(mdcc.code, 1, 6)
AND mdcf.Code = @CommodityFamily;



WITH GreatGrandParent AS
	(

	select top 1 GrandParent AS GreatGrandParent ,Commsid, Parentcode
	from Commodity
Union 
	select distinct Parent AS GreatGrandParent,Commsid, Parentcode
	from Commodity
	where Parent is not null
union 
	select child AS GreatGrandParent,Commsid, Parentcode
	from Commodity
	where Child is not null
)
--, cosmidorder as
--(
--select distinct Parentcode, '1' as Commsid
--from GreatGrandParent
--), finalCommodity as
--(
--	SELECT GreatGrandParent,Commsid,Parentcode
--	FROM GreatGrandParent 
--UNION 
--	SELECT a.GreatGrandParent,b.Commsid,b.Parentcode
--	FROM GreatGrandParent a
--	inner join cosmidorder b
--	on a.CommsID = b.Commsid
--),finalCommodityF as 
--(

--SELECT GreatGrandParent,Commsid,Parentcode
--	FROM finalCommodity 
--	where Parentcode IS NOT NULL
--	order by Parentcode,Commsid
--)

select * from GreatGrandParent 
where Parentcode is not null
order by Parentcode,Commsid

drop table Commodity


END

GO
