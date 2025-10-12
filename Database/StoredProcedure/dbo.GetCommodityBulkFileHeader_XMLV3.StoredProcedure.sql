USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityBulkFileHeader_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCommodityBulkFileHeader_XMLV3] (  @BulkFileJobID int =3405 ,@ShowDates bit =1, @FileNumber int =1, @PageSize int = 20000)
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
  

  IF @ShowDates = 1 
  BEGIN 
	SELECT 
	(
   
		SELECT DISTINCT
				 f.FileName as 'FileName'
				,f.FileNumber
				,msi.MasterSupplierIdentificationID
				,msi.SupplierNumber 	
		FROM BulkCommodityFile f
			INNER JOIN BulkCommodityFileSupplier s on s.BulkFileID = f.BulkCommodityFileID
			INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID
		WHERE f.BulkCommodityFileJobID = @BulkFileJobID  
		ORDER BY f.FileNumber
		OFFSET (@FileNumber-1)*@PageSize ROWS
		FETCH NEXT @PageSize ROWS ONLY

		FOR XML PATH('Supplier'),  ELEMENTS XSINIL, TYPE  ,ROOT('Suppliers')

	 ) as COL_XML

 END
 ELSE 
 BEGIN 
	SELECT 
	(
   
		SELECT DISTINCT 
				 f.FileName as 'FileName'
				,f.FileNumber
				,d.MasterSupplierIdentificationID
				,ms.SupplierNumber
		from BulkFile f
		INNER JOIN BulkCommodityFileSupplier s on s.BulkFileID = f.BulkFileID
		INNER JOIN dbo.[MasterSupplierIdentification] ms WITH  (NOLOCK) ON s.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
		INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
		INNER JOIN   dbo.[MasterCommodity] A WITH (NOLOCK)  ON B.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN SupplierCommoditiesBulkFileXMLLastWriteDates d on d.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID  and 
		(  --if daily
			(f.BulkType = 'daily' AND dateadd(day,datediff(day,1, A.EditDate),0) = dateadd(day,datediff(day,1, s.SupplierEditDate),0) )
			OR 
			(f.BulkType = 'monthly' AND convert(varchar(7), A.EditDate, 126) = convert(varchar(7), s.SupplierEditDate, 126) )
		)
		WHERE f.BulkFileJobID = @BulkFileJobID 

		ORDER BY f.FileNumber
		OFFSET (@FileNumber-1)*@PageSize ROWS
		FETCH NEXT @PageSize ROWS ONLY

		FOR XML PATH('Supplier'),  ELEMENTS XSINIL, TYPE  ,ROOT('Suppliers')

	 ) as COL_XML

 END

END
GO
