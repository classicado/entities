USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAdditionalSupplierSearchRFQQueryParameters2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	 
-- =============================================
-- [dbo].[RPTAdditionalSupplierSearchRFQQueryParameters2] 'NMNTTESTRFQ001'


-- [RPTSupplierSearchRFQQueryParameters]  
CREATE    PROCEDURE [dbo].[RPTAdditionalSupplierSearchRFQQueryParameters2]
	 --@RFQID INT = NULL
	  @RFQ_Number varchar(50) =NULL
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and Deleted = 0 )  -- Newly implimented varibale.....

    SELECT  
		(Case when ExcludeSuppliersInvited = 1 then 'Invited, '
		     else ''
		end)
		+''+
	    (Case when ExcludeSuppliersIssuedAPurchaseOrder = 1 then 'Issued a Purchase Order, '
			  else ''
		 end)
		 +''+
	    (Case when ExcludeSuppliersAwarded = 1 then 'Awarded'
			  else ''
	     end) as ExcludeFilters,
		(case 
				when ExcludeSuppliersSelectedPeriod is null then '' 
				else ExcludeSuppliersSelectedPeriod end) as ExcludeSuppliersSelectedPeriod,
	    (case 
				when ExcludeSuppliersInvitedByThisOoSID = -1 then 'Any Oos' 
			    when ExcludeSuppliersInvitedByThisOoSID > 0 then 'This Oos'
			    else '' end) as ExcludeSuppliersInvitedByThisOoSID
  FROM  [SupplierSearchRFQQueryParameters] 
  WHERE RFQID =  @RFQID

END
GO
