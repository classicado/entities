USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSearchCommodityQuestionnare]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSearchCommodityQuestionnare] 
@CommoditySearchPhrase VARCHAR(200) = '', 
@QuestionnareNumber VARCHAR(200) = '',
@MyQuestionnare bit = 0,
@LoggedInUser INT = 0,
@GovermentID INT = 0,
@QuestionnareStatus INT = 0,
@SupplierCommodityQuestionnareID int = 0,
@Authorise int = 0

AS
     BEGIN
         SET NOCOUNT ON;
		 
		IF (@MyQuestionnare = 1) 
			BEGIN 
					    IF (@Authorise = 1)
								BEGIN 
											SELECT segment.CommoditySegmentID AS SegmentID,
																segment.Code AS SegmentCode,
																	   segment.Name AS SegmentName,
																	   family.CommodityFamilyID AS FamilyID,
																	   family.Code AS FamilyCode,
																	   family.Name AS FamilyName,
																	   class.CommodityClassID AS ClassID,
																	   class.Code AS ClassCode,
																	   class.Name AS ClassName,
																	   commodity.CommodityID AS CommodityID,
																	   commodity.Code AS CommodityCode,
																	   commodity.Name AS CommodityName
																	   ,scq.SupplierCommodityQuestionnareID
																	   ,scq.QuestionnareNumber
																	   ,scq.CommodityID
																	   ,scq.CreatedUserID
																	   --,convert(date,scq.CreatedDate , 103) AS CreatedDates
																	   ,CONVERT(varchar,scq.CreatedDate , 120) AS CreatedDates
																	   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN CONVERT(varchar,scq.AuthorisedDate, 120) ELSE '' END) AS AuthorisedDates
																	   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN CONVERT(varchar,scq.EditDate, 120) ELSE '' END) AS EditDates
																	   ,scq.CreatedDate
																	   ,scq.EditUserID
																	   ,scq.EditDate
																	   ,scq.AuthorisedBy
																	   ,cx.Email as CreatedByUser
																	   ,scq.AuthorisedDate															  
																	   ,scq.QuestionnareEndDate
																	   ,scq.MDQuestionaireStatusID
																	   ,qs.Name
																	   ,scq.MDSupplierCommodityQuestionarerRejectionReasonID
																	   ,scq.IsActive
																	   ,qs.Name as QuestionnareStatus
																	   ,scq.SupplierCommodityQuestionnareID
																	   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.EditUserID) ELSE '' END) AS EditByUserID
																	   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.AuthorisedBy) ELSE '' END) AS AuthorisedByEmail
																	   ,''  as Comments
															   		   ,rej.Name as  RejectedReason
										FROM dbo.MDCommoditySegment AS segment
										INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
										INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
										INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
										INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
										INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
										INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID 
										LEFT JOIN SupplierCommodityQuestionnareComment scc ON scc.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID
										LEFT JOIN MDCommodityQuestionarerRejectionReason rej ON rej.MDCommodityQuestionarerRejectionReasonID = scq.MDSupplierCommodityQuestionarerRejectionReasonID
										WHERE scq.QuestionnareNumber  LIKE '%' + @QuestionnareNumber + '%'
	     								AND (commodity.Name LIKE '%' + @CommoditySearchPhrase + '%'  )
										AND scq.MDGovermentID = (CASE WHEN @GovermentID = 0 THEN scq.MDGovermentID ELSE @GovermentID END)
										AND scq.MDQuestionaireStatusID = (CASE WHEN @QuestionnareStatus = 0 THEN scq.MDQuestionaireStatusID ELSE @QuestionnareStatus END)
										AND scq.SupplierCommodityQuestionnareID = (CASE WHEN @SupplierCommodityQuestionnareID = 0 THEN scq.SupplierCommodityQuestionnareID ELSE @SupplierCommodityQuestionnareID END)
										AND QS.EventCode = 'QUESTIONARE_DRAFT' OR  QS.EventCode = 'QUESTIONARE_REVISE'
										ORDER BY qs.Code ASC, scq.CreatedDate DESC
							 END
						 ELSE
							 BEGIN 
												SELECT segment.CommoditySegmentID AS SegmentID,
																	segment.Code AS SegmentCode,
																		   segment.Name AS SegmentName,
																		   family.CommodityFamilyID AS FamilyID,
																		   family.Code AS FamilyCode,
																		   family.Name AS FamilyName,
																		   class.CommodityClassID AS ClassID,
																		   class.Code AS ClassCode,
																		   class.Name AS ClassName,
																		   commodity.CommodityID AS CommodityID,
																		   commodity.Code AS CommodityCode,
																		   commodity.Name AS CommodityName
																		   ,scq.SupplierCommodityQuestionnareID
																		   ,scq.QuestionnareNumber
																		   ,scq.CommodityID
																		   ,scq.CreatedUserID
																		   --,convert(date,scq.CreatedDate , 103) AS CreatedDates
																		   ,CONVERT(varchar,scq.CreatedDate , 120) AS CreatedDates
																		   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN CONVERT(varchar,scq.EditDate, 120) ELSE '' END) AS EditDates
																		   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN CONVERT(varchar,scq.AuthorisedDate, 120) ELSE '' END) AS AuthorisedDates
																		   ,scq.CreatedDate
																		   ,scq.EditUserID
																		   ,scq.EditDate
																		   ,scq.AuthorisedBy
																		   ,cx.Email as CreatedByUser
																		   ,scq.AuthorisedDate															  
																		   ,scq.QuestionnareEndDate
																		   ,scq.MDQuestionaireStatusID
																		   ,qs.Name
																		   ,scq.MDSupplierCommodityQuestionarerRejectionReasonID
																		   ,scq.IsActive
																		   ,qs.Name as QuestionnareStatus
																		   ,scq.SupplierCommodityQuestionnareID
																		   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.EditUserID) ELSE '' END) AS EditByUserID
																		   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.AuthorisedBy) ELSE '' END) AS AuthorisedByEmail
																		   ,''  as Comments
															   			   ,rej.Name as  RejectedReason
											FROM dbo.MDCommoditySegment AS segment
											INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
											INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
											INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
											INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
											INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
											INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID 
											LEFT JOIN MDCommodityQuestionarerRejectionReason rej ON rej.MDCommodityQuestionarerRejectionReasonID = scq.MDSupplierCommodityQuestionarerRejectionReasonID
											WHERE scq.QuestionnareNumber   LIKE '%' + @QuestionnareNumber + '%'
		     								AND (commodity.Name LIKE '%' + @CommoditySearchPhrase + '%'  )
											AND scq.MDGovermentID = (CASE WHEN @GovermentID = 0 THEN scq.MDGovermentID ELSE @GovermentID END)
											AND scq.MDQuestionaireStatusID = (CASE WHEN @QuestionnareStatus = 0 THEN scq.MDQuestionaireStatusID ELSE @QuestionnareStatus END)
											AND scq.SupplierCommodityQuestionnareID = (CASE WHEN @SupplierCommodityQuestionnareID = 0 THEN scq.SupplierCommodityQuestionnareID ELSE @SupplierCommodityQuestionnareID END)
											AND QS.EventCode = 'QUESTIONARE_CREATED'
											ORDER BY qs.Code ASC, scq.CreatedDate DESC
									END


		
					END;
		 ELSE 
		  BEGIN 
								SELECT segment.CommoditySegmentID AS SegmentID,
														segment.Code AS SegmentCode,
															   segment.Name AS SegmentName,
															   family.CommodityFamilyID AS FamilyID,
															   family.Code AS FamilyCode,
															   family.Name AS FamilyName,
															   class.CommodityClassID AS ClassID,
															   class.Code AS ClassCode,
															   class.Name AS ClassName,
															   commodity.CommodityID AS CommodityID,
															   commodity.Code AS CommodityCode,
															   commodity.Name AS CommodityName
															   ,scq.SupplierCommodityQuestionnareID
															   ,scq.QuestionnareNumber
															   ,scq.CommodityID
															   ,scq.CreatedUserID
						     								   ,CONVERT(varchar,scq.CreatedDate , 120) AS CreatedDates
															   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN CONVERT(varchar,scq.EditDate, 120) ELSE '' END) AS EditDates
															   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN CONVERT(varchar,scq.AuthorisedDate, 120) ELSE '' END) AS AuthorisedDates
															   ,scq.CreatedDate
															   ,scq.EditUserID
															   ,scq.EditDate
															   ,scq.AuthorisedBy
															   ,cx.Email as CreatedByUser
															   ,scq.AuthorisedDate
															   ,scq.QuestionnareEndDate
															   ,scq.MDQuestionaireStatusID
															   ,qs.Name
															   ,scq.MDSupplierCommodityQuestionarerRejectionReasonID
															   ,scq.IsActive
															   ,qs.Name as QuestionnareStatus
															   ,scq.SupplierCommodityQuestionnareID
															   ,(CASE WHEN scq.EditUserID IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.EditUserID) ELSE '' END) AS EditByUserID
															   ,(CASE WHEN scq.AuthorisedBy IS NOT NULL THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = scq.AuthorisedBy) ELSE '' END) AS AuthorisedByEmail
															   ,'' as Comments
															   ,rej.Name as  RejectedReason
						        FROM dbo.MDCommoditySegment AS segment
								INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
								INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
								INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
								INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
								INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
								INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID 
								LEFT JOIN MDCommodityQuestionarerRejectionReason rej ON rej.MDCommodityQuestionarerRejectionReasonID = scq.MDSupplierCommodityQuestionarerRejectionReasonID
								WHERE scq.QuestionnareNumber  LIKE '%' + @QuestionnareNumber + '%'
								AND (commodity.Name LIKE '%' + @CommoditySearchPhrase + '%'  )
								AND scq.MDGovermentID = (CASE WHEN @GovermentID = 0 THEN scq.MDGovermentID ELSE @GovermentID END)
								AND scq.MDQuestionaireStatusID = (CASE WHEN @QuestionnareStatus = 0 THEN scq.MDQuestionaireStatusID ELSE @QuestionnareStatus END)
								AND scq.SupplierCommodityQuestionnareID = (CASE WHEN @SupplierCommodityQuestionnareID = 0 THEN scq.SupplierCommodityQuestionnareID ELSE @SupplierCommodityQuestionnareID END)
								ORDER BY qs.Code ASC, scq.CreatedDate DESC
			 END;		 

END;
GO
