USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRBriefingSession]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--  [RPTRBriefingSession]  '34576','3400','2024/04/18','2024/05/14'
CREATE  PROCEDURE [dbo].[RPTRBriefingSession] 
    -- Add the parameters for the stored procedure here
     @LoggedUser INT = NULL
    ,@RFQID int = NULL
    ,@StartDate DATETIME= NULL
    ,@EndDate   DATETIME= NULL 
AS
BEGIN
    -- SET NOCOUNT ON added to prevent extra result sets from
    -- interfering with SELECT statements.
    SET NOCOUNT ON;
    SET transaction isolation level read uncommitted;
  
    DECLARE @EndDateTime DATETIME; 
    DECLARE @UserGuidID UNIQUEIDENTIFIER;
    SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
		SET NOCOUNT ON;

	SELECT DISTINCT
     
	
		r.EditDate,
		Case when r.EnquiryEmail = 'csd.rfqbatch@treasury.gov.za' THEN ''  ELSE c.Email  END  as 'CreatedBy',
		Case when r.IsThereBriefingSession = 1 then 'Yes' ELSE 'No' END as IsThereBriefingSession ,
		Case when r.IsBriefingSessionCompulsory = 1 then 'Yes' ELSE 'No' END as IsBriefingSessionCompulsory, 
        (Case 
        when (BriefingSessionDateTime is null
               or BriefingSessionDateTime   <'2023-01-01'
               ) 
        then '' ELSE convert(varchar, r.BriefingSessionDateTime , 20) END) as 'BriefingSessionDateTime',
        r.BriefingSessionVenueLink 
		
	FROM
        [RFQ] r 
        LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		LEFT JOIN ContactDetails cc on cc.UserID = r.EditUserID
	    LEFT JOIN MDRFQStatus s on s.MDRFQStatusID = r.MDRFQStatusID
		LEFT JOIN MDRFQCancellationReasons cr on cr.MDRFQCancellationReasonID = r.MDRFQCancellationReasonID
		INNER JOIN MDGovernmentType d on r.[OOSPublisherID] = d.[GovernmentTypeID]
		LEFT JOIN MDRFQAuthoriserStatus au on au.MDRFQAuthoriserStatusID = r.MDRFQAuthoriserStatusID
	WHERE
		RFQID = @RFQID AND r.BriefingSessionDateTime is not null AND r.BriefingSessionVenueLink is not null     ---@RFQID

	   ORDER BY
      r.[EditDate] DESC
END
GO
