USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAddressDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE   PROCEDURE [dbo].[GetAddressDetails]
     @RequestAddressID INT
    ,@MasterAddressID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @AddressDetails TABLE
        ([RequestAddressID] INT NOT NULL
        ,[AddressTypeID] INT NOT NULL
        ,AddressSource VARCHAR(250) NULL
        ,[IsPreferred] BIT NOT NULL
		,[IsActive] BIT NOT NULL
        ,[AddressLine1] VARCHAR(50) NOT NULL
        ,[AddressLine2] VARCHAR(250) NULL
        ,[SuburbID] INT NULL
        ,[WardID] INT NULL
        ,[ProvinceID] INT NULL
        ,[MunicipalityID] INT NULL
        ,[DistrictID] INT NULL
        ,[CityID] INT NULL
        ,[PostalCode] VARCHAR(4) NULL
        ,[CountryID] INT NOT NULL
        ,[SameAsPostal] BIT NOT NULL
        ,[SameAsDelivery] BIT NOT NULL
        ,[SameAsPhysical] BIT NOT NULL
        ,[SameAsPayment] BIT NOT NULL
        ,[CreatedUserID] INT NOT NULL
        ,[CreatedDate] DATETIME NOT NULL
        ,[EditUserID] INT NOT NULL
        ,[EditDate] DATETIME NOT NULL
        ,[MasterAddressID] INT NULL
        ,[CreateUser] VARCHAR(250) NOT NULL
        ,[EditUser] VARCHAR(250) NOT NULL
		,[SubmitDate] VARCHAR(250) NOT NULL);

	INSERT INTO @AddressDetails
	SELECT
		 A.[RequestAddressID]
		,A.[AddressTypeID]
		,A.AddressSource
		,A.[IsPreferred]
		,A.[IsActive]
		,A.[AddressLine1]
		,A.[AddressLine2]
		,A.[SuburbID]
		,A.[WardID]
		,A.[ProvinceID]
		,A.[MunicipalityID]
		,A.[DistrictID]
		,A.[City] [CityID]
		,A.[PostalCode]
		,A.[CountryID]
		,A.[SameAsPostal]
		,A.[SameAsDelivery]
		,A.[SameAsPhysical]
		,A.[SameAsPayment]
		,A.[CreatedUserID]
		,A.[CreatedDate]
		,A.[EditUserID]
		,A.[EditDate]
		,ISNULL(A.[MasterAddressID], 0) [MasterAddressID]
		,B.[Email] [CreateUser]
		,C.[Email] [EditUser]
		,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate] 
	FROM [dbo].[RequestAddress] A WITH (NOLOCK)
	INNER JOIN ContactDetails B WITH (NOLOCK) ON B.[UserID] = A.[CreatedUserID]
	INNER JOIN ContactDetails C WITH (NOLOCK) ON C.[UserID] = A.[EditUserID]
	WHERE
		A.[RequestAddressID] = @RequestAddressID;

    INSERT INTO @AddressDetails
	SELECT
		'' [RequestAddressID]
		,A.[AddressTypeID]
		,A.AddressSource
		,A.[IsPreferred]
		,A.[IsActive]
		,A.[AddressLine1]
		,A.[AddressLine2]
		,A.[SuburbID]
		,A.[WardID]
		,A.[ProvinceID]
		,A.[MunicipalityID]
		,A.[DistrictID]
		,A.[CityID]
		,A.[PostalCode]
		,A.[CountryID]
		,A.[SameAsPostal]
		,A.[SameAsDelivery]
		,A.[SameAsPhysical]
		,A.[SameAsPayment]
		,A.[CreatedUserID]
		,A.[CreatedDate]
		,A.[EditUserID]
		,A.[EditDate]
		,A.[MasterAddressID]
		,B.[Email] [CreateUser]
		,C.[Email] [EditUser]
		,'1900-01-01 00:00:00' AS [SubmitDate]
	FROM [dbo].[MasterAddress] A WITH(NOLOCK)
	INNER JOIN [dbo].[ContactDetails] B WITH (NOLOCK) ON B.[UserID] = A.[CreatedUserID]
	INNER JOIN [dbo].[ContactDetails] C WITH (NOLOCK) ON C.[UserID] = A.[EditUserID]
	WHERE
		A.[MasterAddressID] = @MasterAddressID;

    SELECT
		 [RequestAddressID]
		,[AddressTypeID]
		,AddressSource
		,[IsPreferred]
		,[IsActive]
		,[AddressLine1]
		,[AddressLine2]
		,[SuburbID]
		,[WardID]
		,[ProvinceID]
		,[MunicipalityID]
		,[DistrictID]
		,[CityID]
		,[PostalCode]
		,[CountryID]
		,[SameAsPostal]
		,[SameAsDelivery]
		,[SameAsPhysical]
		,[SameAsPayment]
		,[CreatedUserID]
		,[CreatedDate]
		,[EditUserID]
		,[EditDate]
		,[MasterAddressID]
		,[CreateUser]
		,[EditUser]
		,[SubmitDate]
    FROM
        @AddressDetails;
END
GO
