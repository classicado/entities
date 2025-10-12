USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[GetLinkedAccredationNumber]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: <Create Date, ,>
-- Description: Determine the dentification number of a given supplier, similar function exists in code, see: CentralSupplierDatabase.Business.Supplier.SupplierRequest.DetermineIdNumber
-- =============================================
CREATE FUNCTION [dbo].[GetLinkedAccredationNumber]
(
	@accreXmlRequest Varchar(100)
)
RETURNS Varchar(500)
AS
BEGIN
	-- Declare the return variable here
	declare @accreNo varchar(100) = '500'
	DECLARE @xml xml
    SET @xml = N''+@accreXmlRequest

	set  @xml = CAST(REPLACE(@accreXmlRequest, 'encoding="utf-16"', '') as XML)
	SELECT @accreNo =  n.value('(./text())[1]',' varchar (50)') 
	FROM @xml.nodes('/string') as a(n)

	RETURN @accreNo
END
GO
