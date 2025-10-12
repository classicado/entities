USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditOwnershipNonNatural]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[RPTAuditOwnershipNonNatural]

@SupplierNumber varchar (11)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber




--declare @SupplierNumber varchar(12) = 'MAAA0000457'


;with cte as (

 
 				  

SELECT BINARY_CHECKSUM(
  RNN.LegalName
, rsi.SupplierNumber
, RNN.SharesInterestPercentage
, CASE RNN.isactive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END ) as [Checksum]
, CASE RNN.isactive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END AS DirectorStatus
, RNN.MasterOwnershipNonNaturalID
, RSI.SupplierNumber AS ReportSupplierNumber
, ronn.RequestOwnershipNonNaturalID
, RNN.editdate as MasterEditdate
, RNN.EditDate
, case RNN.IsActive when 1 then 'Yes' else 'No' end as isactive
, RNN.LegalName
, RNN.SupplierNumber
, rnn.SharesInterestPercentage IsOwner
,  case when rnn.SharesInterestPercentage   >= 50.5 then 'Yes' when rnn.SharesInterestPercentage < 50.5 then 'No' end as Owner
   FROM    [dbo].RequestOwnershipNonNatural  ronn 
			left JOIN [dbo].LinkRequestOwnershipNonNatural  lmo
			   ON ronn.RequestOwnershipNonNaturalID = lmo.RequestOwnershipNonNaturalID
			   left join MasterOwnershipNonNatural mo 
			   on mo.MasterOwnershipNonNaturalID = ronn.MasterOwnershipNonNaturalID
			   left join RequestOwnership rro on rro.MasterOwnershipID = lmo.RequestDetailID
			   left join LinkRequestSupplierOwnershipNonNatural lron on lron.RequestOwnershipNonNaturalID = lmo.RequestOwnershipNonNaturalID
		left join  RequestSupplierIdentification rsi on rsi.RequestSupplierIdentificationID = lron.RequestSupplierIdentificationID
		left join RequestOwnershipNonNatural rnn on rnn.RequestOwnershipNonNaturalID = ronn.RequestOwnershipNonNaturalID
    
	 WHERE rsi.SupplierNumber = @SupplierNumber

 ) 
select *
 
 from (

  select distinct lag(cte.CheckSum) over (order by cte.EditDate desc) as compare
  , cte.* from cte 
  
  --inner join cte 
  --c1 
  --on cte.RequestOwnershipNonNaturalID = c1.RequestOwnershipNonNaturalID +1
   --where  c1.checksum <> cte.Checksum  
  )z where 

  ReportSupplierNumber = @SupplierNumber
  order by 
  z.MasterOwnershipNonNaturalID , editdate 
  end

GO
