USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SetLinkSupplierRFQ_ToViewed]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[SetLinkSupplierRFQ_ToViewed]
    @LinkSupplierRFQID int
	As
	Begin
	    declare @MDSupplierRFQStatusID as int
		declare @kount as int

		Set @MDSupplierRFQStatusID = (select MDSupplierRFQStatusID from [MDSupplierRFQStatus] where [Name] = 'Viewed')
		if (@MDSupplierRFQStatusID > 0)
		begin
			update [LinkSupplierRFQ] 
			set [MDSupplierRFQStatusID] = @MDSupplierRFQStatusID, 
			[Viewed] = 1,
			EditDate = GETDATE()
			where LinkSupplierRFQID= @LinkSupplierRFQID
		end 
	end
GO
