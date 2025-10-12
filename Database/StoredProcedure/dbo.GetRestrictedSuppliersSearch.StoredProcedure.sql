USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRestrictedSuppliersSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRestrictedSuppliersSearch] --'MAAA0000490'
(
	@SearchValue Varchar(500)
)
AS
BEGIN
SET NOCOUNT ON;

SET @SearchValue = ISNULL(@SearchValue, '')

	

IF OBJECT_ID('tempdb..#TempRestriction') IS NOT NULL
			DROP TABLE #TempRestriction;

DECLARE @TempRestriction table (
					 ID [int] IDENTITY(1,1) NOT NULL
					,[Name] VARCHAR(MAX)
					,[IdentificationNumber] VARCHAR(MAX) 
					,[Reason] varchar(MAX)
					,[PeriodFrom] datetime
					,[PeriodTo] datetime
					,[AuthorisedBy] VARCHAR(MAX)
					,IsActive bit 
					,[EffectiveDate] datetime
					,[SupplierNumber] VARCHAR(20)
					,[Restriction_Type] VARCHAR(100) null
)	

---Directors
INSERT INTO @TempRestriction ([Name],[IdentificationNumber],[Reason],[PeriodFrom], [PeriodTo],[AuthorisedBy] , [IsActive]  ,[SupplierNumber], [Restriction_Type])
SELECT DISTINCT
				 RS.[Name]
				,RS.[IdentificationNumber]
				,[Reason]
				,RS.[PeriodFrom]
				,RS.[PeriodTo]
				,RS.[AuthorisedBy]
				,RS.[IsActive]
				--,[EffectiveDate]
				,ms.[SupplierNumber]
				,ISNULL(NULLIF(mds.[Name], ''), 'Restricted Supplier')  as 'Restriction Type'
FROM
        [MDRestrictedSuppliers] RS WITH(NOLOCK)
		LEFT JOIN MasterOwnership mo WITH(NOLOCK)
        ON RS.IdentificationNumber = (CASE  WHEN mo.idtypeid = 1	THEN SAIDNumber
												WHEN mo.idtypeid =2	THEN ForeignIDNumber
												WHEN mo.idtypeid =3	THEN ForeignPassportNumber
												WHEN mo.idtypeid =9	THEN WorkPermitNumber
												ELSE SAIDNumber END)
		LEFT JOIN LinkMasterSupplierOwnership lmo WITH(NOLOCK) ON mo.MasterOwnershipID = lmo.MasterOwnershipID
		INNER JOIN MasterSupplierIdentification ms WITH(NOLOCK) ON ms.MasterSupplierIdentificationID = lmo.MasterSupplierID
		LEFT join [SupplierRestriction] h on h.IdentificationNumber = RS.IdentificationNumber
		LEFT join [MDSupplierRestrictionType] mds on h.MDSupplierRestrictionTypeID = mds.MDSupplierRestrictionTypeID
		WHERE RS.IsActive = 1 AND CAST(RS.PeriodTo AS Date) >= CAST(GETDATE()  as date)



---SupplierNumber
INSERT INTO @TempRestriction ([Name],[IdentificationNumber],[Reason],[PeriodFrom], [PeriodTo],[AuthorisedBy] , [IsActive] ,[SupplierNumber], [Restriction_Type])
SELECT DISTINCT
				 RS.[Name]
				,RS.[IdentificationNumber]
				,[Reason]
				,RS.[PeriodFrom]
				,RS.[PeriodTo]
				,RS.[AuthorisedBy]
				,RS.[IsActive]
				--,[EffectiveDate]
				,ms.[SupplierNumber]
				,ISNULL(NULLIF(mds.[Name], ''), 'Restricted Supplier')  as 'Restriction Type'
FROM
    [MDRestrictedSuppliers] RS WITH(NOLOCK)
	LEFT JOIN MasterSupplierDetail mo WITH(NOLOCK)
    ON RS.IdentificationNumber = (CASE  WHEN mo.idtypeid = 1	THEN SAIDNumber
											WHEN mo.idtypeid =2	THEN ForeignIDNumber
											WHEN mo.idtypeid =3	THEN ForeignPassportNumber
											WHEN mo.idtypeid =9	THEN WorkPermitNumber
											WHEN mo.idtypeid = 4 THEN SACompanyNumber
											ELSE SACompanyNumber END)
	LEFT JOIN LinkMasterSupplierOwnership lmo WITH(NOLOCK) ON mo.MasterSupplierIdentificationID = lmo.MasterSupplierID
	INNER JOIN MasterSupplierIdentification ms WITH(NOLOCK) ON ms.MasterSupplierIdentificationID = lmo.MasterSupplierID
	LEFT join [SupplierRestriction] h on h.IdentificationNumber = RS.IdentificationNumber
	LEFT join [MDSupplierRestrictionType] mds on h.MDSupplierRestrictionTypeID = mds.MDSupplierRestrictionTypeID
	WHERE RS.IsActive = 1 AND CAST(RS.PeriodTo AS Date) >= CAST(GETDATE()  as date)




INSERT INTO @TempRestriction ([Name],[IdentificationNumber],[Reason],[PeriodFrom], [PeriodTo],[AuthorisedBy] , [IsActive] ,[SupplierNumber], [Restriction_Type])
SELECT DISTINCT
				 RS.[Name]
				,RS.[IdentificationNumber]
				,[Reason]
				,RS.[PeriodFrom]
				,RS.[PeriodTo]
				,RS.[AuthorisedBy]
				,RS.[IsActive]
				,''
				,ISNULL(NULLIF(mds.[Name], ''), 'Restricted Supplier')  as 'Restriction Type'
FROM
[MDRestrictedSuppliers] RS WITH(NOLOCK)
LEFT join [SupplierRestriction] h on h.IdentificationNumber = RS.IdentificationNumber
LEFT join [MDSupplierRestrictionType] mds on h.MDSupplierRestrictionTypeID = mds.MDSupplierRestrictionTypeID
WHERE RS.IsActive = 1 AND CAST(RS.PeriodTo AS Date) >= CAST(GETDATE()  as date)
AND rs.IdentificationNumber NOT IN (SELECT [IdentificationNumber] FROM @TempRestriction)


SELECT DISTINCT
				 [Name]
				,[IdentificationNumber]
				,[Reason]
				,[PeriodFrom]
				,[PeriodTo]
				,[AuthorisedBy]
				,[IsActive]
				,[SupplierNumber]
				,[Restriction_Type]
FROM @TempRestriction
WHERE
(
	(
	IdentificationNumber LIKE '%' + LOWER(@SearchValue) + '%'
	OR
	LOWER([Name]) LIKE '%' + lower(@SearchValue) + '%' 
	OR 
	LOWER([SupplierNumber]) LIKE '%' + LOWER(@SearchValue) + '%' )
	AND
	IsActive = 1 AND CAST(PeriodTo AS Date) >= CAST(GETDATE()  as date)

) ORDER BY [Name]

END
GO
