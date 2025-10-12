USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersCommodityXMLrecord]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetMasterSuppliersCommodityXMLrecord] (  @SupplierNumber varchar(15)  )
AS
BEGIN

		SET NOCOUNT ON; -- Do not return rowcount
		SET transaction isolation level read uncommitted;


		--Rather get the ID than using the supplier number
		DECLARE @MasterSupplierIdentificationID INT;
		SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
		--	exec [dbo].[GetMasterSuppliersXMLrecordV2] '', 'FULL', '2021-05-24 03:58:57.540','1900-01-01', '1', '1',1,1, @MasterSupplierIdentificationID,@MasterSupplierIdentificationID,'No'

		DECLARE		   @InputSNumber varchar(15) = @SupplierNumber --= ''--Set supplier number, or if '' then return all suppliers, ir suppl nr incorrect format or not exist, return nothing
					  ,@InputType varchar(10) = 'FULL' --= 'Daily'--Type of return set - full, daily, monthly
					  ,@InputDailyDate as date = '1900-01-01' --= null --Day of a date of which previous day suppl is returned
					  ,@InputMonthlyDate as date = '1900-01-01' --= null--Month of a date of which previous month suppl is returned
					  ,@InputReturnContacts varchar(1) = '1'  --= '1' --Set if contact should be returned
					  ,@InputReturnAddresses varchar(1)  = '1'  --= '1'--Set if address should be returned
					  ,@InputReturnBankAccounts varchar(1)  = '1'  --= '1'--Set if bank account should be returned
					  ,@InputReturnCommodities varchar(1)  = '1'  --= '1' --Set if commodities should be returned
					  --,@InputNumberOfSupplier int --Set nr of suppliers to be returned
					  ,@Cola INT = @MasterSupplierIdentificationID
					  ,@Colb INT = @MasterSupplierIdentificationID
					  ,@InputEnvironmentUAT varchar(10) = 'No'
 
		---------------------------------------------------------------------- DECLARE INTERAL VARS
		-- Declare and initialise variables of which subsets to return
		DECLARE @SNumber varchar(15) = '' -- Supplier number if specific supplier info to be returned
					  ,@ReturnContacts varchar(1) = '' --Set if contact should be returned
					  ,@ReturnAddresses varchar(1) = ''--Set if address should be returned
					  ,@ReturnBankAccounts varchar(1) = ''--Set if bank account should be returned
					  ,@ReturnCommodities varchar(1) = ''--Set if commodities should be returned
					  ,@ReturnDailyDate date = null--Variable of suppliers last edited on specific day (Date)
					  ,@ReturnMonthlyDate date = null--Variable of suppliers last edited on specific month (Date)
					  --,@NumberOfSuppliers int
					  ,@ErrorMessage NVARCHAR(4000) = 'No error.'
					  ,@ErrorNumber INT = 51000
					  ,@ErrorState INT = 1

		----------------------------------------------------------------- CHECK INPUT VARS

		--Check filetype, if wrong then throw error and return
		if upper(@InputType) <> 'SINGLE' and upper(@InputType) <> 'FULL' and upper(@InputType) <> 'MONTHLY' and upper(@InputType) <> 'DAILY'
		begin
			   SET @ErrorMessage = 'File type input must be either ''Single'' or ''Full'' or ''Monthly'' or ''Daily''.';
			THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
			   RETURN;
		end

		--PRINT @InputType

		--If it's single type, then set supplier number, else it remains ''
		if upper(@InputType) = 'SINGLE'
		begin
			   if @InputSNumber = '' or @InputSNumber is null
			   begin
					  SET @ErrorMessage = 'Supplier number cannot be empty if Type=Single.';
					  THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
					  RETURN;
			   end
			   else
			   begin
					  set @SNumber = @InputSNumber
			   end
		end

		--PRINT @InputSNumber

		--Check MONTHLY, then set monthly date
		if upper(@InputType) = 'MONTHLY'
		begin
			   if @InputMonthlyDate = '' or @InputMonthlyDate is null or @InputMonthlyDate <= '1900-01-01'
			   begin
					  Set @InputMonthlyDate = getdate()
					  SET @ReturnMonthlyDate = dateadd(Month,-1,@InputMonthlyDate);
			   end
			   else
			   begin
					  --Sets the date to the previous month
					  Set @ReturnMonthlyDate = dateadd(Month,-1,@InputMonthlyDate);
			   end
		end

		--PRINT @InputMonthlyDate

		--Check DAILY, then set daily date
		if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'true')
		begin
				if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01') 
			   begin
					  Set @InputDailyDate = getdate(); ----for  UAT
					  SET @ReturnDailyDate = @InputDailyDate;
			   end
				else
			   begin
					  --Sets the date to the previous day
					  SET @ReturnDailyDate = @InputDailyDate;
			   end

		END 
		if (upper(@InputType) = 'DAILY' and @InputEnvironmentUAT = 'false')
		BEGIN 
			   if (@InputDailyDate = '' or @InputDailyDate is null or @InputDailyDate <= '1900-01-01')
			   begin
					  Set @InputDailyDate = getdate();
					  SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
			   end
				 else
			   begin
					  --Sets the date to the previous day
					  SET @ReturnDailyDate = dateadd(DAY,-1,@InputDailyDate);
			   end
		end


		--PRINT @InputMonthlyDate
		--Check contacts bool
		if @InputReturnContacts = '' or @InputReturnContacts = '1' set @ReturnContacts = @InputReturnContacts
		else
		begin
			   SET @ErrorMessage = 'Contacts parameter in unexpected format.';
			THROW @ErrorNumber, @ErrorMessage, @ErrorState; -- Seems that throw is the new way or raising errors back up the stack instead of RAISERROR
			   RETURN;
		end

		--Check address bool
		if @InputReturnAddresses = '' or @InputReturnAddresses = '1' set @ReturnAddresses = @InputReturnAddresses
		else
		begin
			   SET @ErrorMessage = 'Address parameter in unexpected format.';
			THROW @ErrorNumber, @ErrorMessage, @ErrorState;
			   RETURN;
		end

		--Check bank accounts bool
		if @InputReturnBankAccounts = '' or @InputReturnBankAccounts = '1' set @ReturnBankAccounts = @InputReturnBankAccounts
		else
		begin
			   SET @ErrorMessage = 'Bank account parameter in unexpected format.';
			THROW @ErrorNumber, @ErrorMessage, @ErrorState;
			   RETURN;
		end

		--Check commodity bool
		if @InputReturnCommodities = '' or @InputReturnCommodities = '1' set @ReturnCommodities = @InputReturnCommodities
		else
		begin
			   SET @ErrorMessage = 'Commodity parameter in unexpected format.';
			THROW @ErrorNumber, @ErrorMessage, @ErrorState;
			   RETURN;
		end
		
		
		
SELECT
	(
	SELECT
	         msix.SupplierNumber
			,msix.MasterSupplierIdentificationID
			,(
				SELECT 
						  SupplierCommodity.MasterCommodityID  as [CommodityGroupID]
						 ,(
									SELECT
										DISTINCT MDC.Code [CommodityCode] 
									FROM
											dbo.[MasterCommodity] A WITH (NOLOCK)
									INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
													INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
									INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
									INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
									INNER JOIN MDCommodity MDC ON MDC.CommodityID= D.CommodityID
									WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
									FOR XML PATH('CommodityCode'), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE 
						   ) CommodityItem,
						   (
											CASE WHEN (
													(  
														SELECT
																COUNT(*) 
															FROM
															dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
															INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
															INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
															INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
															INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID) > 0
													)
											
												THEN
													(
														SELECT
																DISTINCT WD.WardCode [WardCode] 
															FROM
															dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
															INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
															INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
															INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
															INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
														FOR XML PATH('WardCode'), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE 
													) 
										ELSE 
													(SELECT  NULL as [WardCode] FOR XML PATH('CommodityLocations'), TYPE, ELEMENTS XSINIL)
										END
							 ) CommodityLoc,
							 (
										CASE WHEN (
													(  
														SELECT
															COUNT (*)
													    FROM
														dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
														INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
														INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
														INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
														INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID) > 0
													)
											
											 THEN
													(SELECT
														DISTINCT MP.Code [ProvinceCode] -- v2 2023-03-23
													FROM
													dbo.[MasterCommodity] A WITH (NOLOCK)
														INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
													INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
													INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
													INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
													INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
													WHERE ms.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
													FOR XML PATH('ProvinceCode'), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE) 
										ELSE 
													(SELECT  NULL as [ProvinceCode] FOR XML PATH('CommodityProvinces'), TYPE, ELEMENTS XSINIL)
										END
						   ) Province						
						  
						 FROM dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
						 INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
						 INNER JOIN dbo.[MasterSupplierIdentification] msi WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
						 AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
						 WHERE msi.MasterSupplierIdentificationID = msix.MasterSupplierIdentificationID
						 FOR XML PATH('CommodityGroup'),   ELEMENTS XSINIL, TYPE
						 )
						 FROM MasterSupplierIdentification msix 
						 WHERE msix.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
						 FOR XML PATH('Supplier'),   ELEMENTS XSINIL, TYPE
) AS   COL_XML

END
GO
