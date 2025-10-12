USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOpenCloseDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetOpenCloseDetails] 
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
	
	select distinct rsi.SupplierNumber as SupplierNumber, msd.LegalName as LegalName  , STUFF((select distinct rsi2.SupplierRequestNumber + ';'
																from request r 
																inner join LinkRequestSupplier lrs on lrs.RequestID=r.RequestID 
																inner join RequestSupplierIdentification rsi2 on rsi2.RequestSupplierIdentificationID=lrs.RequestSupplierIdentificationID 
																left join RequestDetail rd on rd.RequestID=r.RequestID 
																left join MDRequestAction a on a.RequestActionID=rd.RequestDetailActionID 
																where rsi2.MasterSupplierIdentificationID  in ( select MasterSupplierIdentificationID From MasterSupplierIdentification where SupplierNumber =  rsi.SupplierNumber ) 
																and r.RequestStateID<>5
																and rsi.SupplierNumber = rsi2.SupplierNumber
																		FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
																		,1,0,'') as RequestNumbers
																from request r 
	inner join LinkRequestSupplier lrs on lrs.RequestID=r.RequestID 
	inner join RequestSupplierIdentification rsi on rsi.RequestSupplierIdentificationID=lrs.RequestSupplierIdentificationID 
	inner join MasterSupplierDetail msd on rsi.[MasterSupplierIdentificationID] = msd.[MasterSupplierIdentificationID]
	left join RequestDetail rd on rd.RequestID=r.RequestID
	left join MDRequestAction a on a.RequestActionID=rd.RequestDetailActionID
	where rsi.MasterSupplierIdentificationID in (select MasterSupplierIdentificationID From MasterSupplierIdentification where SupplierNumber=rsi.SupplierNumber ) 
	and r.RequestStateID<>5
	and rsi.SupplierNumber = @SupplierNumber

END
GO
