USE [CentralSupplierMaster_Prod]
GO
/****** Object:  PartitionFunction [ifts_comp_fragment_partition_function_5522FCCF]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE PARTITION FUNCTION [ifts_comp_fragment_partition_function_5522FCCF](varbinary(128)) AS RANGE LEFT FOR VALUES (0x006D0061006E00640065006C0061)
GO
