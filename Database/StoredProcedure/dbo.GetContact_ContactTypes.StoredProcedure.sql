USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContact_ContactTypes]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sithembiso Makhanya
-- Create date: 2017-05-08
-- Description:	Get a list of all a contact types associated with a Contact
-- Usage exec [dbo].[GetContactList_ContactTypes] 1, 2233
-- =============================================
CREATE PROCEDURE [dbo].[GetContact_ContactTypes]
    (
     @RequestSupplierIdentificationID INT
    ,@MasterSupplierIdentificationID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
        SELECT
              rct.ContactTypeID
             ,mdct.EventCode AS ContactType 
		  FROM RequestContact rc WITH (NOLOCK)
          JOIN LinkRequestContact lrc WITH (NOLOCK) ON lrc.RequestContactID = rc.RequestContactID
          JOIN RequestDetail rd WITH (NOLOCK) ON rd.RequestDetailID = lrc.RequestDetailID
          LEFT JOIN LinkRequestContactUser lrcu WITH (NOLOCK) ON lrcu.RequestContactID = rc.RequestContactID
          JOIN LinkRequestSupplier lrs WITH (NOLOCK) ON lrs.RequestID = rd.RequestID
          JOIN Request r WITH (NOLOCK) ON r.RequestID = lrs.RequestID AND r.RequestStateID <> 5
          JOIN MDRequestState mdrs WITH (NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
		  LEFT JOIN LinkRequestContactType rct WITH (NOLOCK) ON rct.RequestContactID = rc.RequestContactID
          JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = rct.ContactTypeID
          LEFT JOIN MDIDType mdit WITH (NOLOCK) ON mdit.IDTypeID = rc.IDTypeID
         WHERE lrs.RequestSupplierIdentificationID = @RequestSupplierIdentificationID

        UNION

        SELECT
              mct.ContactTypeID
             ,mdct.EventCode AS ContactType
		  FROM MasterContact mc WITH (NOLOCK)
          JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID
          LEFT JOIN LinkMasterContactUser lmcu WITH (NOLOCK) ON lmcu.MasterContactID = mc.MasterContactID
		  LEFT JOIN LinkMasterContactType mct WITH (NOLOCK) ON mct.MasterContactID = mc.MasterContactID
          JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = mct.ContactTypeID
          LEFT JOIN MDIDType mdit WITH (NOLOCK) ON mdit.IDTypeID = mc.IDTypeID
          LEFT JOIN (
		             SELECT
                           RC.MasterContactID
                       FROM RequestContact RC  WITH (NOLOCK) 
                       JOIN LinkRequestContact LRC WITH (NOLOCK) ON LRC.RequestContactID = RC.RequestContactID
                       JOIN RequestDetail RD WITH (NOLOCK) ON RD.RequestDetailID = LRC.RequestDetailID
                       JOIN Request R WITH (NOLOCK) ON r.RequestID = RD.RequestID
                                                   AND R.RequestStateID <> 5
                  ) J ON J.[MasterContactID] = mc.MasterContactID
         WHERE lmsc.MasterSupplierID = @MasterSupplierIdentificationID
           AND J.MasterContactID IS NULL
    END 
GO
