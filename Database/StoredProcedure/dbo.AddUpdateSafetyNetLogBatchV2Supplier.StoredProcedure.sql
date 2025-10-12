USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSafetyNetLogBatchV2Supplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSafetyNetLogBatchV2Supplier]
(
	@SafetyNetLogBatchV2SupplierID Int,
	@LogID Int,
	@LineIdentifier Varchar(max),
	@SupplierNumber Varchar(max),
	@Group Varchar(max),
	@DepartmentCode Varchar(max),
	@Title Varchar(max),
	@Initials Varchar(max),
	@FirstName Varchar(max),
	@LastNameLegalName varchar(max),
	@IDNumber Varchar(max),
	@VatNumber varchar(max),
	@TaxNumber Varchar(max),
	@PhoneNumber Varchar(max),
	@CellNumber Varchar(max),
	@EmailAddress Varchar(max),
	@SupplierStatus Varchar(max),
	@ExportBatchNumber Varchar(max),
	@OoSNumber Varchar(max),
	@OoSType varchar(max),
	@SupplierType varchar(max),
	@SafetyNetLogBatchV2SupplierIDOut int output
)
AS
BEGIN
	SET NOCOUNT ON;

		INSERT INTO [dbo].[SafetyNetLogBatchV2Suppliers]
				   ([LogID]
				   ,[LineIdentifier]
				   ,[SupplierNumber]
				   ,[Group]
				   ,[DepartmentCode]
				   ,[Title]
				   ,[Initials]
				   ,[FirstName]
				   ,[LastNameLegalName]
				   ,[IDNumber]
				   ,[VatNumber]
				   ,[TaxNumber]
				   ,[PhoneNumber]
				   ,[CellNumber]
				   ,[EmailAddress]
				   ,[SupplierStatus]
				   ,[ExportBatchNumber]
				   ,[OoSNumber]
				   ,[OoSType]
				   ,[SupplierType])
			 VALUES
				   (@LogID
				   ,@LineIdentifier
				   ,@SupplierNumber
				   ,@Group
				   ,@DepartmentCode
				   ,@Title
				   ,@Initials
				   ,@FirstName
				   ,@LastNameLegalName
				   ,@IDNumber
				   ,@VatNumber
				   ,@TaxNumber
				   ,@PhoneNumber
				   ,@CellNumber
				   ,@EmailAddress
				   ,@SupplierStatus
				   ,@ExportBatchNumber
				   ,@OoSNumber
				   ,@OoSType
				   ,@SupplierType)

		SET @SafetyNetLogBatchV2SupplierIDOut = SCOPE_IDENTITY()
END
GO
