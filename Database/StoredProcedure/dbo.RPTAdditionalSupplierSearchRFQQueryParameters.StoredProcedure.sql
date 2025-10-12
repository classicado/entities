USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAdditionalSupplierSearchRFQQueryParameters]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	 
-- =============================================
-- [RPTSupplierSearchRFQQueryParameters]  
CREATE PROCEDURE [dbo].[RPTAdditionalSupplierSearchRFQQueryParameters]
	 @RFQID INT = NULL
AS
BEGIN
	SET NOCOUNT ON;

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
  WHERE RFQID = @RFQID

END
GO
