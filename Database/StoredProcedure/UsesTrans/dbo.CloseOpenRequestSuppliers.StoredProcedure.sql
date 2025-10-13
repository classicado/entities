USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CloseOpenRequestSuppliers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CloseOpenRequestSuppliers]
    @SupplierNumber VARCHAR(11),
	@UserId int,
	@TaskNumber int
AS
BEGIN

	IF OBJECT_ID('tempdb..#t') IS NOT NULL DROP TABLE #t 

	select distinct r.RequestID  
	into #t 
	from request r 
	inner join LinkRequestSupplier lrs on lrs.RequestID=r.RequestID 
	inner join RequestSupplierIdentification rsi on rsi.RequestSupplierIdentificationID=lrs.RequestSupplierIdentificationID 
	left join RequestDetail rd on rd.RequestID=r.RequestID 
	left join MDRequestAction a on a.RequestActionID=rd.RequestDetailActionID 
	where rsi.MasterSupplierIdentificationID in (select MasterSupplierIdentificationID From MasterSupplierIdentification where SupplierNumber= @SupplierNumber) 
	and r.RequestStateID <> 5
	-----------------------------------------

	----Log open request before closing
   INSERT INTO [dbo].[ClosedOpenRequestLog]
           ([SupplierNumber]
           ,[LegalName]
           ,[RequestClosedBy]
           ,[RequestClosedDate]
           ,[TaskNumber]
           ,[RequestNumber])
	select distinct rsi.SupplierNumber as SupplierNumber, msd.LegalName as LegalName, @UserId, GETDATE(), @TaskNumber , STUFF((select distinct rsi2.SupplierRequestNumber + ';'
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
	----------------------------------

	---Close open request
	BEGIN TRY 
	BEGIN TRAN closeR 

		update r 
		set EditDate=getdate() 
		,EditUserID=@UserId 
		,r.RequestStateID=5 
		from request r  
		inner join #t t on t.RequestID=r.RequestID 

	COMMIT TRAN closeR 
	END TRY 
	BEGIN CATCH  
	ROLLBACK 
	END CATCH 
	--------------------------

END


select * from [dbo].[ClosedOpenRequestLog]
GO
