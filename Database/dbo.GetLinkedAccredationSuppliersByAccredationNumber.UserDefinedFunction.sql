USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[GetLinkedAccredationSuppliersByAccredationNumber]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: <Create Date, ,>
-- Description: Determine the dentification number of a given supplier, similar function exists in code, see: CentralSupplierDatabase.Business.Supplier.SupplierRequest.DetermineIdNumber
-- =============================================
CREATE FUNCTION [dbo].[GetLinkedAccredationSuppliersByAccredationNumber]
(
	@accreXmlRequest Varchar(100)
)
RETURNS Varchar(max)
AS
BEGIN
	-- Declare the return variable here

		declare @accreNo varchar(100) = ''
		declare @linkedSuppliers varchar(max) = ''
		--DECLARE @XML AS XML, @hDoc AS INT, @SQL NVARCHAR (MAX)

		--SELECT @XML = N'<?xml version="1.0" encoding="utf-16"?>  <string>100003687</string>'
		--SELECT @XML
		--EXEC sp_xml_preparedocument @hDoc OUTPUT, @XML

		--SELECT @accreNo = [text]
		--FROM OPENXML(@hDoc, 'string')
		--where [text] is not null

		DECLARE @xml xml
SET @xml = N''+@accreXmlRequest

set  @xml = CAST(REPLACE(@accreXmlRequest, 'encoding="utf-16"', '') as XML)
SELECT @accreNo =  n.value('(./text())[1]',' varchar (50)') 
FROM @xml.nodes('/string') as a(n)

		--select @accreNo
		--WITH 
		--(
		--  #text [varchar](50) 'text'
		----AccountNumber [varchar](100) '@AccountNumber'
		----text [varchar](100) '#text'
		--)
		--EXEC sp_xml_removedocument @hDoc


--SELECT  ID
--       ,STUFF((SELECT ', ' + CAST(Value AS VARCHAR(10)) [text()]
--         FROM @Table1 
--         WHERE ID = t.ID
--         FOR XML PATH(''), TYPE)
--        .value('.','NVARCHAR(MAX)'),1,2,' ') List_Output
--FROM @Table1 t

select @linkedSuppliers = (select STUFF((SELECT ', ' +  msi.SupplierNumber [text()]
from MasterAccreditation f
inner join LinkMasterSupplierAccreditation m on f.MasterAccreditationID = m.MasterAccreditationID
inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = m.MasterSupplierIdentificationID
where f.AccreditationNumber = @accreNo
         FOR XML PATH(''), TYPE)
        .value('.','NVARCHAR(MAX)'),1,2,' '))

	RETURN @linkedSuppliers

END

--select [dbo].[GetLinkedAccredationSuppliersByAccredationNumber]('')

--DECLARE @xml xml
--SET @xml = 
--'<?xml version="1.0" encoding="UTF-8"?> 
--<oo_outbound_order>   
--         <oo_master>
--              <Code>123</Code>
--              <Name>Branan</Name> 
--    </oo_master> 
--    </oo_outbound_order>'

--SELECT 
--    n.value('(./Code/text())[1]','int') as CODE
-- , n.value('(./Name/text())[1]','Varchar(50)') as NAME
--FROM @xml.nodes('/oo_outbound_order/oo_master') as a(n)

--DECLARE @xml xml
--SET @xml = '<?xml version="1.0" encoding="utf-16"?>  <string>100003687</string>'
--SELECT n.value('(./text())[1]','Varchar(50)') as text
--FROM @xml.nodes('/string') as a(n)
GO
