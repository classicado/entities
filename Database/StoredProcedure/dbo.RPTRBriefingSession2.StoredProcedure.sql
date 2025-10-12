USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRBriefingSession2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--  [RPTRBriefingSession2] '34576','RFQ/05/05/230/TRINKETS','2024-05-06','2024-06-06'
CREATE  PROCEDURE [dbo].[RPTRBriefingSession2] 
    -- Add the parameters for the stored procedure here
     @LoggedUser INT = NULL
   
	,@RFQ_Number varchar(50) =NULL
	 --,@RFQID int = NULL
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
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number )  -- Newly implimented varibale.....
  SELECT DISTINCT
     
	
		r.EditDate,
		Case when r.EnquiryEmail = 'csd.rfqbatch@treasury.gov.za' THEN ''  ELSE c.Email  END  as 'CreatedBy',
		r.IsThereBriefingSession,
        r.IsBriefingSessionCompulsory,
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
--      [RFQLogID] DESC 
END
GO
