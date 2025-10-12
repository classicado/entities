USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQLog2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--  [RPTRFQLog2] '34576','RFQ/05/05/230/TRINKETS','2024-05-06','2024-06-06'
CREATE   PROCEDURE [dbo].[RPTRFQLog2] 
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
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number AND Deleted = 0)  -- Newly implimented varibale.....
  
  
    -- Insert statements for procedure here
   SELECT DISTINCT
    --l.[RFQLogID]
    l.[RFQID]
    ,l.[OOSPublisherID]
    ,l.[OOsRFQCode]
    ,l.[CSDRFQCode]
    ,l.[Title]
    ,l.[RFQDistributorUserID]
    ,l.[GeneralInformation]
    ,convert(varchar, l.[StartDate] , 20) as 'StartDate'
    ,convert(varchar, l.[ClosingDate] , 20) as 'ClosingDate'
    ,convert(varchar, l.[EditDate] , 20) as 'CreatedDate'
    ,l.[EditUserID]
	,convert(varchar, l.[EditDate] , 20)  as 'EditDate'
    --,convert(varchar, l.[EditDate] , 20) as 'EditDate'
    ,l.[Deleted]
    ,l.[CreatedUserID]
    --,c.Email as 'CreatedBy'
	,c.Email    as 'CreatedBy'
    ,l.[EnquiryEmail]
    ,l.[MDRFQStatusID]
    ,l.[MDRFQCancellationReasonID] 
--  ,s.Name  as  RFQStatus 
     ,( Case
            when aus.MDRFQAuthoriserStatusID = 5 then CONCAT(aus.Name,' - ',r.Name)
				when l.MDRFQStatusID = 4 and l.MDRFQAuthoriserStatusID=6 then s.Name 
            when aus.MDRFQAuthoriserStatusID IS NOT NULL Then aus.Name
		
            when l.MDRFQStatusID = 6 then CONCAT(s.Name,' - ',r.Name)
            when l.MDRFQStatusID = 3 then CONCAT(s.Name,' - ',r.Name)
            when l.MDRFQStatusID = 9 then CONCAT(s.Name,' - ',r.Name)
            ELSE s.Name
           END
        ) as 'RFQStatus'
    ,l.[InvitedSupplierCount]
    ,l.[RFQFilesCount] 
    ,Format( l.ValidityDate , 'yyyy-MM-dd') as 'ValidityDate'
 
    , (Case when IsThereBriefingSession = 1 then 'Yes' ELSE 'No' END) as IsThereBriefingSession 
    , (Case when IsBriefingSessionCompulsory = 1 then 'Yes' ELSE 'No' END) as IsBriefingSessionCompulsory 
    , (Case 
        when (BriefingSessionDateTime is null
              -- or cast(BriefingSessionDateTime as varchar(20)) ='1900-01-01 00:00:00.000'
              -- or cast(BriefingSessionDateTime as varchar(20)) ='1900-01-01 00:00:00'
               or BriefingSessionDateTime   <'2023-01-01'
               ) 
        then '' ELSE convert(varchar, l.BriefingSessionDateTime , 20) END) as 'BriefingSessionDateTime'
    ,BriefingSessionVenueLink,
		WG.GroupName
    FROM [RFQLog]  l
    inner join ContactDetails c on c.UserID = l.EditUserID 

		left join LinkRFQWorkflowGroup ll on l.RFQID=ll.RFQID
	left join WorkflowGroup WG on ll.WorkflowGroupId = WG.WorkflowGroupId 

    left join MDRFQStatus s  on s.MDRFQStatusID = l.[MDRFQStatusID]
    left join MDRFQAuthoriserStatus aus  on aus.MDRFQAuthoriserStatusID = l.MDRFQAuthoriserStatusID
    left join MDRFQCancellationReasons r on r.MDRFQCancellationReasonID = l.MDRFQCancellationReasonID
    WHERE   l.RFQID = @RFQID AND L.Deleted = 0
    ORDER BY
    [EditDate] DESC
--      [RFQLogID] DESC 
END
GO
