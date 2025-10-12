USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityDefaultLocation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

---- =============================================
---- Author:		Sifikile Sokutu
---- Create date: 2016/06/21
---- Description: Selects a list of all RequestAddress per supplier
---- Usage:		EXEC [dbo].[GetCommodityDefaultLocation] 5,0
---- =============================================


CREATE PROCEDURE [dbo].[GetCommodityDefaultLocation]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @AddressList TABLE 
		([RequestAddressID] INT
		,[MasterAddressID] INT
		,[AddressTypeID] INT
		,[ProvinceID] INT
		,[DistrictID] INT
		,[WardID] INT
		,[WardCode] VARCHAR(MAX)
		,[IsPreferred] BIT);

	INSERT INTO  @AddressList  
	SELECT 
		 B.[RequestAddressID]
		,ISNULL(B.[MasterAddressID], 0) [MasterAddressID]
		,B.[AddressTypeID]
		,B.[ProvinceID]
		,B.[DistrictID]
		,B.[WardID]
        ,CASE WHEN B.[WardID] = 0 THEN 
			(SELECT	STUFF((SELECT ',' + RTRIM(WardCode)
			FROM MDWard 
			WHERE SuburbID  = B.SuburbID AND IsActive = 1
			FOR XML PATH(''), TYPE)
			.value('.','NVARCHAR(MAX)'),1,1,'') )
		 ELSE 
			L.[WardCode] 
		 END [WardCode]
		,B.[IsPreferred]
	FROM [dbo].[LinkRequestSupplierAddress] A
		INNER JOIN [dbo].[RequestAddress] B ON B.[RequestAddressID] = A.[RequestAddressID]
		INNER JOIN [dbo].[LinkRequestAddress] C ON C.[RequestAddressID] = B.[RequestAddressID]
		INNER JOIN [dbo].[RequestDetail] D ON D.[RequestDetailID] = C.[RequestDetailID] AND D.[RequestStateID] <> 5 --Not Closed
		INNER JOIN [dbo].[Request] E ON E.[RequestID] = D.[RequestID] AND E.[RequestStateID] <> 5 --Not Closed
		LEFT JOIN [dbo].[MDWard] L ON L.[WardID] = B.[WardID]
	WHERE 
		A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		
	 INSERT INTO  @AddressList  
	 SELECT 
		'' [RequestAddressID]
		,A.[MasterAddressID]
		,B.[AddressTypeID]
		,B.[ProvinceID]
		,B.[DistrictID]
		,B.[WardID]
         ,CASE WHEN B.[WardID] = 0 THEN 
			(SELECT	STUFF((SELECT ',' + RTRIM(WardCode) 
			FROM MDWard 
			WHERE SuburbID  = B.SuburbID  AND IsActive = 1
			FOR XML PATH(''), TYPE)
			.value('.','NVARCHAR(MAX)'),1,1,'') )
		 ELSE 
			I.[WardCode] 
		 END [WardCode]
		,B.[IsPreferred]

	 FROM [dbo].[LinkMasterSupplierAddress] A
		 INNER JOIN [dbo].[MasterAddress] B ON B.[MasterAddressID] = A.[MasterAddressID]
		 LEFT JOIN [dbo].[MDWard] I ON I.[WardID] = B.[WardID]
		 LEFT JOIN @AddressList J ON J.[MasterAddressID] = B.[MasterAddressID]
	 WHERE 
		[MasterSupplierID] = @MasterSupplierID
		AND J.[MasterAddressID] IS NULL;
		
	--check if a given supplier has a prefered address, if they do select it,
	--else select the first other available address in 
	IF (SELECT COUNT (RequestAddressID) FROM @AddressList WHERE IsPreferred = 1)>0 
		--there have been instances where a supplier has more than one prefered address
		SELECT TOP 1
			RequestAddressID
			,MasterAddressID
			,ProvinceID
			,DistrictID
			,WardID
			,WardCode
			,IsPreferred
		FROM 
			@AddressList
		WHERE
			IsPreferred = 1
	ELSE
		SELECT TOP 1
			 RequestAddressID
			,MasterAddressID
			,ProvinceID
			,DistrictID
			,WardID
			,WardCode
			,IsPreferred
		FROM 
			@AddressList
		ORDER BY AddressTypeID
END
GO
