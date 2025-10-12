USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDAddressType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOCPOMDAddressType]
AS
SELECT [AddressTypeID]
      ,[Name]
      ,[IsActive]
      ,[Code]
      ,[EffectiveDate]
  FROM [MDAddressType]
GO
