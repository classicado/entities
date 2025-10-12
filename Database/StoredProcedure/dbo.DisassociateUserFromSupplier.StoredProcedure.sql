USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DisassociateUserFromSupplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/07/28
-- Description:	Disassociate a user from a supplier
-- =============================================
CREATE PROCEDURE [dbo].[DisassociateUserFromSupplier]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@RequestUserID INT
   ,@MasterUserID INT
   ,@EditUserID INT
AS
    BEGIN
        SET NOCOUNT ON;

        DECLARE
            @ErrorMessage NVARCHAR(4000)
           ,@ErrorSeverity INT
           ,@ErrorState INT

        BEGIN TRY
            BEGIN TRANSACTION
			--Check if the user is a request user and set request inactive
            IF (@RequestUserID > 0 AND @RequestSupplierIdentificationID > 0)
                BEGIN
                    UPDATE
                        [dbo].[LinkRequestSupplierUser]
                    SET
                        [IsActive] = 0
                    WHERE
                        [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
                        AND [UserID] = @RequestUserID;

					--Remove link between contact and user
					IF EXISTS (SELECT 1 FROM [dbo].[LinkRequestContactUser] WHERE [UserID] = @RequestUserID)
					UPDATE [dbo].[RequestContact] SET
						[CSDUser] = 0
					WHERE [RequestContactID] IN 
												(SELECT 
													[RequestContactID]
												 FROM [dbo].[LinkRequestContactUser] WITH(NOLOCK)
												 WHERE 
													[UserID] = @RequestUserID);
                END
            ELSE
                IF (@MasterUserID > 0 AND @MasterSupplierIdentificationID > 0 ) 
					--Check if a master user must be disassosiated and create requests
                    BEGIN
                        DECLARE @RequestID INT
                        DECLARE @SupplierRequestNumber VARCHAR(50)
                        DECLARE @RequestContactID INT
                        DECLARE @MasterContactID INT

                        EXEC [dbo].[GetSupplierRequestNumber] @SupplierRequestNumber = @SupplierRequestNumber OUTPUT

						--Update existing conatct request
                        IF (@RequestSupplierIdentificationID > 0)
                            BEGIN
                                SET @RequestContactID = ISNULL((SELECT TOP 1
																	RC.[RequestContactID]
																  FROM [dbo].[RequestContact] rc WITH (NOLOCK)
																  INNER JOIN [dbo].[LinkRequestContact] lrc WITH (NOLOCK) ON lrc.[RequestContactID] = rc.[RequestContactID]
																  INNER JOIN [dbo].[RequestDetail] rd WITH (NOLOCK) ON rd.[RequestDetailID] = lrc.[RequestDetailID]
																  INNER JOIN [dbo].[LinkRequestContactUser] lrcu WITH (NOLOCK) ON lrcu.[RequestContactID] = rc.[RequestContactID]
																																  AND lrcu.[UserID] = @MasterUserID
																  INNER JOIN [dbo].[LinkRequestSupplier] lrs WITH (NOLOCK) ON lrs.[RequestID] = rd.[RequestID] AND lrs.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
																  INNER JOIN [dbo].[Request] r WITH (NOLOCK) ON r.[RequestID] = lrs.[RequestID]
																												AND r.[RequestStateID] <> 5
                                                              ), 0);

                                IF (@RequestContactID > 0)
									BEGIN
										UPDATE
											[dbo].[RequestContact]
										SET
											[CSDUser] = 0
										WHERE
											[RequestContactID] = @RequestContactID;
									END
                            END

						--Push new request to disassosiate user
                        INSERT INTO [dbo].[Request]
                                ([RequestActionID]
                                ,[RequestStateID]
                                ,[CreatedUserID]
                                ,[CreatedDate]
                                ,[EditUserID]
                                ,[EditDate]
                                )
                        VALUES
                                ((SELECT
                                    [RequestActionID]
                                  FROM
                                    [dbo].[MDRequestAction] WITH(NOLOCK)
                                  WHERE
                                    [Name] = 'AddSupplierRequest'
                                 )
                                ,(SELECT
                                    [RequestStateID]
                                  FROM
                                    [dbo].[MDRequestState] WITH(NOLOCK)
                                  WHERE
                                    [Name] = 'Closed'
                                 )
                                ,@EditUserID
                                ,GETDATE()
                                ,@EditUserID
                                ,GETDATE()
                                )

                        SET @RequestID = SCOPE_IDENTITY();

                        INSERT INTO [dbo].[RequestSupplierIdentification]
							([SupplierRequestNumber]
							,[SupplierNumber]
							,[SupplierInactiveReason]
							,[IsAssociated]
							,[IsActive]
							,[SupplierInactiveDate]
							,[CreateUserID]
							,[CreatedDate]
							,[EditUserID]
							,[EditDate]
							,[MasterSupplierIdentificationID])
                        SELECT
							 @SupplierRequestNumber
							,[SupplierNumber]
							,[SupplierInactiveReason]
							,[IsAssociated]
							,[IsActive]
							,[SupplierInactiveDate]
							,@EditUserID
							,GETDATE()
							,@EditUserID
							,GETDATE()
							,[MasterSupplierIdentificationID]
							FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK)
							WHERE
								[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

                        SET @RequestSupplierIdentificationID = SCOPE_IDENTITY();

                        INSERT INTO [dbo].[LinkRequestSupplier]
							([RequestID]
							,[RequestSupplierIdentificationID])
                        VALUES
							(@RequestID
							,@RequestSupplierIdentificationID)

                        INSERT INTO [dbo].[LinkRequestSupplierUser]
							([UserID]
							,[RequestSupplierIdentificationID]
							,[RoleID]
							,[IsActive])
                        SELECT
                             @MasterUserID
                            ,@RequestSupplierIdentificationID
                            ,[RoleID]
                            ,0
                        FROM
                            [dbo].[LinkMasterSupplierUser] WITH(NOLOCK)
                        WHERE
                            [UserID] = @MasterUserID
                            AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

                        SET @MasterContactID = (SELECT TOP 1
                                                    MC.[MasterContactID]
                                                FROM
                                                    [dbo].[MasterContact] MC WITH (NOLOCK)
												 LEFT JOIN LinkMasterContactType MCT WITH (NOLOCK) ON MCT.MasterContactID = MC.MasterContactID
                                                INNER JOIN [dbo].[MDContactType] mdct WITH (NOLOCK) ON mdct.[ContactTypeID] = MCT.[ContactTypeID]
                                                INNER JOIN [dbo].[LinkMasterSupplierContact] LMSC WITH (NOLOCK) ON LMSC.[MasterContactID] = MC.[MasterContactID]
																									AND LMSC.[MasterSupplierID] = @MasterSupplierIdentificationID
                                                INNER JOIN [dbo].[LinkMasterContactUser] LMCU WITH (NOLOCK) ON LMCU.[MasterContactID] = MC.[MasterContactID]
																												AND LMCU.[UserID] = @MasterUserID
                                               )

                        INSERT INTO RequestContact
							(ContactTypeID
							,PreferredCommunicationMethodID
							,Name
							,Surname
							,EmailAddress
							,TelephoneNumber
							,CellphoneNumber
							,FaxNumber
							,TollFreeNumber
							,WebsiteAddress
							,CreatedUserID
							,CreatedDate
							,EditUserID
							,EditDate
							,IsPreferred
							,IsActive
							,MasterContactID
							,IDTypeID
							,SAIDNumber
							,ForeignIDNumber
							,ForeignPassportNumber
							,WorkPermit
							,PreferCellphone
							,PreferEmail
							,PreferTelephone
							,PreferFax
							,PreferPostal
							,PreferSMS
							,CSDUser)
                        SELECT
                             MC.ContactTypeID
                            ,MC.PreferredCommunicationMethodID
                            ,MC.Name
                            ,MC.Surname
                            ,MC.EmailAddress
                            ,MC.TelephoneNumber
                            ,MC.CellphoneNumber
                            ,MC.FaxNumber
                            ,MC.TollFreeNumber
                            ,MC.WebsiteAddress
                            ,@EditUserID
                            ,GETDATE()
                            ,@EditUserID
                            ,GETDATE()
                            ,MC.IsPreferred
                            ,MC.IsActive
                            ,MC.MasterContactID
                            ,MC.IDTypeID
                            ,MC.SAIDNumber
                            ,MC.ForeignIDNumber
                            ,MC.ForeignPassportNumber
                            ,MC.WorkPermit
                            ,MC.PreferCellphone
                            ,MC.PreferEmail
                            ,MC.PreferTelephone
                            ,MC.PreferFax
                            ,MC.PreferPostal
                            ,MC.PreferSMS
                            ,0
                        FROM
                            [dbo].[MasterContact] MC WITH (NOLOCK)
                        WHERE
                            MC.[MasterContactID] = @MasterContactID;

                        SET @RequestContactID = SCOPE_IDENTITY();

                        INSERT INTO [dbo].[LinkRequestSupplierContact]
							([RequestContactID]
							,[RequestSupplierIdentificationID])
                        VALUES
							(@RequestContactID
							,@RequestSupplierIdentificationID);

                        INSERT INTO [dbo].[RequestDetail]
							([RequestID]
							,[RequestDetailActionID]
							,[RequestStateID]
							,[CreatedUserID]
							,[CreatedDate]
							,[EditUserID]
							,[EditDate])
                        VALUES
							(@RequestID
							,(SELECT
									[RequestActionID]
							  FROM
								[dbo].[MDRequestAction] WITH(NOLOCK)
								WHERE
									[Name] = 'AddContact'
								)
							,(SELECT
									[RequestStateID]
								FROM
									[dbo].[MDRequestState]  WITH(NOLOCK)
								WHERE
									[Name] = 'Closed'
								)
							,@EditUserID
							,GETDATE()
							,@EditUserID
							,GETDATE());

                        DECLARE @RequestDetailContactID INT;
                        SET @RequestDetailContactID = SCOPE_IDENTITY();

                        INSERT INTO [dbo].[LinkRequestContact]
							([RequestDetailID]
							,[RequestContactID])
                        VALUES
							(@RequestDetailContactID
							,@RequestContactID)

                        INSERT INTO [dbo].[LinkRequestContactUser]
							([RequestContactID]
							,[UserID])
                        VALUES
							(@RequestContactID
							,@MasterUserID);

						--Update Master Supplier user link
                        UPDATE
                            [dbo].[LinkMasterSupplierUser]
                        SET
                            [IsActive] = 0
                        WHERE
                            [UserID] = @MasterUserID
                            AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;

                        UPDATE
                            [dbo].[MasterContact]
                        SET
                            [CSDUser] = 0
                           ,[EditUserID] = @EditUserID
                           ,[EditDate] = GETDATE()
                        WHERE
                            [MasterContactID] = @MasterContactID;
                    END
            COMMIT TRANSACTION;
        END TRY
        BEGIN CATCH
            ROLLBACK TRANSACTION;
			
            SET @ErrorMessage = ERROR_MESSAGE();
            SET @ErrorSeverity = ERROR_SEVERITY();
            SET @ErrorState = ERROR_STATE();

            RAISERROR (@ErrorMessage,
				   @ErrorSeverity,
				   @ErrorState);
            RETURN;
        END CATCH
    END
GO
