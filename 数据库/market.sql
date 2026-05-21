/*
MySQL Data Transfer
Source Host: localhost
Source Database: market
Target Host: localhost
Target Database: market
Date: 2018/5/12/���� 22:32:55
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for m_area
-- ----------------------------
DROP TABLE IF EXISTS `m_area`;
CREATE TABLE `m_area` (
  `ID` varchar(50) NOT NULL,
  `AREA_NAME` varchar(10) NOT NULL,
  `AREA_DESC` varchar(100) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Index_2` (`AREA_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for m_class
-- ----------------------------
DROP TABLE IF EXISTS `m_class`;
CREATE TABLE `m_class` (
  `ID` varchar(50) NOT NULL,
  `DEP_ID` varchar(50) NOT NULL,
  `CLASS_NAME` varchar(10) NOT NULL,
  `CLASS_DESC` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Index_2` (`CLASS_NAME`),
  KEY `FK_M_CLASS_1` (`DEP_ID`),
  CONSTRAINT `FK_M_CLASS_1` FOREIGN KEY (`DEP_ID`) REFERENCES `m_dep` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for m_dep
-- ----------------------------
DROP TABLE IF EXISTS `m_dep`;
CREATE TABLE `m_dep` (
  `ID` varchar(50) NOT NULL,
  `DEP_NAME` varchar(10) NOT NULL,
  `DEP_DESC` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Index_2` (`DEP_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for m_student
-- ----------------------------
DROP TABLE IF EXISTS `m_student`;
CREATE TABLE `m_student` (
  `ID` varchar(12) NOT NULL DEFAULT '',
  `STU_NAME` varchar(10) NOT NULL,
  `CLASS_ID` varchar(50) NOT NULL,
  `sex` tinyint(3) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for m_type
-- ----------------------------
DROP TABLE IF EXISTS `m_type`;
CREATE TABLE `m_type` (
  `ID` varchar(50) NOT NULL,
  `TYPE_NAME` varchar(20) NOT NULL,
  `TYPE_DESC` varchar(100) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Index_2` (`TYPE_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for t_article
-- ----------------------------
DROP TABLE IF EXISTS `t_article`;
CREATE TABLE `t_article` (
  `ID` varchar(50) NOT NULL,
  `TITLE` varchar(50) NOT NULL,
  `CONTENT` varchar(8000) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Index_2` (`TITLE`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for t_comment
-- ----------------------------
DROP TABLE IF EXISTS `t_comment`;
CREATE TABLE `t_comment` (
  `ID` varchar(50) NOT NULL,
  `CONTENT` varchar(200) NOT NULL,
  `MESSAGE_ID` varchar(50) NOT NULL,
  `USER_ID` varchar(50) NOT NULL,
  `CREATE_TIME` datetime NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_T_COMMENT_1` (`MESSAGE_ID`),
  KEY `FK_T_COMMENT_2` (`USER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for t_message
-- ----------------------------
DROP TABLE IF EXISTS `t_message`;
CREATE TABLE `t_message` (
  `ID` varchar(50) NOT NULL,
  `MESSAGE_TITLE` varchar(50) NOT NULL,
  `TYPE_ID` varchar(50) NOT NULL,
  `AREA_ID` varchar(50) NOT NULL,
  `OLD_VALUE` smallint(5) unsigned NOT NULL,
  `PRICE` decimal(10,0) NOT NULL,
  `R_USER` varchar(10) NOT NULL,
  `R_EMAIL` varchar(50) DEFAULT NULL,
  `R_PHONE` varchar(50) NOT NULL,
  `MESSAGE_DESC` varchar(200) NOT NULL,
  `MESSAGE_PHOTO` varchar(50) DEFAULT NULL,
  `FLAG` tinyint(3) unsigned NOT NULL,
  `TOP_VALUE` int(10) unsigned DEFAULT '0',
  `CREATE_USER_ID` varchar(50) NOT NULL,
  `CREATE_TIME` datetime NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_T_MESSAGE_1` (`TYPE_ID`),
  KEY `FK_T_MESSAGE_2` (`AREA_ID`),
  KEY `FK_T_MESSAGE_3` (`CREATE_USER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `ID` varchar(50) NOT NULL,
  `USERNAME` varchar(10) NOT NULL,
  `PASSWORD` varchar(16) NOT NULL,
  `STU_ID` varchar(12) NOT NULL,
  `BIRTHDAY` datetime NOT NULL,
  `PHOTO` smallint(5) unsigned NOT NULL,
  `QUESTION` varchar(100) NOT NULL,
  `ANSWER` varchar(100) NOT NULL,
  `EMAIL` varchar(50) DEFAULT NULL,
  `QQ` varchar(20) DEFAULT NULL,
  `CREATE_TIME` datetime NOT NULL,
  `STATUS` tinyint(3) unsigned NOT NULL,
  `ROLE` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- ----------------------------
-- Records 
-- ----------------------------
INSERT INTO `m_area` VALUES ('1', 'yifulou', '逸夫楼');
INSERT INTO `m_area` VALUES ('2', 'tushuguan', '图书馆');
INSERT INTO `m_area` VALUES ('3', 'xiaomenkou', '校门口');
INSERT INTO `m_area` VALUES ('4', 'qinyuan', '沁园餐厅');
INSERT INTO `m_area` VALUES ('5', 'wenti', '文体馆');
INSERT INTO `m_area` VALUES ('6', 'ohter', '其它场所');
INSERT INTO `m_class` VALUES ('1', '1', '轻化051', '轻化051');
INSERT INTO `m_class` VALUES ('10', '2', '材物052', '材物052');
INSERT INTO `m_class` VALUES ('100', '9', '艺工051', '艺工051');
INSERT INTO `m_class` VALUES ('101', '9', '艺工052', '艺工052');
INSERT INTO `m_class` VALUES ('102', '9', '艺工053', '艺工053');
INSERT INTO `m_class` VALUES ('103', '9', '艺工054', '艺工054');
INSERT INTO `m_class` VALUES ('104', '9', '艺工055', '艺工055');
INSERT INTO `m_class` VALUES ('105', '9', '服设051', '服设051');
INSERT INTO `m_class` VALUES ('106', '9', '服设052', '服设052');
INSERT INTO `m_class` VALUES ('107', '9', '服设053', '服设053');
INSERT INTO `m_class` VALUES ('108', '9', '服设054', '服设054');
INSERT INTO `m_class` VALUES ('109', '9', '艺设051', '艺设051');
INSERT INTO `m_class` VALUES ('11', '2', '材化051', '材化051');
INSERT INTO `m_class` VALUES ('110', '9', '艺设052', '艺设052');
INSERT INTO `m_class` VALUES ('111', '9', '艺设053', '艺设053');
INSERT INTO `m_class` VALUES ('112', '9', '艺设054', '艺设054');
INSERT INTO `m_class` VALUES ('113', '9', '艺设055', '艺设055');
INSERT INTO `m_class` VALUES ('114', '9', '艺设056', '艺设056');
INSERT INTO `m_class` VALUES ('115', '9', '动画051', '动画051');
INSERT INTO `m_class` VALUES ('116', '9', '动画052', '动画052');
INSERT INTO `m_class` VALUES ('117', '9', '动画053', '动画053');
INSERT INTO `m_class` VALUES ('118', '9', '动画054', '动画054');
INSERT INTO `m_class` VALUES ('119', '10', '英语051', '英语051');
INSERT INTO `m_class` VALUES ('12', '2', '材化052', '材化052');
INSERT INTO `m_class` VALUES ('120', '10', '英语052', '英语052');
INSERT INTO `m_class` VALUES ('121', '10', '播音051', '播音051');
INSERT INTO `m_class` VALUES ('122', '10', '播音052', '播音052');
INSERT INTO `m_class` VALUES ('123', '11', '信息051', '信息051');
INSERT INTO `m_class` VALUES ('124', '11', '信息052', '信息052');
INSERT INTO `m_class` VALUES ('125', '11', '数学051(软件)', '数学051(软件)');
INSERT INTO `m_class` VALUES ('126', '11', '数学052(金融)', '数学052(金融)');
INSERT INTO `m_class` VALUES ('13', '2', '材料051', '材料051');
INSERT INTO `m_class` VALUES ('14', '2', '材料052', '材料052');
INSERT INTO `m_class` VALUES ('15', '2', '材料053', '材料053');
INSERT INTO `m_class` VALUES ('16', '2', '材料054', '材料054');
INSERT INTO `m_class` VALUES ('17', '2', '材料055', '材料055');
INSERT INTO `m_class` VALUES ('18', '2', '材料056', '材料056');
INSERT INTO `m_class` VALUES ('19', '3', '轻化055', '轻化055');
INSERT INTO `m_class` VALUES ('2', '1', '轻化052', '轻化052');
INSERT INTO `m_class` VALUES ('20', '3', '轻化056', '轻化056');
INSERT INTO `m_class` VALUES ('21', '3', '轻化057', '轻化057');
INSERT INTO `m_class` VALUES ('22', '3', '染整051', '染整051');
INSERT INTO `m_class` VALUES ('23', '3', '服装051', '服装051');
INSERT INTO `m_class` VALUES ('24', '3', '服装052', '服装052');
INSERT INTO `m_class` VALUES ('25', '3', '环境051', '环境051');
INSERT INTO `m_class` VALUES ('26', '3', '环境052', '环境052');
INSERT INTO `m_class` VALUES ('27', '4', '食品051', '食品051');
INSERT INTO `m_class` VALUES ('28', '4', '食品052', '食品052');
INSERT INTO `m_class` VALUES ('29', '4', '生工051', '生工051');
INSERT INTO `m_class` VALUES ('3', '1', '轻化053', '轻化053');
INSERT INTO `m_class` VALUES ('30', '4', '生工052', '生工052');
INSERT INTO `m_class` VALUES ('31', '4', '制剂051', '制剂051');
INSERT INTO `m_class` VALUES ('32', '4', '制剂052', '制剂052');
INSERT INTO `m_class` VALUES ('33', '4', '制药051', '制药051');
INSERT INTO `m_class` VALUES ('34', '4', '制药052', '制药052');
INSERT INTO `m_class` VALUES ('35', '5', '机械051', '机械051');
INSERT INTO `m_class` VALUES ('36', '5', '机械052', '机械052');
INSERT INTO `m_class` VALUES ('37', '5', '机械053', '机械053');
INSERT INTO `m_class` VALUES ('38', '5', '机械054', '机械054');
INSERT INTO `m_class` VALUES ('39', '5', '机械055', '机械055');
INSERT INTO `m_class` VALUES ('4', '1', '轻化054', '轻化054');
INSERT INTO `m_class` VALUES ('40', '5', '机械056', '机械056');
INSERT INTO `m_class` VALUES ('41', '5', '工业051', '工业051');
INSERT INTO `m_class` VALUES ('42', '5', '工业052', '工业052');
INSERT INTO `m_class` VALUES ('43', '5', '工业053', '工业053');
INSERT INTO `m_class` VALUES ('44', '5', '成型051', '成型051');
INSERT INTO `m_class` VALUES ('45', '5', '成型052', '成型052');
INSERT INTO `m_class` VALUES ('46', '5', '成型053', '成型053');
INSERT INTO `m_class` VALUES ('47', '5', '成型054', '成型054');
INSERT INTO `m_class` VALUES ('48', '5', '物流051', '物流051');
INSERT INTO `m_class` VALUES ('49', '5', '物流052', '物流052');
INSERT INTO `m_class` VALUES ('5', '1', '装备051', '装备051');
INSERT INTO `m_class` VALUES ('50', '5', '过控051', '过控051');
INSERT INTO `m_class` VALUES ('51', '5', '过控052', '过控052');
INSERT INTO `m_class` VALUES ('52', '5', '过控053', '过控053');
INSERT INTO `m_class` VALUES ('53', '5', '过控054', '过控054');
INSERT INTO `m_class` VALUES ('54', '6', '电气051', '电气051');
INSERT INTO `m_class` VALUES ('55', '6', '电气052', '电气052');
INSERT INTO `m_class` VALUES ('56', '6', '电气053', '电气053');
INSERT INTO `m_class` VALUES ('57', '6', '电信051', '电信051');
INSERT INTO `m_class` VALUES ('58', '6', '电信052', '电信052');
INSERT INTO `m_class` VALUES ('59', '6', '电信053', '电信053');
INSERT INTO `m_class` VALUES ('6', '1', '装备052', '装备052');
INSERT INTO `m_class` VALUES ('60', '6', '信工051', '信工051');
INSERT INTO `m_class` VALUES ('61', '6', '信工052', '信工052');
INSERT INTO `m_class` VALUES ('62', '6', '测控051', '测控051');
INSERT INTO `m_class` VALUES ('63', '6', '测控052', '测控052');
INSERT INTO `m_class` VALUES ('64', '6', '电子051', '电子051');
INSERT INTO `m_class` VALUES ('65', '6', '电子052', '电子052');
INSERT INTO `m_class` VALUES ('66', '6', '电子053', '电子053');
INSERT INTO `m_class` VALUES ('67', '6', '电子054', '电子054');
INSERT INTO `m_class` VALUES ('68', '6', '光信051', '光信051');
INSERT INTO `m_class` VALUES ('69', '6', '光信052', '光信052');
INSERT INTO `m_class` VALUES ('7', '1', '印刷051', '印刷051');
INSERT INTO `m_class` VALUES ('70', '6', '计本051', '计本051');
INSERT INTO `m_class` VALUES ('71', '6', '计本052', '计本052');
INSERT INTO `m_class` VALUES ('72', '6', '网络051', '网络051');
INSERT INTO `m_class` VALUES ('73', '6', '网络052', '网络052');
INSERT INTO `m_class` VALUES ('74', '7', '工管051', '工管051');
INSERT INTO `m_class` VALUES ('75', '7', '工管052', '工管052');
INSERT INTO `m_class` VALUES ('76', '7', '会计051', '会计051');
INSERT INTO `m_class` VALUES ('77', '7', '会计052', '会计052');
INSERT INTO `m_class` VALUES ('78', '7', '营销051', '营销051');
INSERT INTO `m_class` VALUES ('79', '7', '营销052', '营销052');
INSERT INTO `m_class` VALUES ('8', '1', '印刷052', '印刷052');
INSERT INTO `m_class` VALUES ('80', '7', '人力051', '人力051');
INSERT INTO `m_class` VALUES ('81', '7', '人力052', '人力052');
INSERT INTO `m_class` VALUES ('82', '7', '行政051', '行政051');
INSERT INTO `m_class` VALUES ('83', '7', '行政052', '行政052');
INSERT INTO `m_class` VALUES ('84', '7', '法学051', '法学051');
INSERT INTO `m_class` VALUES ('85', '7', '法学052', '法学052');
INSERT INTO `m_class` VALUES ('86', '7', '国贸051', '国贸051');
INSERT INTO `m_class` VALUES ('87', '7', '国贸052', '国贸052');
INSERT INTO `m_class` VALUES ('88', '8', '化工051', '化工051');
INSERT INTO `m_class` VALUES ('89', '8', '化工052', '化工052');
INSERT INTO `m_class` VALUES ('9', '2', '材物051', '材物051');
INSERT INTO `m_class` VALUES ('90', '8', '化工053', '化工053');
INSERT INTO `m_class` VALUES ('91', '8', '化工054', '化工054');
INSERT INTO `m_class` VALUES ('92', '8', '应化051', '应化051');
INSERT INTO `m_class` VALUES ('93', '8', '应化052', '应化052');
INSERT INTO `m_class` VALUES ('94', '8', '高材051', '高材051');
INSERT INTO `m_class` VALUES ('95', '8', '高材052', '高材052');
INSERT INTO `m_class` VALUES ('96', '9', '工设051', '工设051');
INSERT INTO `m_class` VALUES ('97', '9', '工设052', '工设052');
INSERT INTO `m_class` VALUES ('98', '9', '包装051', '包装051');
INSERT INTO `m_class` VALUES ('99', '9', '包装052', '包装052');
INSERT INTO `m_dep` VALUES ('1', 'zhaozhi', '造纸');
INSERT INTO `m_dep` VALUES ('10', 'waiyu', '外语');
INSERT INTO `m_dep` VALUES ('11', 'li', '理学院');
INSERT INTO `m_dep` VALUES ('2', 'cailiao', '材料');
INSERT INTO `m_dep` VALUES ('3', 'zihuan', '资环');
INSERT INTO `m_dep` VALUES ('4', 'shengming', '生工');
INSERT INTO `m_dep` VALUES ('5', 'huagong', '化工');
INSERT INTO `m_dep` VALUES ('6', 'jidian', '机电');
INSERT INTO `m_dep` VALUES ('7', 'dianxin', '电信');
INSERT INTO `m_dep` VALUES ('8', 'guangli', '管理');
INSERT INTO `m_dep` VALUES ('9', 'sheji', '设计');
INSERT INTO `m_student` VALUES ('200510020101', '1', '123', '0');
INSERT INTO `m_student` VALUES ('200510020102', '2', '123', '0');
INSERT INTO `m_student` VALUES ('200510020103', '3', '123', '0');
INSERT INTO `m_student` VALUES ('200510020104', '4', '123', '0');
INSERT INTO `m_student` VALUES ('200510020105', '5', '123', '0');
INSERT INTO `m_student` VALUES ('200510020106', '11', '123', '0');
INSERT INTO `m_student` VALUES ('200510020108', '6', '123', '0');
INSERT INTO `m_student` VALUES ('200510020109', '7', '123', '1');
INSERT INTO `m_student` VALUES ('200510020110', '8', '123', '1');
INSERT INTO `m_student` VALUES ('200510020111', '9', '123', '1');
INSERT INTO `m_student` VALUES ('200510020112', '10凯', '123', '1');
INSERT INTO `m_student` VALUES ('200510020113', '槐仁刚', '123', '1');
INSERT INTO `m_student` VALUES ('200510020114', '12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020115', '13', '123', '1');
INSERT INTO `m_student` VALUES ('200510020116', '14', '123', '1');
INSERT INTO `m_student` VALUES ('200510020117', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020118', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020119', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020120', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020121', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020123', 'test12', '123', '1');
INSERT INTO `m_student` VALUES ('200510020124', '栋王', '123', '1');
INSERT INTO `m_student` VALUES ('200510020125', '跃达', '123', '1');
INSERT INTO `m_student` VALUES ('200510020126', '吴强', '123', '1');
INSERT INTO `m_student` VALUES ('200510020127', '飞', '123', '1');
INSERT INTO `m_student` VALUES ('200510020128', '辛辉', '123', '1');
INSERT INTO `m_student` VALUES ('200510020129', '帆', '123', '1');
INSERT INTO `m_student` VALUES ('200510020130', '文', '123', '1');
INSERT INTO `m_student` VALUES ('200510020131', '张功', '123', '1');
INSERT INTO `m_student` VALUES ('200510020132', '岩', '123', '1');
INSERT INTO `m_student` VALUES ('200510020201', '媛', '124', '0');
INSERT INTO `m_student` VALUES ('200510020202', '漫', '124', '0');
INSERT INTO `m_student` VALUES ('200510020203', '宁', '124', '0');
INSERT INTO `m_student` VALUES ('200510020204', '李霞', '124', '0');
INSERT INTO `m_student` VALUES ('200510020205', '阳', '124', '0');
INSERT INTO `m_student` VALUES ('200510020206', '侠', '124', '0');
INSERT INTO `m_student` VALUES ('200510020207', '红', '124', '0');
INSERT INTO `m_student` VALUES ('200510020208', '军', '124', '1');
INSERT INTO `m_student` VALUES ('200510020209', '崔', '124', '1');
INSERT INTO `m_student` VALUES ('200510020210', '董', '124', '1');
INSERT INTO `m_student` VALUES ('200510020211', '付', '124', '1');
INSERT INTO `m_student` VALUES ('200510020212', '侯', '124', '1');
INSERT INTO `m_student` VALUES ('200510020213', '贾', '124', '1');
INSERT INTO `m_student` VALUES ('200510020214', '黎', '124', '1');
INSERT INTO `m_student` VALUES ('200510020215', '李', '124', '1');
INSERT INTO `m_student` VALUES ('200510020216', '李', '124', '1');
INSERT INTO `m_student` VALUES ('200510020217', '刘', '124', '1');
INSERT INTO `m_student` VALUES ('200510020218', '孟', '124', '1');
INSERT INTO `m_student` VALUES ('200510020219', '平', '124', '1');
INSERT INTO `m_student` VALUES ('200510020220', '乔', '124', '1');
INSERT INTO `m_student` VALUES ('200510020221', '沈', '124', '1');
INSERT INTO `m_student` VALUES ('200510020222', '孙', '124', '1');
INSERT INTO `m_student` VALUES ('200510020223', '王', '124', '1');
INSERT INTO `m_student` VALUES ('200510020224', '王', '124', '1');
INSERT INTO `m_student` VALUES ('200510020225', '王', '124', '1');
INSERT INTO `m_student` VALUES ('200510020226', '吴', '124', '1');
INSERT INTO `m_student` VALUES ('200510020227', '肖兵', '124', '1');
INSERT INTO `m_student` VALUES ('200510020229', '袁', '124', '1');
INSERT INTO `m_student` VALUES ('200510020230', '张', '124', '1');
INSERT INTO `m_student` VALUES ('200510020231', '张', '124', '1');
INSERT INTO `m_type` VALUES ('1', 'computer', '电脑及配件');
INSERT INTO `m_type` VALUES ('2', 'communication', '通讯器材');
INSERT INTO `m_type` VALUES ('3', 'media', '视听设备');
INSERT INTO `m_type` VALUES ('4', 'books', '书籍报刊');
INSERT INTO `m_type` VALUES ('5', 'service', '生活服务');
INSERT INTO `m_type` VALUES ('6', 'houses', '房屋信息');
INSERT INTO `m_type` VALUES ('7', 'traffic', '交通工具');
INSERT INTO `m_type` VALUES ('8', 'others', '其它物品');
INSERT INTO `t_article` VALUES ('1', '\"二手货\"的全面购选之道', '<P align=left><SPAN \r\n                  id=ContentLabel>大凡追流行者，必是有钱人。像我等实用主义者，绝不会跟风，\"二手货\"永远是我们升级的“天堂”。作为一个玩电脑已有7年之久的发烧友，我常替一些亲朋好友购电脑及升级，很多时候都是去买二手货。经过多次的与二手货打交道，我积累了一些选购经验，写出来供对二手货有兴趣的工薪层玩电脑朋友借鉴。 \r\n\r\n                  <P><STRONG>一、选购\"二手货\"的理由</STRONG></P>\r\n                  <P>　　所谓\"二手货\"，其实是相对的。电脑这玩艺，升级换代的速度相当快，一款配置万余元的电脑，等半年或一年的时间，也许只要五六千元，甚至更少。我记得我的一个好友去年4月份买了一台奔腾3的全新电脑，花了八千多元钱，而12月份的时候按相同配件给另一个朋友配的二手电脑，只花了不到五千元的钱，而性能丝毫不差，好友大叹吃了不小的亏。对一般玩电脑的朋友来讲，只要不是有特殊要求的，必需在这个时候去买新配件的，大可不必这么急，耐心的等一等，然后到二手市场去寻觅，花不多的钱就能买回前几个月自己想买的。</P>\r\n                  <P>　　有时候从网上或报刊上可看到，有的老板或有钱人，因搬家、出国出省做生意，而处理才买不久的电脑，这个时候去接下来会省不少钱。本单位的小王就占了一个大便宜，从本县的党报上看到一个商人因搬家处理电脑的消息，去面谈的时候，老板很干脆的把才买4个月的奔腾3电脑以3500元的价格卖给了他，还把电脑桌及一些光盘送给他。买二手货的市场大多在电脑城，其实还有一个渠道，那就是拍卖市场，留意本地报纸的拍卖信息，其价格一般都是很诱人的。买二手货还有一大好处，在升级的时候，就是舍弃原来旧的配件，这损失很小。所以说选购二手货，真是好处多多。<BR><BR><STRONG>二、\"二手货\"JS（奸商）的种种陷阱</STRONG></P>\r\n                  <P>　　一般买\"二手货\"都是到电脑城的二手市场买。这里二手商家很多，配件很多，信息很广，想怎么配就怎么配。但众多的商家，往往是鱼龙混杂，有些JS，打着“二手”的招牌，大肆兜售假、次、劣的配件，发了不少横财。<BR><BR>　　<FONT \r\n                  color=#0000ff>1、改头换面</FONT></P>\r\n                  <P>　　这是最常用的一招，往往把那些杂牌主板、显卡、光驱原来的名称换掉，然后标成名牌卖。虽然新的标记有些模糊和不显眼，他们往往以这是二手货，是正常磨损为由搪塞。至于CPU，打磨现象更是严重，特别是赛扬，一般都是打磨过的，在他们这里配整机，主板的跳线是重新设置了的，开机所显示的和打磨后的一样。</P>\r\n                  <P>　　<FONT color=#0000ff>2、新旧结合</FONT></P>\r\n                  <P>　　对有些他们收购回来的电脑配件，如果日期不久，外观没多少变化，他们就重新清洁一下，掉了漆的地方补上，然后迷惑购买者这是新货，在装机的时候就当成新货卖，价钱最多比正规新品少一点。</P>\r\n                  <P>　　<FONT color=#0000ff>3、卖维修货</FONT></P>\r\n                  <P>　　这是最缺德的，特别是在他们这里配整机时，往往把坏了又重新修好可勉强用的配件换上去，然后机箱一盖就想蒙混过关，那些马大哈和新手极易吃这种亏。当你发现主板焊接点有点多，甚至有搭线现象，十之八九就是他们修过的，切切不可买，否则自己到时候又得掏钱去修。我帮一个朋友配机时就吃过这种亏，CPU是被揭过盖的，但当时没注意，买回来只用了两个月就坏了，后来不得已只得重新去买了块。</P>\r\n                  <P>　　<FONT color=#0000ff>4、赚外设钱</FONT></P>\r\n                  <P>　　新手去配二手货整机时，往往是配全套。什么声卡、音箱、网卡、猫之类的，一样都不少。其实这是很愚蠢的，特别是那音箱的音质，听起来相当拙劣，可老板在一旁还说好听好听，电脑发音就只这个水平。我听一个卖二手电脑的说，这些外设加起来其收购本钱不会超过一百元，可卖出去要卖好几百元，真是良心大大的坏。二手外设一般来说，质量低劣，大可不必买。比如想听音乐，去买新的好的声卡和音箱，否则买回来如同鸡肋，很不划算。</P>\r\n                  <P>　　<FONT color=#0000ff>5、包换期短</FONT></P>\r\n                  <P>　　这是那些JS们赚昧心钱的堂皇借口。他们说，二手货是从别人手里收来的，又不是从厂家进的货，他们不可能退货，所以不存在什么售后服务。一般来说，其包换期只有一个月，至多三个月，因为他们知道所出售的Y货经不起时间的检验。而买二手货的新手们，大多关心机器的性能，对售后的问题关注不够，故常中其圈套。</P>\r\n                  <P><STRONG>三、选购的基本原则</STRONG></P>\r\n                  <P>　　要提高自己手中钞票的“购买力”，就必须在选购上下大工夫。特别是对于菜鸟们来说，最好是找一个“懂行”的师兄，免得吃亏。如果自己单枪匹马去买，一定要多看多听多挑选，不要轻易出手，要反复比较，直到搞清楚了才付款取货走人。</P>\r\n                  <P>　　<FONT color=#0000ff>1、感官性状</FONT></P>\r\n                  <P>　　就像饭馆一样，如果乱七八糟，地板很脏，厨师的白围腰花样百出，我们是不会去吃的。同样，如果二手货配件表面看起来就是杂线横飞斑点百出，给人一种很不舒服的感觉，那么我就劝你别看了，凭这一点就可否定。特别是显示器，如果屏幕很脏，外壳很黑很黄，肯定是一台“老”显示器，寿命不长，辐射很重。</P>\r\n                  <P>　　<FONT color=#0000ff>2、配件质量</FONT></P>\r\n                  <P>　　首先要搞清楚配件的名称，不能买自己不熟悉的配件，更不可听任老板的“热心”推荐。当然啦，最好买名牌\"二手货\"，这种产品寿命长、性能稳定，可以说当新的用。一般来说，名牌产品不易磨损，不易老化，标识清楚，外观整洁大方。最好先去正规商家看一看相同的新产品的外观及结构，或者在前几个月都要去了解自己想以后买的\"二手货\"的新产品，做到心中有数。对标识模糊，字迹不清，有缺损、有焊接点的配件，虽老板说是名牌，也不能买。</P>\r\n                  <P>　　<FONT color=#0000ff>3、带好武器</FONT></P>\r\n                  <P>　　好多次，当我带着光盘前去帮朋友买二手配件，那些JS就面露不快，乖乖的拿出正宗货来。这一点非常重要，无论是打磨了的CPU，还是主板、硬盘、显卡、内存、声卡、光驱之类的东东，把专有的识别程序装如电脑，其资料就很详细的显示出来（甚至出厂的具体时间）。可以说是孙猴子的火眼真睛，假货、Y货无藏身之所。关于这些识别程序有很多，在网上可下载，最好用这写些配件制造商提供的识别程序。</P>\r\n                  <P><BR>　　<FONT color=#0000ff>4、善于讲价</FONT></P>\r\n                  <P>　　广告单上的报价，还有很大的利润空间，虽然\"二手货\"的价格相对稳定，但我们还是要不厌其烦的讲价，特别是配整机，价讲得好，可以省掉不少的钱。在去买之前，要了解配件行情，要多看本地的电脑报刊，上网了解网上直销公司的二手货报单，然后在这基础上按少于20%的价钱还价，让老板知道你是内行，自然会给你一个满意的价位。当然，如果时间够多，把你知道的二手商家跑完，就能以最少的钱买到最合适的配件。</P>\r\n                  <P>　　<FONT color=#0000ff>5、售后服务</FONT></P>\r\n                  <P>　　如果是JS，他们对自己的货没有信心，最多给你三个月的包换期，凭这一点就不在他那里配。一般守信的二手商家，包换期一般都是半年左右，甚至一年，我就常常在这样的二手商家替朋友配电脑。在付款前，一定要老板填一个详细的单子，比如每个配件的名称、型号、特殊标识等，并盖上店名的公章及老板的私章，如果回去发现老板有诈，扯起皮来就有了铁证，不容老板抵赖。聪明的选购者，往往还可以耍个心眼，比如在配整机时，选好配件及谈好价钱后，还附带个条件，让老板送个鼠标及内存条之类的东东。我就占了不少便宜，我的键盘、鼠标、声卡、内存条、音箱全是帮朋友配电脑时附带要求老板送的。当然，要在付款前，以及要求老板写入配件报单内，否则付了钱后他不认帐。</P>\r\n                  <P><STRONG>四、配机方案选择</STRONG></P>\r\n                  <P>　　配机的时候，要做到兼容、配置的最优化、利于升级。关于配机方案，实在是太多了，与电脑沾边的报刊都在登，都说是黄金组合。在这里就不再赘述了，只告诉大家一个诀窍，就是根据自己的需要，把前半年乃至一年的电脑报刊找来，将那些电脑配置方案抄下来，然后决定取舍。三年前开始，我每个月都从《电脑报》、《电脑时空》、《电脑爱好者》、《电脑商情报》上抄几款配置，并注明其优缺点，所以为朋友配起二手电脑来很是得心应手。在近段时间，我强烈推荐二手的毒龙850CPU，其功能强大，价格低廉，折旧期短，划算极了。</P></SPAN>');
INSERT INTO `t_comment` VALUES ('ff80808121de0dfa0121de316cd90001', 'qepwqy@yahoo.com ', '40', '200510020215', '2009-06-14 17:55:29');
INSERT INTO `t_message` VALUES ('10', '小猪电脑维修', '1', '2', '6', '66', '方剑', 'test@hotmali.com', '15896358748', '小猪电脑维修', null, '0', '4', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('100', '[求租]校本部求租一室一厅  ', '1', '6', '5', '10', '王栋', 'test@hotmali.com', '15896358748', '[求租]校本部求租一室一厅  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('101', '中南大学主校区与南校区之间的园..  ', '6', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '中南大学主校区与南校区之间的园..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('102', '求租 ', '6', '2', '5', '43', '吴立强', 'test@hotmali.com', '15896358748', '求租 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('103', '求租房屋  ', '6', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '求租房屋  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('104', '中南大学主校区单间出租 ', '6', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '中南大学主校区单间出租 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('105', '套间内单间出租 ', '6', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '套间内单间出租 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('106', '求租校内住房 ', '6', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '求租校内住房 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('107', '求租本部女生床位 ', '6', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '求租本部女生床位 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('108', '诚租本部校内住房 ', '6', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '诚租本部校内住房 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('109', '求租铁道校区的房屋 ', '6', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '求租铁道校区的房屋 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('11', '三轮车送货', '1', '3', '6', '52', '韩江凯', 'test@hotmali.com', '15896358748', '三轮车送货', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('111', '求租校园内或附近房屋  ', '6', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '求租校园内或附近房屋  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('112', '本部一男生床位出租 ', '6', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '本部一男生床位出租 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('113', '求租主校区女生宿舍床位一个', '6', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '求租主校区女生宿舍床位一个', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('114', '求租——本部 ', '6', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '求租——本部 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('116', '求租一校内床位 ', '6', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', '求租一校内床位 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('117', '找一名考研女生合租 ', '6', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '找一名考研女生合租 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('118', '求租带厨卫一室一厅  ', '6', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', '求租带厨卫一室一厅  ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('12', '转让2.1电脑音箱', '1', '4', '6', '78', '槐仁刚', 'test@hotmali.com', '15896358748', '转让2.1电脑音箱', null, '0', '3', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('120', '低价出售全新折叠式单车 ', '7', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '低价出售全新折叠式单车 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('121', '求购婴儿车 ', '7', '2', '5', '43', '吴立强', '吴立强', '15896358748', '求购婴儿车 ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('122', '轻便自行车  ', '7', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '轻便自行车  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('123', '转让单车一辆  ', '7', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '转让单车一辆  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('124', '二手自行车  ', '7', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '二手自行车  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('125', '全新单车低价转让', '7', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '全新单车低价转让', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('126', '求购单车一部  ', '7', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '求购单车一部  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('127', '★低价的轿车，摩托车 ', '7', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '★低价的轿车，摩托车 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('128', '转让二手自行车', '7', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '转让二手自行车', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('129', '求购电动车一辆，看车满意马上就', '7', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '求购电动车一辆，看车满意马上就', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('130', '全新抗震折叠自行车 ', '7', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '全新抗震折叠自行车 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('131', '自行车 ', '7', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '自行车 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('132', '毕业物品转让 ', '7', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '毕业物品转让 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('133', '折叠自行车 ', '7', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '折叠自行车 ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('134', '求购二手电动车一台', '7', '5', '5', '98', '徐红', 'test@hotmali.com', '15896358748', '求购二手电动车一台', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('135', '求购二手单车', '7', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', '求购二手单车', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('136', '女生自行车2辆 ', '7', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '女生自行车2辆 ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('137', '笔记本保险柜一个  ', '8', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', '笔记本保险柜一个  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('139', '寻求家教  ', '8', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '寻求家教  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('14', '转让三星显示器（纯平），质量不..', '1', '6', '6', '66', '李斐', 'test@hotmali.com', '15896358748', '转让三星显示器（纯平），质量不..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('141', '收购已经用过的火车票  ', '8', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '收购已经用过的火车票  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('142', '16号去西安阜阳12号北京  ', '8', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '16号去西安阜阳12号北京  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('143', '求购长沙到泰安（或济南）卧铺票  ', '8', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '求购长沙到泰安（或济南）卧铺票  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('144', '求购车票  ', '8', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '求购车票  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('146', '转让：长沙—南昌', '8', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '转让：长沙—南昌', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('147', '转让T180卧铺一张11.30 ', '8', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '转让T180卧铺一张11.30 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('148', '名牌手表  主校区  ', '8', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '名牌手表  主校区  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('149', '转让东塘附近家教一份  ', '8', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '转让东塘附近家教一份  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('15', '台式机显示器', '1', '1', '6', '67', '李俊', 'test@hotmali.com', '15896358748', '台式机显示器', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('150', '找长沙家教 ', '8', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '找长沙家教 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('151', '买东西啦 ', '8', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '买东西啦 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('152', '有偿数据统计分析！ ', '8', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '有偿数据统计分析！ ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('153', '求购羽毛球拍一对 ', '8', '5', '5', '98', '徐红', 'test@hotmali.com', '15896358748', '求购羽毛球拍一对 ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('154', '化妆用品、招聘 ', '8', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', '化妆用品、招聘 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('155', '[推荐] 原单正品 ', '8', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '[推荐] 原单正品 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('16', 'MP4 1G,15寸夜晶显示器..', '1', '2', '6', '98', '刘海军', 'test@hotmali.com', '15896358748', 'MP4 1G,15寸夜晶显示器..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('17', '出售19寸液晶显示器', '1', '1', '6', '249', '刘业辉', 'test@hotmali.com', '15896358748', '出售19寸液晶显示器', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('18', '电脑问题不求人只需20元', '1', '2', '6', '257', '彭振伟', 'test@hotmali.com', '15896358748', '电脑问题不求人只需20元', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('19', '出售电脑配件', '1', '3', '6', '407', '齐志伟', 'test@hotmali.com', '15896358748', '出售电脑配件', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('2', '收二手液晶显示器一台 加急！', '1', '2', '8', '41', '符荣', 'test@hotmali.com', '15896358748', '收二手液晶显示器一台 加急！', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('20', '★特价直销笔记本电脑,手机', '1', '4', '6', '407', '陕奋勇', 'test@hotmali.com', '15896358748', '★特价直销笔记本电脑,手机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('21', '低价出售全新原装诺基亚N95', '2', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', '低价出售全新原装诺基亚N95', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('22', '低价出售全新 LG 手机', '2', '6', '5', '10', '王栋', 'test@hotmali.com', '15896358748', '低价出售全新 LG 手机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('23', '出售全新手表手机CCK EG1..', '2', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '出售全新手表手机CCK EG1..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('24', '★特价直销笔记本电脑,手机,手..', '2', '2', '5', '43', '吴立强', 'test@hotmali.com', '15896358748', '★特价直销笔记本电脑,手机,手..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('25', '求购夏新E70原装电池一块', '2', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '求购夏新E70原装电池一块', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('26', '转让诺基亚手机', '2', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '转让诺基亚手机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('27', '出一台女朋友用的“万利达音乐手..', '2', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '出一台女朋友用的“万利达音乐手..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('28', '卖诺基亚7610手机', '2', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '卖诺基亚7610手机', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('29', '联想手机低价出售', '2', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '联想手机低价出售', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('3', '电风扇、壶、音箱毕业优价转让', '1', '3', '6', '43', '孔媛', 'test@hotmali.com', '15896358748', '电风扇、壶、音箱毕业优价转让', null, '0', '3', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('30', '转让女朋友闲置索尼爱立信手机一..', '2', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '转让女朋友闲置索尼爱立信手机一..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('31', '转让个人闲置手机西门子6688..', '2', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '转让个人闲置手机西门子6688..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('32', '求购二手手机', '2', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '求购二手手机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('33', '校园卡靓号低价转让', '2', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '校园卡靓号低价转让', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('34', '求购校园移动卡', '2', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '求购校园移动卡', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('35', '迎奥运批发手机充值卡.各款游戏..', '2', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '迎奥运批发手机充值卡.各款游戏..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('37', '求购移动校园卡', '2', '5', '5', '98', '徐红', 'test@hotmali.com', '15896358748', '求购移动校园卡', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('38', '★批发价手机，笔记本电脑，手机..', '2', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', '★批发价手机，笔记本电脑，手机..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('39', '求购诺基亚3100', '2', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '求购诺基亚3100', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('4', '全新10100M自适应以太网..', '1', '4', '6', '73', '李瑞', 'test@hotmali.com', '15896358748', '全新10100M自适应以太网..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('40', '毕业甩卖----毕业在即', '2', '2', '5', '407', '董强', 'test@hotmali.com', '15896358748', '毕业甩卖----毕业在即', null, '0', '5', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('41', 'Java编程思想第四版 全新正..  ', '4', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', 'Java编程思想第四版 全新正..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('42', '《控制系统MATLAB计算及仿..  ', '4', '6', '5', '10', '王栋', 'test@hotmali.com', '15896358748', '《控制系统MATLAB计算及仿..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('43', '最全最好的VC书籍  主校区  ', '4', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '最全最好的VC书籍  主校区  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('44', '转让中南大学同济大学浙江大学历..  ', '4', '2', '5', '43', '吴立强', 'test@hotmali.com', '15896358748', '转让中南大学同济大学浙江大学历..  ', null, '0', '5', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('45', '转让《全国大学生英语竞赛全真试..  ', '4', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '转让《全国大学生英语竞赛全真试..  ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('46', '低价转让托福IBT资料  其它地区  ', '4', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '低价转让托福IBT资料  其它地区  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('47', '低价转让公共英语五级资料和注册..  ', '4', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '低价转让公共英语五级资料和注册..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('48', '出多本---经典C++教材  主校区  ', '4', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '出多本---经典C++教材  主校区  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('49', '出精典《VB2005技术内幕》  ', '4', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '出精典《VB2005技术内幕》  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('5', '女生电脑转让', '1', '5', '6', '81', '马玉蓉', 'test@hotmali.com', '15896358748', '女生电脑转让', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('50', '转让2009年公务员教材  ', '4', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '转让2009年公务员教材  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('51', '出售水壶书籍  主校区 ', '4', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '出售水壶书籍  主校区 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('52', '转让研究生教材 数值分析 应用..  ', '4', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '转让研究生教材 数值分析 应用..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('53', '研究生公共教材  主校区  ', '4', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '研究生公共教材  主校区  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('54', '[求购]  求购计算机等级考试-四级软件测..  ', '4', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '[求购]  求购计算机等级考试-四级软件测..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('55', '转让Java编程思想第三版中文..  ', '4', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '转让Java编程思想第三版中文..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('56', '考研数学必备教材——同济五版高..  ', '4', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '考研数学必备教材——同济五版高..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('57', '[求购]  优价购书“石油化工，排水，制冷.. ', '4', '5', '5', '98', '徐红', 'test@hotmali.com', '15896358748', '[求购]  优价购书“石油化工，排水，制冷.. ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('58', 'visual C++.net ..  ', '4', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', 'visual C++.net ..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('59', '数值最优化 ', '4', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '数值最优化 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('6', '转让显示器', '1', '6', '6', '37', '庞静超', 'test@hotmali.com', '15896358748', '转让显示器', null, '0', '3', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('60', '数值分析  ', '4', '2', '5', '407', '董强', 'test@hotmali.com', '15896358748', '数值分析  ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('61', 'cort x-6 电吉他&&r..', '3', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', 'cort x-6 电吉他&&r..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('62', '出售3个月富士数码相机一台', '3', '6', '5', '10', '王栋', 'test@hotmali.com', '15896358748', '出售3个月富士数码相机一台', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('63', '四折起批发出售全新数码摄像机', '3', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '四折起批发出售全新数码摄像机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('64', '求低音炮', '3', '2', '5', '43', '吴立强', 'test@hotmali.com', '15896358748', '求低音炮', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('65', '便宜出售“松下CD”一部', '3', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '便宜出售“松下CD”一部', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('66', '出售自用数码相机柯达c653（..', '3', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '出售自用数码相机柯达c653（..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('67', '佳的美PF760数码相框7寸电..', '3', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '佳的美PF760数码相框7寸电..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('68', '步步高4988', '3', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '步步高4988', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('69', '诺亚舟E200', '3', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '诺亚舟E200', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('7', '便宜出售学生电脑', '1', '1', '6', '78', '曾雪玲', 'test@hotmali.com', '15896358748', '便宜出售学生电脑', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('70', '隐形耳机', '3', '6', '5', '65', '赵岩', 'test@hotmali.com', '15896358748', '隐形耳机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('71', '出售英语考试专用收音机', '3', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '出售英语考试专用收音机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('72', '毕业在即，出售你可能需要的物品', '3', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '毕业在即，出售你可能需要的物品', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('73', '求购电子词典！', '3', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '求购电子词典！', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('74', '时尚数码相机厂家特价促销', '3', '2', '5', '52', '李永霞', 'test@hotmali.com', '15896358748', '时尚数码相机厂家特价促销', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('75', '19寸电视机', '3', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '19寸电视机', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('76', '实惠:全新低价供应数码相机及数..', '3', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '实惠:全新低价供应数码相机及数..', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('77', '教工四舍一室一厅出租', '3', '5', '5', '98', '徐红', 'test@hotmali.com', '15896358748', '教工四舍一室一厅出租', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('78', '求购二手MP3', '3', '6', '5', '249', '程祖军', 'test@hotmali.com', '15896358748', '求购二手MP3', null, '0', '3', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('79', '求购电子词典', '3', '1', '5', '257', '崔玉路', 'test@hotmali.com', '15896358748', '求购电子词典', null, '0', '12', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('8', '出售17寸飞利浦纯平显示器（九..', '1', '2', '6', '49', '崔汉骏', 'test@hotmali.com', '15896358748', '出售17寸飞利浦纯平显示器（九..', null, '0', '2', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('80', '大量收购学生用床上用品  ', '5', '5', '8', '500', '涂小君', 'test@hotmali.com', '15896358748', '大量收购学生用床上用品  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('82', '收购学生用床上用品  ', '5', '1', '5', '41', '王跃达', 'test@hotmali.com', '15896358748', '收购学生用床上用品  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('83', '寻家教  ', '5', '2', '5', '43', '吴立强', 'test@hotmali.com', '15896358748', '寻家教  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('84', '毕业甩卖风扇、整理箱、台灯、凉..  ', '5', '1', '5', '73', '肖飞', 'test@hotmali.com', '15896358748', '毕业甩卖风扇、整理箱、台灯、凉..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('85', '甩卖女单车、热水瓶、电热杯、台..  ', '5', '2', '5', '81', '辛鹏辉', 'test@hotmali.com', '15896358748', '甩卖女单车、热水瓶、电热杯、台..  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('86', '转让几张天然气的充值卡  ', '5', '3', '5', '37', '余帆', 'test@hotmali.com', '15896358748', '转让几张天然气的充值卡  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('87', '要买新鲜平价水果，请找吴水雄  ', '5', '4', '5', '78', '曾文', 'test@hotmali.com', '15896358748', '要买新鲜平价水果，请找吴水雄  ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('88', '寻找家教 ', '5', '5', '5', '49', '张建功', 'test@hotmali.com', '15896358748', '寻找家教 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('9', '自用学生电脑转让', '1', '1', '6', '65', '董慧峰', 'test@hotmali.com', '15896358748', '自用学生电脑转让', null, '0', '8', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('90', '床上小桌子   ', '5', '1', '5', '66', '党媛媛', 'test@hotmali.com', '15896358748', '床上小桌子   ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('91', '求购二手台灯 ', '5', '2', '5', '52', '姜漫', 'test@hotmali.com', '15896358748', '求购二手台灯 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('92', '求租校园住房   ', '5', '1', '5', '78', '李宁', 'test@hotmali.com', '15896358748', '求租校园住房   ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('93', '转让风扇,台灯   ', '5', '2', '5', '52', '李永霞', '李永霞.@', '15896358748', '转让风扇,台灯   ', null, '0', '1', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('94', '闲置用品出售 ', '5', '3', '5', '66', '梅阳', 'test@hotmali.com', '15896358748', '闲置用品出售 ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('95', '求购台灯   ', '5', '4', '5', '67', '王侠', 'test@hotmali.com', '15896358748', '求购台灯   ', null, '0', '0', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('96', '13舍4楼床位出租 ', '5', '5', '5', '98', '徐红', '徐红', '15896358748', '13舍4楼床位出租', null, '0', '10', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('98', '求购风扇   ', '5', '1', '5', '257', '崔玉路', '崔玉路.@', '15896358748', '求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   求购风扇   ', null, '0', '4', '200510020215', '2009-06-08 00:00:00');
INSERT INTO `t_message` VALUES ('ff80808121e21dd60121e21e4b8d0001', '测试check测试check', '3', '3', '1', '200', '测试check', '测试check.@', '测试check', '测试check测试check测试check测试check', null, '0', '1', 'ff80808121dc36670121dc391d550001', '2009-06-15 12:13:04');
INSERT INTO `t_user` VALUES ('200510020101', 'jiaxiyao', '123456', '200510020101', '2018-04-10 22:14:28', '1', '?', '!', null, null, '2018-03-20 22:15:10', '0', '1');
INSERT INTO `t_user` VALUES ('200510020213', 'jiaxiyao', '123456', '200510020213', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020214', 'lixianjun', '123456', '200510020214', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020215', 'lijunqiang', '963123456', '200510020215', '1986-09-13 00:00:00', '1', '?', '!', 'qepwqy@yahoo.com', null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020216', 'likun', '123456', '200510020216', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020217', 'liuyan', '123456', '200510020217', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020218', 'laomeng', '123456', '200510020218', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('200510020219', 'pingzy', '123456', '200510020219', '1986-09-20 00:00:00', '1', '?', '!', null, null, '2009-06-10 00:00:00', '0', '1');
INSERT INTO `t_user` VALUES ('ff80808121dc36670121dc391d550001', 'yuanpg', 'yuanpg', '200510020229', '2009-06-01 00:00:00', '1', '?', '!', 'yuanpg@126.com', null, '2009-06-14 08:44:39', '0', '0');
INSERT INTO `t_user` VALUES ('ff80808121dce85f0121dceb0ca90001', 'cuiyulu', '123456', '200510020209', '2009-06-16 00:00:00', '2', '?', '!', 'cuiyulu2004@sina.com', null, '2009-06-14 11:59:00', '0', '1');
INSERT INTO `t_user` VALUES ('ff80808121dce85f0121dcecc3910002', 'xiaofei', 'xiaofen@yahoo.cn', '200510020127', '1985-06-13 00:00:00', '1', 'xiaofen@yahoo.cn', 'xiaofen@yahoo.cn', 'xiaofen@yahoo.cn', null, '2009-06-14 12:00:52', '0', '1');
INSERT INTO `t_user` VALUES ('ff80808121de8f7c0121de9205ca0001', 'mytest', '123456', '200510020207', '2009-06-14 00:00:00', '1', '098624', '098624', 'mytes@.', null, '2009-06-14 19:41:00', '0', '1');
