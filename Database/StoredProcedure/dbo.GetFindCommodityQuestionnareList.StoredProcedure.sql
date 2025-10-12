USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetFindCommodityQuestionnareList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetFindCommodityQuestionnareList] 
@CommodityId int = 0, 
@GovermentID INT = 0,
@LoggedGovermentID INT = 0,
@MDQuestionaireStatusID INT = 0
AS
  BEGIN
         SET NOCOUNT ON;		 

					 

					 IF OBJECT_ID('tempdb..#QuestionnareList1') IS NOT NULL
				     DROP TABLE #QuestionnareList1;


					  IF OBJECT_ID('tempdb..#QuestionnareList2') IS NOT NULL
					  DROP TABLE #QuestionnareList2;

					   IF OBJECT_ID('tempdb..#QuestionnareList3') IS NOT NULL
					  DROP TABLE #QuestionnareList3;

					 IF (@GovermentID = 0)
						BEGIN 

								 SELECT scq.SupplierCommodityQuestionnareID, Count(*) as 'Number Of Questions' 
										 INTO #QuestionnareList3
										 FROM SupplierCommodityQuestionnare scq 
												INNER JOIN [dbo].[CommodityQuestionnareAssessmentDetail] cqadt 												
												ON scq.SupplierCommodityQuestionnareID = cqadt.SupplierCommodityQuestionnareID		
												WHERE scq.MDGovermentID = @LoggedGovermentID
												GROUP BY scq.SupplierCommodityQuestionnareID
				


											SELECT 
													commodity.CommodityID AS CommodityID,
													commodity.Code AS CommodityCode,
													commodity.Name AS CommodityName
													,scq.SupplierCommodityQuestionnareID
													,scq.QuestionnareNumber
													,scq.CommodityID
													,convert(date,scq.CreatedDate , 103) AS CreatedDates
													,gov.Name as OrganOfState
													,scq.QuestionnareEndDate
													,scq.MDQuestionaireStatusID
		    										,qs.Name as QuestionnareStatus
													,scq.SupplierCommodityQuestionnareID	
													,qc.[Number Of Questions]
								FROM dbo.MDCommoditySegment AS segment
								INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
								INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
								INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
								INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
								INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
								INNER JOIN MDGovernmentType gov ON gov.GovernmentTypeID = scq.MDGovermentID
								INNER JOIN #QuestionnareList3 qc on qc.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID 
								WHERE scq.MDGovermentID = @LoggedGovermentID
								AND (qs.EventCode = 'QUESTIONARE_EXPIRED' OR qs.EventCode = 'QUESTIONARE_REJECT')
								AND (commodity.CommodityID = @CommodityId)
								--AND (qs.EventCode = 'QUESTIONARE_ACTIVE' OR qs.EventCode = 'QUESTIONARE_EXPIRED')
								AND (scq.MDQuestionaireStatusID = (CASE WHEN @MDQuestionaireStatusID = 0 THEN scq.MDQuestionaireStatusID ELSE @MDQuestionaireStatusID END))
								ORDER BY qs.Code ASC, scq.CreatedDate DESC
								
								DROP TABLE #QuestionnareList3;
			
				       END
					 
					 IF (@GovermentID = @LoggedGovermentID)
						BEGIN 

								 SELECT scq.SupplierCommodityQuestionnareID, Count(*) as 'Number Of Questions' 
										 INTO #QuestionnareList1
										 FROM SupplierCommodityQuestionnare scq 
												INNER JOIN [dbo].[CommodityQuestionnareAssessmentDetail] cqadt 
												ON scq.SupplierCommodityQuestionnareID = cqadt.SupplierCommodityQuestionnareID
												WHERE scq.MDGovermentID =  @GovermentID 
												GROUP BY scq.SupplierCommodityQuestionnareID
				


											SELECT 
													commodity.CommodityID AS CommodityID,
													commodity.Code AS CommodityCode,
													commodity.Name AS CommodityName
													,scq.SupplierCommodityQuestionnareID
													,scq.QuestionnareNumber
													,scq.CommodityID
													,convert(date,scq.CreatedDate , 103) AS CreatedDates
													,gov.Name as OrganOfState
													,scq.QuestionnareEndDate
													,scq.MDQuestionaireStatusID
		    										,qs.Name as QuestionnareStatus
													,scq.SupplierCommodityQuestionnareID	
													,qc.[Number Of Questions]
								FROM dbo.MDCommoditySegment AS segment
								INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
								INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
								INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
								INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
								INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
								INNER JOIN MDGovernmentType gov ON gov.GovernmentTypeID = scq.MDGovermentID
								INNER JOIN #QuestionnareList1 qc on qc.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID 
								WHERE scq.MDGovermentID = @GovermentID
								AND (qs.EventCode = 'QUESTIONARE_EXPIRED' OR qs.EventCode = 'QUESTIONARE_REJECT')
								AND (commodity.CommodityID = @CommodityId)
								--AND (qs.EventCode = 'QUESTIONARE_ACTIVE' OR qs.EventCode = 'QUESTIONARE_EXPIRED')
								AND (scq.MDQuestionaireStatusID = (CASE WHEN @MDQuestionaireStatusID = 0 THEN scq.MDQuestionaireStatusID ELSE @MDQuestionaireStatusID END))
								ORDER BY qs.Code ASC, scq.CreatedDate DESC
								
								DROP TABLE #QuestionnareList1;
			
				       END
				  ELSE
					   BEGIN
								SELECT scq.SupplierCommodityQuestionnareID, Count(*) as 'Number Of Questions' 
										 INTO #QuestionnareList2
										 FROM SupplierCommodityQuestionnare scq 
												INNER JOIN [dbo].[CommodityQuestionnareAssessmentDetail] cqadt 
												ON scq.SupplierCommodityQuestionnareID = cqadt.SupplierCommodityQuestionnareID		
												WHERE scq.MDGovermentID = @GovermentID
												GROUP BY scq.SupplierCommodityQuestionnareID
				


											SELECT 
													commodity.CommodityID AS CommodityID,
													commodity.Code AS CommodityCode,
													commodity.Name AS CommodityName
													,scq.SupplierCommodityQuestionnareID
													,scq.QuestionnareNumber
													,scq.CommodityID
													,convert(date,scq.CreatedDate , 103) AS CreatedDates
													,gov.Name as OrganOfState
													,scq.QuestionnareEndDate
													,scq.MDQuestionaireStatusID
		    										,qs.Name as QuestionnareStatus
													,scq.SupplierCommodityQuestionnareID	
													,qc.[Number Of Questions]
									FROM dbo.MDCommoditySegment AS segment
									INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
									INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
									INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
									INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
									INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
									INNER JOIN MDGovernmentType gov ON gov.GovernmentTypeID = scq.MDGovermentID
									INNER JOIN #QuestionnareList2 qc on qc.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID 
									WHERE scq.MDGovermentID = @GovermentID
									AND (qs.EventCode = 'QUESTIONARE_ACTIVE' OR qs.EventCode = 'QUESTIONARE_EXPIRED')
									AND (commodity.CommodityID = @CommodityId)
									--AND (qs.EventCode = 'QUESTIONARE_ACTIVE' OR qs.EventCode = 'QUESTIONARE_EXPIRED')
									AND (scq.MDQuestionaireStatusID = (CASE WHEN @MDQuestionaireStatusID = 0 THEN scq.MDQuestionaireStatusID ELSE @MDQuestionaireStatusID END))
									ORDER BY qs.Code ASC, scq.CreatedDate DESC

									DROP TABLE #QuestionnareList2;
						END	
				
 END;
GO
