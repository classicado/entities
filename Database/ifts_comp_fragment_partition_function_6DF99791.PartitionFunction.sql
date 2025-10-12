USE [CentralSupplierMaster_Prod]
GO
/****** Object:  PartitionFunction [ifts_comp_fragment_partition_function_6DF99791]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE PARTITION FUNCTION [ifts_comp_fragment_partition_function_6DF99791](varbinary(128)) AS RANGE LEFT FOR VALUES (0x006B0061006D0069006E0069006E00670069006E006900730069, 0x006E0075)
GO
