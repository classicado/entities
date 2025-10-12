USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditSI_22]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE    PROCEDURE [dbo].[RPTAuditSI_22] 

@SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME



AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
				
--declare @SupplierNumber varchar(11) = 'maaa0000471'
 select @StartDate =  createddate from mastersupplieridentification where SupplierNumber  = @SupplierNumber and @StartDate >= Createddate
  select @EndDate =  createddate from mastersupplieridentification where SupplierNumber  = @SupplierNumber  and @EndDate >= Createddate

  	DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)
		-- Get Data --
		DECLARE @SIInformation table (
		ID  [int] IDENTITY(1,1) NOT NULL
		,Suppliernumber varchar(11)
		,LegalName  varchar(8000)
		,TradingName  varchar(8000)
		,SAIDNumber VARCHAR(50)
		,CreatedDate datetime
		,HaveBankAccount  varchar(11)
		,EditDate datetime
		,StatusChange varchar(10) null
		)

		Insert into @SIInformation (
		 Suppliernumber
		,LegalName 
		,TradingName
		,SAIDNumber
		,CreatedDate
		,HaveBankAccount
		,EditDate
 )

		SELECT DISTINCT 
				CASE WHEN a.suppliernumber = '' THEN @SupplierNumber
					  WHEN a.suppliernumber = NULL THEN @SupplierNumber
					  ELSE a.suppliernumber END AS suppliernumber,
				b.LegalName,
				b.TradingName,
				CASE WHEN b.idtypeid = 1	THEN b.SAIDNumber
					 WHEN b.idtypeid = 2	THEN b.ForeignIDNUmber
					 WHEN b.idtypeid = 3	THEN b.ForeignPassportNumber
					 WHEN b.idtypeid = 4	THEN b.SACompanyNumber
					 WHEN b.idtypeid = 5	THEN b.ForeignCompanyRegistrationNumber
					 WHEN b.idtypeid = 6	THEN b.InternationalSecuritiesIdentificationNumber
					 WHEN b.idtypeid = 7	THEN b.SATrustRegistrationNumber
					 WHEN b.idtypeid = 8	THEN b.ForeignTrustRegistrationNumber
					 WHEN b.idtypeid = 9	THEN b.WorkPermitNumber
					 WHEN b.idtypeid = 11	THEN b.NonProfitOrganisationNumber
				ELSE b.SAIDNumber
				 END AS saidnumber
				 ,a.CreatedDate 
				 ,Case when a.HaveBankAccount = 1 then 'Yes' when a.HaveBankAccount = 0 then 'No' end as HaveBankAccount
				 ,b.EditDate
		From [PRODCSDSQLV1\SQL2012].CSD_CLOSED_REQUEST.dbo.RequestSupplierIdentification  a  WITH (NOLOCK) 
		inner join [PRODCSDSQLV1\SQL2012].CSD_CLOSED_REQUEST.dbo.RequestSupplierDetail b  WITH (NOLOCK) 
		on a.RequestSupplierIdentificationID = b.RequestSupplierIdentificationID
		--and a.createddate >= @HistoryStartDate
		and a.MasterSupplierIdentificationID = @MastersupplieridentificationID
	inner join LinkRequestSupplier lrs on a.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
    inner join [PRODCSDSQLV1\SQL2012].CSD_CLOSED_REQUEST.dbo.Request r on r.RequestID = lrs.RequestID and r.RequestStateID = 5
		order by CreatedDate 

		Insert into @SIInformation (
		 Suppliernumber
		,LegalName 
		,TradingName
		,SAIDNumber
		,CreatedDate
		,HaveBankAccount
		,EditDate
 )

		SELECT DISTINCT 
				CASE WHEN a.suppliernumber = '' THEN @SupplierNumber
					  WHEN a.suppliernumber = NULL THEN @SupplierNumber
					  ELSE a.suppliernumber END AS suppliernumber,
				b.LegalName,
				b.TradingName,
				CASE WHEN b.idtypeid = 1	THEN b.SAIDNumber
					 WHEN b.idtypeid = 2	THEN b.ForeignIDNUmber
					 WHEN b.idtypeid = 3	THEN b.ForeignPassportNumber
					 WHEN b.idtypeid = 4	THEN b.SACompanyNumber
					 WHEN b.idtypeid = 5	THEN b.ForeignCompanyRegistrationNumber
					 WHEN b.idtypeid = 6	THEN b.InternationalSecuritiesIdentificationNumber
					 WHEN b.idtypeid = 7	THEN b.SATrustRegistrationNumber
					 WHEN b.idtypeid = 8	THEN b.ForeignTrustRegistrationNumber
					 WHEN b.idtypeid = 9	THEN b.WorkPermitNumber
					 WHEN b.idtypeid = 11	THEN b.NonProfitOrganisationNumber
				ELSE b.SAIDNumber
				 END AS saidnumber
				 ,a.CreatedDate 
				 ,Case when a.HaveBankAccount = 1 then 'Yes' when a.HaveBankAccount = 0 then 'No' end as HaveBankAccount
				 ,b.EditDate
		From MasterSupplierIdentification  a  WITH (NOLOCK) 
		inner join masterSupplierDetail b  WITH (NOLOCK) 
		on a.masterSupplierIdentificationID = b.masterSupplierIdentificationID
		and a.MasterSupplierIdentificationID = @MastersupplieridentificationID
		order by CreatedDate 

		update a
		 set StatusChange = ( CASE WHEN a.SupplierNumber = b.SupplierNumber 
									AND a.legalname = b.legalname
									AND ISNULL(a.TradingName,'') = ISNULL(b.TradingName,'') 
									AND ISNULL(a.SAIDNumber,'')  = ISNULL(b.SAIDNumber,'')
									AND ISNULL(A.HaveBankAccount,'') = ISNULL(b.HaveBankAccount,'') 
									THEN 'No'
								   WHEN a.SupplierNumber <> b.SupplierNumber 
								   OR a.legalname <>  b.legalname 
								   OR ISNULL(a.TradingName,'')  <> ISNULL(b.TradingName,'')  
								   OR ISNULL(a.SAIDNumber,'')  <> ISNULL(b.SAIDNumber,'') 
								   OR ISNULL(A.HaveBankAccount,'') <> ISNULL(b.HaveBankAccount,'')   THEN 'Yes'end)
		FROM @SIInformation a
		inner join @SIInformation b
		on a.ID = b.ID + 1

				select 
				 SupplierNumber 
				,legalname
				,tradingname
				,saidnumber
				,id
				,HaveBankAccount
				,StatusChange
				,CreatedDate  AS CreatedDate
				, EditDate  AS EditDate
				 from @SIInformation
				 where (StatusChange ='Yes'
				 OR StatusChange is null)
				 --AND ( convert(date,CreatedDate , 103) >= convert(date,@EffectiveDate , 103) or
					--   convert(date,CreatedDate , 103) >= convert(date,@EffectiveDate , 103)
					--)
				 ORDER BY ID DESC

END
GO
