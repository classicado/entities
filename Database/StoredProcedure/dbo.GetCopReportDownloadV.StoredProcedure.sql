USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCopReportDownloadV]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

---[dbo].[GetCopReportDownloadV] 'C23269CB-BB5D-4FA5-8A1E-9DF095D05FD9'
CREATE PROCEDURE [dbo].[GetCopReportDownloadV] 
 @CopFileID  UniqueIdentifier

AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	CREATE TABLE #Datad (
    ID INT,
    SupplierNumberx VARCHAR(50));


	INSERT INTO #Datad(ID, SupplierNumberx)
	VALUES 
(1	,	 'MAAA0000540'),
(2	,	 'MAAA0008860'),
(3	,	 'MAAA0535009'),
(4	,	 'MAAA1155326'),
(5	,	 'MAAA1108642'),
(6	,	 'MAAA0003026'),
(7	,	 'MAAA0172352'),
(8	,	 'MAAA0010254'),
(9	,	 'MAAA0341028'),
(10	,	'MAAA0103175'),
(11	,	'MAAA0025979'),
(12	,	'MAAA0281447'),
(13	,	'MAAA0006110'),
(14	,	'MAAA1154891'),
(15	,	'MAAA0812365'),
(16	,	'MAAA1123574'),
(17	,	'MAAA0168104'),
(18	,	'MAAA0309875'),
(19	,	'MAAA0506984'),
(20	,	'MAAA0625042'),
(21	,	'MAAA0086235'),
(22	,	'MAAA0019922'),
(23	,	'MAAA0013500'),
(24	,	'MAAA0369760'),
(25	,	'MAAA0054093'),
(26	,	'MAAA0830324'),
(27	,	'MAAA0004578'),
(28	,	'MAAA0001476'),
(29	,	'MAAA0096620'),
(30	,	'MAAA0550495'),
(31	,	'MAAA1349286'),
(32	,	'MAAA0392274'),
(33	,	'MAAA0002912'),
(34	,	'MAAA0001460'),
(35	,	'MAAA0025528'),
(36	,	'MAAA0392274'),
(37	,	'MAAA0092448'),
(38	,	'MAAA0103472'),
(39	,	'MAAA0146218'),
(40	,	'MAAA0156619'),
(41	,	'MAAA0004591'),
(42	,	'MAAA0001744'),
(43	,	'MAAA0444170'),
(44	,	'MAAA0006965'),
(45	,	'MAAA1350638'),
(46	,	'MAAA0146218'),
(47	,	'MAAA0421856'),
(48	,	'MAAA0016750'),
(49	,	'MAAA0625042'),
(50	,	'MAAA0038240'),
(51	,	'MAAA0345517'),
(52	,	'MAAA0001510'),
(53	,	'MAAA0001476'),
(54	,	'MAAA0004578'),
(55	,	'MAAA0004578'),
(56	,	'MAAA0004578'),
(57	,	'MAAA1012131'),
(58	,	'MAAA1420939'),
(59	,	'MAAA0043888'),
(60	,	'MAAA0642605'),
(61	,	'MAAA0642605'),
(62	,	'MAAA0390061'),
(63	,	'MAAA0552438'),
(64	,	'MAAA0004591'),
(65	,	'MAAA0139299'),
(66	,	'MAAA0053374'),
(67	,	'MAAA0039150'),
(68	,	'MAAA0061396'),
(69	,	'MAAA0500413'),
(70	,	'MAAA0162683'),
(71	,	'MAAA0111753'),
(72	,	'MAAA0111753'),
(73	,	'MAAA0111753'),
(74	,	'MAAA0004025'),
(75	,	'MAAA0105492'),
(76	,	'MAAA0657754'),
(77	,	'MAAA0001713'),
(78	,	'MAAA0002681'),
(79	,	'MAAA0776399'),
(80	,	'MAAA0351836'),
(81	,	'MAAA0398173'),
(82	,	'MAAA0318139'),
(83	,	'MAAA0108935'),
(84	,	'MAAA0163671'),
(85	,	'MAAA0345281'),
(86	,	'MAAA0163671'),
(87	,	'MAAA0328489'),
(88	,	'MAAA0336241'),
(89	,	'MAAA1098582'),
(90	,	'MAAA0006768'),
(91	,	'MAAA0175012'),
(92	,	'MAAA0296867'),
(93	,	'MAAA0112687'),
(94	,	'MAAA0101680'),
(95	,	'MAAA0640962'),
(96	,	'MAAA0459473'),
(97	,	'MAAA0361453'),
(98	,	'MAAA0141981'),
(99	,	'MAAA0027380'),
(100,	'MAAA0240179'),
(101,	'MAAA0185326'),
(102,	'MAAA0365947'),
(103,	'MAAA0108733'),
(104,	'MAAA0307979'),
(105,	'MAAA0020382'),
(106,	'MAAA0002958'),
(107,	'MAAA0328361'),
(108,	'MAAA0116323'),
(109,	'MAAA0113280'),
(110,	'MAAA0755947'),
(111,	'MAAA0070944'),
(112,	'MAAA0856580'),
(113,	'MAAA0459473'),
(114,	'MAAA0345281'),
(115,	'MAAA0468196'),
(116,	'MAAA0640962'),
(117,	'MAAA0642605'),
(118,	'MAAA0607306'),
(119,	'MAAA1170308'),
(120,	'MAAA0002092'),
(121,	'MAAA0483258'),
(122,	'MAAA0005388'),
(123,	'MAAA0810160'),
(124,	'MAAA1120435'),
(125,	'MAAA0010817'),
(126,	'MAAA0010817'),
(127,	'MAAA1242311'),
(128,	'MAAA0001214'),
(129,	'MAAA0010817'),
(130,	'MAAA0024357'),
(131,	'MAAA0010817'),
(132,	'MAAA0000594'),
(133,	'MAAA0024357'),
(134,	'MAAA0204801'),
(135,	'MAAA0550507'),
(136,	'MAAA0024357'),
(137,	'MAAA0477576'),
(138,	'MAAA0010832'),
(139,	'MAAA0010817'),
(140,	'MAAA0154508'),
(141,	'MAAA0010817'),
(142,	'MAAA0154508'),
(143,	'MAAA0865974'),
(144,	'MAAA0024357'),
(145,	'MAAA0010817'),
(146,	'MAAA0010817'),
(147,	'MAAA0001214'),
(148,	'MAAA0010817'),
(149,	'MAAA0508983'),
(150,	'MAAA0477576'),
(151,	'MAAA0001214'),
(152,	'MAAA0010817'),
(153,	'MAAA0685988'),
(154,	'MAAA1128322'),
(155,	'MAAA0010817'),
(156,	'MAAA0010817'),
(157,	'MAAA0010832'),
(158,	'MAAA0075510'),
(159,	'MAAA0010817'),
(160,	'MAAA0000594'),
(161,	'MAAA0000594'),
(162,	'MAAA0024357'),
(163,	'MAAA0039163'),
(164,	'MAAA0024357'),
(165,	'MAAA0372770'),
(166,	'MAAA0004591'),
(167,	'MAAA0004591'),
(168,	'MAAA0058768'),
(169,	'MAAA0020620'),
(170,	'MAAA0144505'),
(171,	'MAAA0144505'),
(172,	'MAAA0169002'),
(173,	'MAAA0000540'),
(174,	'MAAA0008860'),
(175,	'MAAA0535009'),
(176,	'MAAA1155326'),
(177,	'MAAA1108642'),
(178,	'MAAA0003026'),
(179,	'MAAA0172352'),
(180,	'MAAA0010254'),
(181,	'MAAA0341028'),
(182,	'MAAA0103175'),
(183,	'MAAA0281447'),
(184,	'MAAA0309875'),
(185,	'MAAA0506984'),
(186,	'MAAA1110727'),
(187,	'MAAA0410539'),
(188,	'MAAA0625042'),
(189,	'MAAA1110329'),
(190,	'MAAA0722501'),
(191,	'MAAA0169002'),
(192,	'MAAA1431789'),
(193,	'MAAA0395529'),
(194,	'MAAA0297893'),
(195,	'MAAA0162289'),
(196,	'MAAA0831885'),
(197,	'MAAA0989791'),
(198,	'MAAA0891107'),
(199,	'MAAA0014771'),
(200,	'MAAA0164587'),
(201,	'MAAA0032615'),
(202,	'MAAA0603167'),
(203,	'MAAA0238860'),
(204,	'MAAA0007692'),
(205,	'MAAA1081515'),
(206,	'MAAA0392274'),
(207,	'MAAA0737940'),
(208,	'MAAA0002111'),
(209,	'MAAA0005757'),
(210,	'MAAA0006110'),
(211,	'MAAA0392274'),
(212,	'MAAA1015238'),
(213,	'MAAA0004578'),
(214,	'MAAA1015238'),
(215,	'MAAA0080038'),
(216,	'MAAA0080038'),
(217,	'MAAA0025528'),
(218,	'MAAA0550495'),
(219,	'MAAA0550495'),
(220,	'MAAA0092448'),
(221,	'MAAA0320828'),
(222,	'MAAA0709058'),
(223,	'MAAA0146218'),
(224,	'MAAA0001460'),
(225,	'MAAA0000584'),
(226,	'MAAA0038240'),
(227,	'MAAA0096620'),
(228,	'MAAA0007731'),
(229,	'MAAA0092448'),
(230,	'MAAA0552291'),
(231,	'MAAA0866289'),
(232,	'MAAA1062716'),
(233,	'MAAA0535163'),
(234,	'MAAA0004578'),
(235,	'MAAA0154508'),
(236,	'MAAA0022318'),
(237,	'MAAA1015238'),
(238,	'MAAA0004591'),
(239,	'MAAA0004591'),
(240,	'MAAA0004591'),
(241,	'MAAA1015238'),
(242,	'MAAA1015238'),
(243,	'MAAA0144505'),
(244,	'MAAA0016750'),
(245,	'MAAA0625042'),
(246,	'MAAA0019891'),
(247,	'MAAA0390061'),
(248,	'MAAA0002565'),
(249,	'MAAA0002565'),
(250,	'MAAA0421856'),
(251,	'MAAA0001476'),
(252,	'MAAA0002565'),
(253,	'MAAA0002565'),
(254,	'MAAA0138687'),
(255,	'MAAA1185450'),
(256,	'MAAA0142993'),
(257,	'MAAA0000540'),
(258,	'MAAA0348449'),
(259,	'MAAA0348449'),
(260,	'MAAA0972523'),
(261,	'MAAA0150382'),
(262,	'MAAA0481065'),
(263,	'MAAA1051511'),
(264,	'MAAA0019955'),
(265,	'MAAA0031468'),
(266,	'MAAA0139299'),
(267,	'MAAA0053374'),
(268,	'MAAA0039150'),
(269,	'MAAA0139299'),
(270,	'MAAA0053374'),
(271,	'MAAA0039150'),
(272,	'MAAA0307979'),
(273,	'MAAA0500413'),
(274,	'MAAA0039292'),
(275,	'MAAA0361453'),
(276,	'MAAA0002669'),
(277,	'MAAA0162683'),
(278,	'MAAA0721680'),
(279,	'MAAA0064672'),
(280,	'MAAA0116323'),
(281,	'MAAA0064672'),
(282,	'MAAA0105492'),
(283,	'MAAA0008773'),
(284,	'MAAA0139299'),
(285,	'MAAA0180232'),
(286,	'MAAA0007819'),
(287,	'MAAA0252992'),
(288,	'MAAA0351836'),
(289,	'MAAA0398173'),
(290,	'MAAA0061396'),
(291,	'MAAA0026749'),
(292,	'MAAA0039292'),
(293,	'MAAA0328489'),
(294,	'MAAA0336241'),
(295,	'MAAA0395494'),
(296,	'MAAA0384040'),
(297,	'MAAA0328361'),
(298,	'MAAA0006768'),
(299,	'MAAA0175012'),
(300,	'MAAA0002516'),
(301,	'MAAA0162683'),
(302,	'MAAA0330574'),
(303,	'MAAA0112687'),
(304,	'MAAA0026767'),
(305,	'MAAA0101680'),
(306,	'MAAA0038881'),
(307,	'MAAA0085816'),
(308,	'MAAA0459473'),
(309,	'MAAA0141981'),
(310,	'MAAA0027380'),
(311,	'MAAA0240179'),
(312,	'MAAA0296867'),
(313,	'MAAA0273444'),
(314,	'MAAA0185326'),
(315,	'MAAA0138523'),
(316,	'MAAA0365947'),
(317,	'MAAA0241615'),
(318,	'MAAA0025557'),
(319,	'MAAA0473551'),
(320,	'MAAA0180232'),
(321,	'MAAA0006474'),
(322,	'MAAA0035627'),
(323,	'MAAA0322066'),
(324,	'MAAA0352957'),
(325,	'MAAA0139299'),
(326,	'MAAA0038424'),
(327,	'MAAA0265923'),
(328,	'MAAA0351836'),
(329,	'MAAA0359916'),
(330,	'MAAA0060546'),
(331,	'MAAA0317750'),
(332,	'MAAA7690790'),
(333,	'MAAA0005243'),
(334,	'MAAA0328361'),
(335,	'MAAA0459473'),
(336,	'MAAA0328361'),
(337,	'MAAA0232862'),
(338,	'MAAA0137951'),
(339,	'MAAA0001971'),
(340,	'MAAA0024357'),
(341,	'MAAA0922574'),
(342,	'MAAA0100317'),
(343,	'MAAA0375513'),
(344,	'MAAA0097453'),
(345,	'MAAA0004591'),
(346,	'MAAA0024357'),
(347,	'MAAA1320583'),
(348,	'MAAA0100671'),
(349,	'MAAA0865974'),
(350,	'MAAA0001214'),
(351,	'MAAA0865974'),
(352,	'MAAA0024357'),
(353,	'MAAA0010817'),
(354,	'MAAA0001214'),
(355,	'MAAA0865974'),
(356,	'MAAA0001214'),
(357,	'MAAA0001214'),
(358,	'MAAA0010817'),
(359,	'MAAA0154508'),
(360,	'MAAA0792256'),
(361,	'MAAA0001214'),
(362,	'MAAA0010817'),
(363,	'MAAA0010817'),
(364,	'MAAA0505584'),
(365,	'MAAA0010817'),
(366,	'MAAA0024357'),
(367,	'MAAA0010817'),
(368,	'MAAA0124408'),
(369,	'MAAA0001214'),
(370,	'MAAA0010832'),
(371,	'MAAA0010817'),
(372,	'MAAA0865974'),
(373,	'MAAA0010832'),
(374,	'MAAA0008700'),
(375,	'MAAA0233163'),
(376,	'MAAA0015907'),
(377,	'MAAA0004798'),
(378,	'MAAA1431789'),
(379,	'MAAA0193397'),
(380,	'MAAA0392274'),
(381,	'MAAA0127014'),
(382,	'MAAA0020556'),
(383,	'MAAA0049965'),
(384,	'MAAA0006110'),
(385,	'MAAA0019922'),
(386,	'MAAA0023793'),
(387,	'MAAA0675729'),
(388,	'MAAA0003026'),
(389,	'MAAA1103481'),
(390,	'MAAA0341028'),
(391,	'MAAA0008860'),
(392,	'MAAA0010817'),
(393,	'MAAA0010254'),
(394,	'MAAA0535009'),
(395,	'MAAA0164587'),
(396,	'MAAA0755308'),
(397,	'MAAA0021652'),
(398,	'MAAA0025979'),
(399,	'MAAA0172352'),
(400,	'MAAA0145835'),
(401,	'MAAA0103175'),
(402,	'MAAA0050546'),
(403,	'MAAA0002803'),
(404,	'MAAA0032615'),
(405,	'MAAA0000540'),
(406,	'MAAA0024357'),
(407,	'MAAA0932052'),
(408,	'MAAA0969553'),
(409,	'MAAA1108642'),
(410,	'MAAA0007751'),
(411,	'MAAA0069388'),
(412,	'MAAA1110727'),
(413,	'MAAA0309875'),
(414,	'MAAA0506984'),
(415,	'MAAA0086036'),
(416,	'MAAA0891107'),
(417,	'MAAA0290265'),
(418,	'MAAA0625042'),
(419,	'MAAA0086235'),
(420,	'MAAA0607148'),
(421,	'MAAA0831885'),
(422,	'MAAA0297893'),
(423,	'MAAA0054093'),
(424,	'MAAA0039163'),
(425,	'MAAA0002565'),
(426,	'MAAA0002565'),
(427,	'MAAA1144385'),
(428,	'MAAA0010817'),
(429,	'MAAA0004591'),
(430,	'MAAA1015238'),
(431,	'MAAA1291377'),
(432,	'MAAA0697053'),
(433,	'MAAA0007731'),
(434,	'MAAA0025528'),
(435,	'MAAA0092448'),
(436,	'MAAA0024691'),
(437,	'MAAA0146218'),
(438,	'MAAA0146218'),
(439,	'MAAA1144385'),
(440,	'MAAA0001049'),
(441,	'MAAA0550495'),
(442,	'MAAA0550495'),
(443,	'MAAA1349286'),
(444,	'MAAA1349286'),
(445,	'MAAA1349286'),
(446,	'MAAA0052479'),
(447,	'MAAA0052479'),
(448,	'MAAA0392274'),
(449,	'MAAA0001460'),
(450,	'MAAA0096620'),
(451,	'MAAA0011925'),
(452,	'MAAA0022318'),
(453,	'MAAA1420939'),
(454,	'MAAA0618960'),
(455,	'MAAA0169002'),
(456,	'MAAA0647460'),
(457,	'MAAA0647460'),
(458,	'MAAA0092448'),
(459,	'MAAA0070407'),
(460,	'MAAA0552291'),
(461,	'MAAA0016750'),
(462,	'MAAA0625042'),
(463,	'MAAA0010817'),
(464,	'MAAA0004591'),
(465,	'MAAA0139299'),
(466,	'MAAA0219820'),
(467,	'MAAA0721680'),
(468,	'MAAA0039150'),
(469,	'MAAA0252992'),
(470,	'MAAA0500413'),
(471,	'MAAA0239667'),
(472,	'MAAA0012334'),
(473,	'MAAA0025557'),
(474,	'MAAA0020650'),
(475,	'MAAA0361453'),
(476,	'MAAA0064672'),
(477,	'MAAA0101680'),
(478,	'MAAA0060546'),
(479,	'MAAA0130632'),
(480,	'MAAA0657754'),
(481,	'MAAA0001713'),
(482,	'MAAA0241615'),
(483,	'MAAA0149555'),
(484,	'MAAA0319971'),
(485,	'MAAA0318139'),
(486,	'MAAA0002333'),
(487,	'MAAA0328361'),
(488,	'MAAA0109899'),
(489,	'MAAA0252992'),
(490,	'MAAA0324451'),
(491,	'MAAA0328489'),
(492,	'MAAA0026749'),
(493,	'MAAA1098582'),
(494,	'MAAA0384040'),
(495,	'MAAA0079359'),
(496,	'MAAA0006768'),
(497,	'MAAA0330574'),
(498,	'MAAA0180232'),
(499,	'MAAA0025360'),
(500,	'MAAA0038424'),
(501,	'MAAA0002516'),
(502,	'MAAA0162683'),
(503,	'MAAA0101680'),
(504,	'MAAA0019708'),
(505,	'MAAA0169717'),
(506,	'MAAA0096585'),
(507,	'MAAA0070944'),
(508,	'MAAA0009226'),
(509,	'MAAA0085816'),
(510,	'MAAA0538249'),
(511,	'MAAA0002010'),
(512,	'MAAA0361453'),
(513,	'MAAA0141981'),
(514,	'MAAA0459473'),
(515,	'MAAA0141981'),
(516,	'MAAA0240179'),
(517,	'MAAA0328361'),
(518,	'MAAA0128398'),
(519,	'MAAA0014140'),
(520,	'MAAA0139299'),
(521,	'MAAA0361453'),
(522,	'MAAA0050606'),
(523,	'MAAA0011761'),
(524,	'MAAA0020382'),
(525,	'MAAA0870629'),
(526,	'MAAA0013836'),
(527,	'MAAA0113280'),
(528,	'MAAA0139299'),
(529,	'MAAA0038424'),
(530,	'MAAA0090714'),
(531,	'MAAA0317750'),
(532,	'MAAA0038424'),
(533,	'MAAA0352957'),
(534,	'MAAA0020382'),
(535,	'MAAA0362644'),
(536,	'MAAA0345281'),
(537,	'MAAA0384040'),
(538,	'MAAA0013836'),
(539,	'MAAA0137951'),
(540,	'MAAA0139299'),
(541,	'MAAA0149555'),
(542,	'MAAA0232862'),
(543,	'MAAA0137951'),
(544,	'MAAA0029609'),
(545,	'MAAA0328361'),
(546,	'MAAA0097799'),
(547,	'MAAA0539667'),
(548,	'MAAA0004430'),
(549,	'MAAA0019891'),
(550,	'MAAA0345855'),
(551,	'MAAA0201150'),
(552,	'MAAA1187359'),
(553,	'MAAA0539667'),
(554,	'MAAA0093656'),
(555,	'MAAA0023731'),
(556,	'MAAA0002600'),
(557,	'MAAA0465740'),
(558,	'MAAA1453465'),
(559,	'MAAA0035414'),
(560,	'MAAA0035414'),
(561,	'MAAA0530845'),
(562,	'MAAA0006299'),
(563,	'MAAA0022366'),
(564,	'MAAA0093720'),
(565,	'MAAA0169404'),
(566,	'MAAA0598268'),
(567,	'MAAA0598268'),
(568,	'MAAA0023483'),
(569,	'MAAA0075855'),
(570,	'MAAA0105448'),
(571,	'MAAA0905589'),
(572,	'MAAA0905589'),
(573,	'MAAA1162126'),
(574,	'MAAA0707299'),
(575,	'MAAA0088114'),
(576,	'MAAA1451422'),
(577,	'MAAA0000540'),
(578,	'MAAA0004430'),
(579,	'MAAA0132008'),
(580,	'MAAA1037646'),
(581,	'MAAA1068125'),
(582,	'MAAA0409206'),
(583,	'MAAA0001896'),
(584,	'MAAA0004591'),
(585,	'MAAA1049087'),
(586,	'MAAA0666013'),
(587,	'MAAA1274273'),
(588,	'MAAA0094411'),
(589,	'MAAA0794819'),
(590,	'MAAA0505584'),
(591,	'MAAA0794819'),
(592,	'MAAA1381998'),
(593,	'MAAA0400553'),
(594,	'MAAA0001214'),
(595,	'MAAA0092448'),
(596,	'MAAA0010817'),
(597,	'MAAA0010817'),
(598,	'MAAA0400553'),
(599,	'MAAA0001214'),
(600,	'MAAA1381998'),
(601,	'MAAA0010817'),
(602,	'MAAA0482950'),
(603,	'MAAA0024357'),
(604,	'MAAA0001214'),
(605,	'MAAA0116901'),
(606,	'MAAA1019211'),
(607,	'MAAA0550507'),
(608,	'MAAA0064755');


    -- Declare the results table variable
    DECLARE @Results TABLE (
        SupplierNumber VARCHAR(20),
        ProvinceName NVARCHAR(255),
        DistrictName NVARCHAR(255),
        MunicipalityName NVARCHAR(255),
        CityName NVARCHAR(255),
        SuburbName NVARCHAR(255),
        AnnualTurnover NVARCHAR(255),
        COPBasedOnBBBEE NVARCHAR(255),
		BBBEE_Status INT,
        BBBEE_BlackOwnership DECIMAL(18,2),
        BBBEE_BlackWomanOwnership DECIMAL(18,2),
        BBBEE_BlackYouth DECIMAL(18,2),
        BBBEE_BlackUnemployed DECIMAL(18,2),
        BBBEE_BlackDisabled DECIMAL(18,2),
        BBBEE_BlackMilitaryVeterans DECIMAL(18,2),
        BBBEE_BlackRuralOrTownship DECIMAL(18,2),
        BlackOwnership DECIMAL(18,2),
        BlackWomenOwnership DECIMAL(18,2),
        BlackYouthOwnership DECIMAL(18,2),
        BlackDisabledOwnership DECIMAL(18,2),
        BlackMilitaryVeteransOwnership DECIMAL(18,2),
        BlackRuralOrTownshipOwnership DECIMAL(18,2),
        OwnedByPeople DECIMAL(18,2),
        OwnedByWomen DECIMAL(18,2),
        OwnedByYouth DECIMAL(18,2),
        OwnedByDisabled DECIMAL(18,2),
        OwnedByMilitaryVeterans DECIMAL(18,2),
        OwnedByRuralTownship DECIMAL(18,2),
        OwnedByForeign DECIMAL(18,2)
    );

    -- CTE to gather all necessary data for each SupplierNumber
     WITH SupplierData AS (
      
        SELECT 
            MSI.SupplierNumber,
			ISNULL(MASTERADDRESSSUB.ProvinceName, 'Not provided') AS ProvinceName,
			ISNULL(MASTERADDRESSSUB.DistrictName, 'Not provided') AS DistrictName,
			ISNULL(MASTERADDRESSSUB.MunicipalityName, 'Not provided') AS MunicipalityName,
			ISNULL(MASTERADDRESSSUB.CityName, 'Not provided') AS CityName,
			ISNULL(MASTERADDRESSSUB.SuburbName, 'Not provided') AS SuburbName,
            MBET.[Name] AS AnnualTurnover,
            'B-BBEE and Ownership' AS COPBasedOnBBBEE,
			ISNULL(MBEE.BBBEEStatusLevelOfContributorID, 0) AS BBBEE_Status,
			ISNULL(SUM(MBEE.BlackOwnership), 0.00) AS BBBEE_BlackOwnership,
			ISNULL(SUM(MBEE.BlackWomanOwnership), 0.00) AS BBBEE_BlackWomanOwnership,
			ISNULL(SUM(MBEE.BlackYouth), 0.00) AS BBBEE_BlackYouth,
			ISNULL(SUM(MBEE.BlackUnemployed), 0.00) AS BBBEE_BlackUnemployed,
			ISNULL(SUM(MBEE.BlackDisabled), 0.00) AS BBBEE_BlackDisabled,
			ISNULL(SUM(MBEE.BlackMilitaryVeterans), 0.00) AS BBBEE_BlackMilitaryVeterans,
			ISNULL(SUM(MBEE.BlackLivingInRuralAreas + MBEE.BlackLivingInTownships), 0.00) AS BBBEE_BlackRuralOrTownship,

            (SELECT COALESCE(SUM(mo.OwnershipPercentage), 0.00)
             FROM MASterOwnership MO  WITH (NOLOCK)
             LEFT JOIN MDDirectorType  DT WITH (NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
             LEFT JOIN MDCountry MC WITH (NOLOCK) ON MC.CountryID = mo.CountryID
             LEFT JOIN MDIDType MDT WITH (NOLOCK) ON MDT.IDTypeID = MO.IDTypeID
             LEFT JOIN MDDirectorStatus MDS WITH (NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID
             LEFT JOIN LINkMASterSupplierOwnership LMO WITH (NOLOCK) ON MO.MASterOwnershipID = LMO.MASterOwnershipID 
             LEFT JOIN MDGender MDGEN WITH (NOLOCK) ON MDGEN.GenderID = MO.GenderID
             LEFT JOIN MDEthnicGroup MDETH WITH (NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID
             LEFT JOIN LINkRequestOwnershipDemographics LMS WITH (NOLOCK) ON LMS.RequestOwnershipID = MO.MASterOwnershipID
             WHERE LMO.MASterSupplierID = MSI.MASterSupplierIdentificationID
	
              AND MDETH.Code IN ('B','I','C')
              AND MO.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackOwnership,

            (SELECT COALESCE(SUM(mo.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo WITH (NOLOCK)
             LEFT JOIN MDDirectorType DT WITH (NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
             LEFT JOIN MDCountry MC WITH (NOLOCK) ON MC.CountryID = mo.CountryID
             LEFT JOIN MDIDType MDT WITH (NOLOCK) ON MDT.IDTypeID = mo.IDTypeID
             LEFT JOIN MDDirectorStatus MDS WITH (NOLOCK) ON MDS.DirectorStatusID = mo.DirectorStatusID
             LEFT JOIN LINkMASterSupplierOwnership LMO WITH (NOLOCK) ON mo.MASterOwnershipID = LMO.MASterOwnershipID 
             LEFT JOIN MDGender MDGEN WITH (NOLOCK) ON MDGEN.GenderID = mo.GenderID
             LEFT JOIN MDEthnicGroup MDETH WITH (NOLOCK) ON MDETH.EthnicGroupID = mo.EthnicGroupID
             LEFT JOIN LINkRequestOwnershipDemographics LMS WITH (NOLOCK) ON LMS.RequestOwnershipID = mo.MASterOwnershipID
             WHERE LMO.MASterSupplierID = MSI.MASterSupplierIdentificationID
          
              AND MDGEN.Code = 'F'
              AND MDETH.Code IN ('B','I','C')
              AND MO.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackWomenOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 

             AND mo1.IsOwner = 1
             AND MDD.EventCode IN ('DEM_YOUTH')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackYouthOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
        
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackDisabledOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1  WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
       
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackMilitaryVeteransOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             --LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
        
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID = 1
             AND (mds.Rural = 1 OR mds.Township = 1)
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackRuralOrTownshipOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
            -- LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
       
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByPeople,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK)  ON mde.EthnicGroupID = mo1.EthnicGroupID
            --- LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MASterOwnership MO WITH (NOLOCK) ON MO.MASterOwnershipID = lo1.MASterOwnershipID
             INNER JOIN MDGender MDG WITH (NOLOCK) ON  MDG.GenderID = MO.GenderID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
			
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDG.EventCode = 'GENDER_FEMALE'
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByWoman,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
			AND x.SupplierNumberx = msi.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_YOUTH')
            ) AS OwnedByYouth,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1
             INNER JOIN LINkMASterSupplierOwnership lo1 ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
       AND x.SupplierNumberx = msi.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByDisabled,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1
             INNER JOIN LINkMASterSupplierOwnership lo1 ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
            AND x.SupplierNumberx = msi.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByMilitaryVeterans,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             ---LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
			AND x.SupplierNumberx = msi.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID = 1
             AND (mds.Rural = 1 OR mds.Township = 1)
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS OwnedByRuralOrTownship,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             LEFT JOIN MDIDType MDI WITH (NOLOCK) ON MDI.IDTypeID = mo1.IDTypeID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
			AND  msi.SupplierNumber = x.SupplierNumberx
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS OwnedByForeign

       FROM #Datad x WITH (NOLOCK)
        Inner JOIN   MASterSupplierIdentification MSI WITH (NOLOCK)  ON x.SupplierNumberx = MSI.SupplierNumber
        INNER JOIN MASterSupplierDetail MSD WITH (NOLOCK) 
            ON MSD.MASterSupplierIdentificationID = MSI.MASterSupplierIdentificationID AND MSI.IsActive = 1
        INNER JOIN MDBBBEETotalAnnualTurnover MBET WITH (NOLOCK) 
            ON MSD.TotalAnnualTurnoverID = MBET.TotalAnnualTurnoverID
        LEFT OUTER JOIN LINkMasterSupplierBBBEEDetails LMSB WITH (NOLOCK) 
            ON MSI.MASterSupplierIdentificationID = LMSB.MasterSupplierIdentificationID 
        LEFT OUTER JOIN MasterBBBEEDetails MBEE WITH (NOLOCK) 
            ON LMSB.MasterBBBEEDetailsID = MBEE.MasterBBBEEDetailsID 
        OUTER APPLY (
            SELECT TOP 1
                P.Name AS ProvinceName,
                D.Name AS DistrictName,
                M.Name AS MunicipalityName,
                CI.Name AS CityName,
                S.Name AS SuburbName
            FROM LINkMASterSupplierAddress LA WITH (NOLOCK)
            INNER JOIN MASterAddress MA WITH (NOLOCK) ON MA.MASterAddressID = LA.MASterAddressID
            INNER JOIN MDProvince P WITH (NOLOCK) ON MA.ProvinceID = P.ProvinceID 
            INNER JOIN MDDistrict D WITH (NOLOCK) ON MA.DistrictID = D.DistrictID 
            INNER JOIN MDMunicipality M WITH (NOLOCK) ON MA.MunicipalityID = M.MunicipalityID
            INNER JOIN MDCity CI WITH (NOLOCK) ON MA.CityID = CI.CityID
            INNER JOIN MDSuburb S WITH (NOLOCK) ON MA.SuburbID = S.SuburbID 
            WHERE LA.MASterSupplierID = MSI.MASterSupplierIdentificationID 
			 AND x.SupplierNumberx = MSI.SupplierNumber
              AND MA.IsPreferred = 1 
              AND MA.IsActive = 1 
              AND MSI.IsActive = 1
            ORDER BY MA.AddressTypeID
        ) MASTERADDRESSSUB
        GROUP BY 
            MSI.SupplierNumber,
            MASTERADDRESSSUB.ProvinceName,
            MASTERADDRESSSUB.DistrictName,
            MASTERADDRESSSUB.MunicipalityName,
            MASTERADDRESSSUB.CityName,
            MASTERADDRESSSUB.SuburbName,
            MBET.[Name],
            MBEE.BBBEEStatusLevelOfContributorID,
            MSI.MASterSupplierIdentificationID,
            x.SupplierNumberx )
    

    -- Insert the results from the CTE into the results table variable
    INSERT INTO @Results
    SELECT * FROM SupplierData;

    -- Select results from the table variable
     SELECT * FROM @Results;

    -- Cleanup the temporary table
	DROP TABLE #Datad
END
GO
