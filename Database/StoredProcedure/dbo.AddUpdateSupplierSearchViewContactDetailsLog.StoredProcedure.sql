USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchViewContactDetailsLog]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SupplierSearchViewContactDetailsLog
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchViewContactDetailsLog]
(
    @SupplierSearchViewContactDetailsLogID int,
    @ViewerUserID int,
    @ViewerOosID int,
    @ViewedSupplierNumber varchar(225),
    @PreferedContactName varchar(225),
    @PreferedContactSurname varchar(225),
    @PreferedContactEmail varchar(225),
    @PreferedContactCellphone varchar(225),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
    @SupplierSearchViewContactDetailsLogIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SupplierSearchViewContactDetailsLogID = 0)
BEGIN

INSERT INTO [dbo].[SupplierSearchViewContactDetailsLog]
(
    [ViewerUserID],
    [ViewerOosID],
    [ViewedSupplierNumber],
    [PreferedContactName],
    [PreferedContactSurname],
    [PreferedContactEmail],
    [PreferedContactCellphone],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate],
    [Deleted]
    
)
VALUES
(
    @ViewerUserID,
    @ViewerOosID,
    @ViewedSupplierNumber,
    @PreferedContactName,
    @PreferedContactSurname,
    @PreferedContactEmail,
    @PreferedContactCellphone,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @Deleted
    
)

SET @SupplierSearchViewContactDetailsLogIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[SupplierSearchViewContactDetailsLog]
SET
    [ViewerUserID] = @ViewerUserID,
    [ViewerOosID] = @ViewerOosID,
    [ViewedSupplierNumber] = @ViewedSupplierNumber,
    [PreferedContactName] = @PreferedContactName,
    [PreferedContactSurname] = @PreferedContactSurname,
    [PreferedContactEmail] = @PreferedContactEmail,
    [PreferedContactCellphone] = @PreferedContactCellphone,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [Deleted] = @Deleted
    
WHERE
    SupplierSearchViewContactDetailsLogID = @SupplierSearchViewContactDetailsLogID
    

SET @SupplierSearchViewContactDetailsLogIDOut = @SupplierSearchViewContactDetailsLogID

END
END
GO
