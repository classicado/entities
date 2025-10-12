USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[ChangeDateFormatFromUK]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION  [dbo].[ChangeDateFormatFromUK]
( 
   @DateColumn varchar(10)
)

RETURNS VARCHAR(10)
AS 
 BEGIN
    DECLARE @Year varchar(4), @Month varchar(2), @Day varchar(2), @Result varchar(10)
    SET @Year = (SELECT substring(@DateColumn,7,10) WHERE LEN(@DateColumn) = 10)
    SET @Month = (SELECT substring(@DateColumn,4,5)WHERE LEN(@DateColumn) = 10) 
    SET @Day = (SELECT substring(@DateColumn,1,2)WHERE LEN(@DateColumn) = 10)
   SET @Result  = @Year  + '-'+ @Month + '-' +  @Day

 RETURN @Result
END
GO
