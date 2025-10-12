USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterTGCSAByIDNumberMemberID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetMasterTGCSAByIDNumberMemberID]
(
	@MasterAccreditationID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT 
		[MasterTGCSAID]
      ,[MasterAccreditationID]
      ,[StatusText]
      ,[StarGrading]
      ,[Category]
      ,[SubCategory]
      ,[Url]
      ,[AssessmentDate]
      ,[ExpiryDate]
      ,[VerificationDate]
      ,[MemberID]
      ,[IdentificationNumber]
      ,[CreateDate]
      ,[CreateUserID]
      ,[EditDate]
      ,[EditUserID]
	FROM 
		[dbo].[MasterTGCSA] TGCSA WITH (NOLOCK)
	WHERE 
		TGCSA.MasterAccreditationID = @MasterAccreditationID
END
GO
