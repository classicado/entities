USE [CentralSupplierMaster_Prod]
GO
/****** Object:  PartitionFunction [ifts_comp_fragment_partition_function_09A6A7DA]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE PARTITION FUNCTION [ifts_comp_fragment_partition_function_09A6A7DA](varbinary(128)) AS RANGE LEFT FOR VALUES (0x006B0068006100790061006B00680075006C0075, 0x0070007500730065006C0061)
GO
