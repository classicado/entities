USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetContactList]
    (
     @RequestSupplierIdentificationID INT
    ,@MasterSupplierIdentificationID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
     SELECT DISTINCT
            rc.RequestContactID ContactID
           ,rc.RequestContactID
           ,ISNULL(rc.MasterContactID, 0) MasterContactID
           ,lrs.RequestSupplierIdentificationID SupplierIdentificationID
           ,rc.IsPreferred
           ,rc.IsActive
           ,mdrs.Name RequestState
           ,rc.Name
           ,rc.Surname
           ,rc.EmailAddress
           ,rc.ContactTypeID
		   ,(SELECT STUFF( 
		               (SELECT ',' + mdcontype.Code
						  FROM LinkRequestContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = rc.RequestContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypeId
		    ,(SELECT STUFF(
		               (SELECT ',' + mdcontype.Name
						  FROM LinkRequestContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = rc.RequestContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) ContactType
		,rc.CellphoneNumber
           ,rc.IDTypeID
           ,mdit.Name IDType
           ,rc.SAIDNumber
           ,rc.ForeignIDNumber
           ,rc.ForeignPassportNumber
           ,rc.WorkPermit
           ,ISNULL(lrcu.UserID, 0) AS LinkedUserID
           ,rc.CSDUser
           ,CASE WHEN EXISTS (
				SELECT 1 FROM LinkRequestBankAccountContacts LRBC
				INNER JOIN RequestBankAccount RB ON RB.RequestBankAccountID = LRBC.RequestBankAccountID
				INNER JOIN LinkRequestSupplierBankAccount LRSB ON LRSB.RequestBankAccountID = RB.RequestBankAccountID
				WHERE LRSB.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
				AND LRBC.RequestContactID = rc.RequestContactID OR (LRBC.MasterContactID = ISNULL(rc.MasterContactID, 0) AND ISNULL(rc.MasterContactID, 0) > 0)
			)
				THEN CAST(0 AS BIT)
			ELSE
				iif(r.RequestStateID=1,CAST(1 AS BIT),CAST(0 AS BIT) ) 
			END CanDelete
           ,rd.RequestID
		   ,rc.EditUserID
		   ,rc.EditDate
		   ,(SELECT Top (1) OTP FROM UserOTP otpf 
		   inner join   LinkRequestContactUser lrc on lrc.UserID = otpf.UserID AND lrc.RequestContactID = rc.RequestContactID
		   WHERE  otpf.[MDOTPTypeID] = 2 )  as FundingPartnerOTP
        FROM RequestContact rc WITH (NOLOCK)
        JOIN LinkRequestContact lrc WITH (NOLOCK) ON lrc.RequestContactID = rc.RequestContactID
        JOIN RequestDetail rd WITH (NOLOCK) ON rd.RequestDetailID = lrc.RequestDetailID
        LEFT JOIN LinkRequestContactUser lrcu WITH (NOLOCK) ON lrcu.RequestContactID = rc.RequestContactID
        JOIN LinkRequestSupplier lrs WITH (NOLOCK) ON lrs.RequestID = rd.RequestID
        JOIN Request r WITH (NOLOCK) ON r.RequestID = lrs.RequestID AND r.RequestStateID <> 5
        JOIN MDRequestState mdrs WITH (NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
		JOIN LinkRequestContactType lrct WITH (NOLOCK) ON lrct.RequestContactID = rc.RequestContactID
        JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lrct.ContactTypeID
        LEFT JOIN MDIDType mdit WITH (NOLOCK) ON mdit.IDTypeID = rc.IDTypeID
		
		WHERE
            lrs.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
        UNION
        SELECT DISTINCT
            mc.MasterContactID ContactID
           ,0 RequestContactID
           ,mc.MasterContactID
           ,lmsc.MasterSupplierID SupplierIdentificationID
           ,mc.IsPreferred
           ,mc.IsActive
           ,iif(mc.IsActive = 1, 'Active', 'Inactive' ) RequestState
           ,mc.Name
           ,mc.Surname
           ,mc.EmailAddress
           ,mc.ContactTypeID
		   ,(SELECT STUFF(
		               (SELECT ',' + mdcontype.Code
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = mc.MasterContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, ''))  commaSeparatedContactTypeId
            ,(SELECT STUFF( 
		               (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = mc.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, ''))  ContactType
           ,mc.CellphoneNumber
           ,mc.IDTypeID
           ,mdit.Name IDType
           ,mc.SAIDNumber
           ,mc.ForeignIDNumber
           ,mc.ForeignPassportNumber
           ,mc.WorkPermit
           ,ISNULL(lmcu.UserID, 0) AS LinkedUserID
           ,mc.CSDUser
           ,CAST(0 AS BIT) CanDelete
           ,0 RequestID
		   ,mc.EditUserID
		   ,mc.EditDate
		   ,(SELECT Top (1) OTP FROM UserOTP otpf 
		   inner join   LinkMasterContactUser lmc on lmc.UserID = otpf.UserID AND lmc.MasterContactID = mc.MasterContactID
		   WHERE  otpf.[MDOTPTypeID] = 2 ) AS FundingPartnerOTP
        FROM
            MasterContact mc WITH (NOLOCK)
        INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID
        LEFT JOIN LinkMasterContactUser lmcu WITH (NOLOCK) ON lmcu.MasterContactID = mc.MasterContactID
		LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)  ON lmct.MasterContactID = mc.MasterContactID
        INNER JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lmct.ContactTypeID
        LEFT JOIN MDIDType mdit WITH (NOLOCK) ON mdit.IDTypeID = mc.IDTypeID
		LEFT JOIN (SELECT
                    RC.MasterContactID
                   FROM
                    RequestContact RC  WITH (NOLOCK) 
                   INNER JOIN LinkRequestContact LRC WITH (NOLOCK) ON LRC.RequestContactID = RC.RequestContactID
                   INNER JOIN RequestDetail RD WITH (NOLOCK) ON RD.RequestDetailID = LRC.RequestDetailID
                   INNER JOIN Request R WITH (NOLOCK) ON r.RequestID = RD.RequestID
                                           AND R.RequestStateID <> 5
                  ) J ON J.[MasterContactID] = mc.MasterContactID
        WHERE
            lmsc.MasterSupplierID = @MasterSupplierIdentificationID
            AND J.MasterContactID IS NULL
        ORDER BY
            Name
    END
GO
