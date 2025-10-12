USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnerDemographics]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetMasterOwnerDemographics] @MasterOwnershipID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[MasterOwnershipID]
        ,A.[DemographicsID] 
        ,B.[Name] [DemographicsName]
		,B.[Code] [DemographicsCode]
    FROM
        [dbo].[LinkMasterOwnershipDemographics] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDDemographics] B WITH(NOLOCK) ON B.[DemographicsID] = A.[DemographicsID]
    WHERE
        A.[MasterOwnershipID] = @MasterOwnershipID;
END
GO
