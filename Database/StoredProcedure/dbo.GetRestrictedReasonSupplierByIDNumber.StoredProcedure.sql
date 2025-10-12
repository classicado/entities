USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRestrictedReasonSupplierByIDNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRestrictedReasonSupplierByIDNumber]
(
	@IdentificationNumber Varchar(50),
	@Reason Varchar(50) Output,
	@RemoveReason Varchar(50) Output
)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	SET @Reason = ''
	SET @RemoveReason = ''

	IF EXISTS (SELECT 1 FROM MDRestrictedSuppliers WITH(NOLOCK) WHERE IdentificationNumber = @IdentificationNumber)
	BEGIN

		SET @Reason = (SELECT TOP 1 Reason FROM MDRestrictedSuppliers WITH(NOLOCK) WHERE IdentificationNumber = @IdentificationNumber)

		SET @RemoveReason = (SELECT TOP 1 RemoveReason FROM MDRestrictedSuppliers WITH(NOLOCK) WHERE IdentificationNumber = @IdentificationNumber)	
	END
END
GO
