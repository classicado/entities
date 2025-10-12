USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQGoal]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[AddUpdateRFQGoal]
    @RFQID INT,
    @GoalID INT,
    @Description VARCHAR(250),
    @Points INT,
	@CreatedUserID INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM [dbo].[RFQGoals] WHERE GoalID = @GoalID)
    BEGIN
        UPDATE [dbo].[RFQGoals]
        SET Description = @Description,
            Points = @Points
        WHERE GoalID = @GoalID
    END
    ELSE
    BEGIN
        INSERT INTO [dbo].[RFQGoals] (RFQID, Description, Points, CreatedUserID, CreatedDate)
        VALUES (@RFQID, @Description, @Points, @CreatedUserID, GETDATE())
    END
END
GO
