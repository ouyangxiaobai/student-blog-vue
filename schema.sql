CREATE TABLE `answer`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `adoption` bit(1) NULL DEFAULT NULL COMMENT '是否采纳',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP',
  `isStaff` bit(1) NULL DEFAULT NULL COMMENT '是否员工',
  `lastUpdateTime` datetime NULL DEFAULT NULL COMMENT '最后更新时间',
  `postTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  `questionId` bigint(20) NULL DEFAULT NULL COMMENT '问题ID',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户们',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `answer_1_idx`(`questionId`, `status`, `adoption`) USING BTREE,
  INDEX `answer_2_idx`(`userName`, `isStaff`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `answerreply`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `answerId` bigint(20) NULL DEFAULT NULL COMMENT '回答ID',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP',
  `isStaff` bit(1) NULL DEFAULT NULL COMMENT '是否员工',
  `lastUpdateTime` datetime NULL DEFAULT NULL COMMENT '最近更新时间',
  `postTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  `questionId` bigint(20) NULL DEFAULT NULL COMMENT '问题ID',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户们',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `answerReply_1_idx`(`answerId`, `status`) USING BTREE,
  INDEX `answerReply_2_idx`(`questionId`) USING BTREE,
  INDEX `answerReply_3_idx`(`userName`, `isStaff`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `comment`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `isStaff` bit(1) NULL DEFAULT NULL COMMENT '是否员工',
  `lastUpdateTime` datetime NULL DEFAULT NULL COMMENT '最近更新时间',
  `postTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  `quote` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '引用',
  `quoteIdGroup` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '引用组',
  `quoteUpdateId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '引用更新时间',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `topicId` bigint(20) NULL DEFAULT NULL COMMENT '话题ID',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `comment_1_idx`(`topicId`, `status`) USING BTREE,
  INDEX `comment_2_idx`(`quoteIdGroup`) USING BTREE,
  INDEX `comment_3_idx`(`userName`, `isStaff`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `disableusername`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `favorites_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ID',
  `addtime` datetime NULL DEFAULT NULL COMMENT '添加时间',
  `module` int(11) NULL DEFAULT NULL COMMENT '模块',
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发布人用户名',
  `questionId` bigint(20) NULL DEFAULT NULL COMMENT '问题ID',
  `topicId` bigint(20) NULL DEFAULT NULL COMMENT '话题ID',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `favorites_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `favorites_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `favorites_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `favorites_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `favorites_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `favorites_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `favorites_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `feedback`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `contact` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `createDate` datetime NULL DEFAULT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `feedback_1_idx`(`createDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follow_0`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ID',
  `addtime` datetime NULL DEFAULT NULL COMMENT '添加时间',
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关注人用户名',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follow_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follow_1`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follow_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follow_2`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follow_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follow_3`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follow_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follower_0`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follower_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follower_1`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follower_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follower_2`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follower_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `follower_3`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `friendUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `follower_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `forum`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dirName` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `displayType` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `formValue` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `forumChildType` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `forumType` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `invokeMethod` int(11) NULL DEFAULT NULL,
  `layoutFile` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `layoutId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `layoutType` int(11) NULL DEFAULT NULL,
  `module` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `queryMode` int(11) NULL DEFAULT NULL,
  `referenceCode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 139 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `giveredenvelope`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `bindTopicId` bigint(20) NULL DEFAULT NULL,
  `distributionAmountGroup` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `giveQuantity` int(11) NULL DEFAULT NULL,
  `giveTime` datetime NULL DEFAULT NULL,
  `grabRedEnvelopeUserIdGroup` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `refundAmount` decimal(12, 2) NULL DEFAULT NULL,
  `remainingQuantity` int(11) NULL DEFAULT NULL,
  `singleAmount` decimal(12, 2) NULL DEFAULT NULL,
  `totalAmount` decimal(12, 2) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  `wishes` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `giveRedEnvelope_1_idx`(`bindTopicId`) USING BTREE,
  INDEX `giveRedEnvelope_2_idx`(`userId`, `giveTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `help`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `helpTypeId` bigint(20) NULL DEFAULT NULL COMMENT '帮助类型ID',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `times` datetime NULL DEFAULT NULL COMMENT '浏览次数',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `visible` bit(1) NOT NULL COMMENT '是否课件',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `help_idx`(`helpTypeId`, `visible`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `helptype`  (
  `id` bigint(20) NOT NULL,
  `childNodeNumber` int(11) NULL DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `helpQuantity` bigint(20) NULL DEFAULT NULL,
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `mergerTypeId` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `parentId` bigint(20) NULL DEFAULT NULL,
  `parentIdGroup` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `totalHelp` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `helpType_1_idx`(`parentId`) USING BTREE,
  INDEX `helpType_2_idx`(`parentIdGroup`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `layout`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `accessRequireLogin` bit(1) NOT NULL,
  `dirName` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `forumData` int(11) NULL DEFAULT NULL,
  `layoutFile` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `referenceCode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `returnData` int(11) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `like_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ID',
  `addtime` datetime NULL DEFAULT NULL COMMENT '已添加时间',
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发布人用户名',
  `topicId` bigint(20) NULL DEFAULT NULL COMMENT '话题ID',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `like_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `like_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `like_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `like_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `like_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `like_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `like_1_idx`(`userName`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `links`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `createDate` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `website` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '链接',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `mediaprocessqueue`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `errorInfo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `fileName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `filePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `parameter` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `processProgress` double NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `mediaProcessQueue_1_idx`(`processProgress`) USING BTREE,
  INDEX `mediaProcessQueue_2_idx`(`fileName`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `mediaprocesssetting`  (
  `id` int(11) NOT NULL,
  `remoteSegmentSecret` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `segmentLocation` int(11) NULL DEFAULT NULL,
  `segmentTime` int(11) NULL DEFAULT NULL,
  `version` bigint(20) NULL DEFAULT NULL,
  `videoFrameRate` int(11) NULL DEFAULT NULL,
  `watermark` bit(1) NULL DEFAULT NULL,
  `watermarkDistance_x` int(11) NULL DEFAULT NULL,
  `watermarkDistance_y` int(11) NULL DEFAULT NULL,
  `watermarkFullPathName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `watermarkPosition` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcard`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createDate` datetime NULL DEFAULT NULL,
  `descriptionTagFormat` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `highestPoint` bigint(20) NULL DEFAULT NULL,
  `highestPrice` decimal(12, 2) NULL DEFAULT NULL,
  `introduction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `lowestPoint` bigint(20) NULL DEFAULT NULL,
  `lowestPrice` decimal(12, 2) NULL DEFAULT NULL,
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `state` int(11) NULL DEFAULT NULL,
  `subtitle` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userRoleId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCard_1_idx`(`createDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardgiftitem_0`  (
  `id` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `membershipCardGiftTaskId` bigint(20) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `restriction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` int(11) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCardGiftItem_idx`(`membershipCardGiftTaskId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardgiftitem_1`  (
  `id` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `membershipCardGiftTaskId` bigint(20) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `restriction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` int(11) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCardGiftItem_idx`(`membershipCardGiftTaskId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardgiftitem_2`  (
  `id` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `membershipCardGiftTaskId` bigint(20) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `restriction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` int(11) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCardGiftItem_idx`(`membershipCardGiftTaskId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardgiftitem_3`  (
  `id` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `membershipCardGiftTaskId` bigint(20) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `restriction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` int(11) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCardGiftItem_idx`(`membershipCardGiftTaskId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardgifttask`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createDate` datetime NULL DEFAULT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `enable` bit(1) NULL DEFAULT NULL,
  `expirationDate_end` datetime NULL DEFAULT NULL,
  `expirationDate_start` datetime NULL DEFAULT NULL,
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `restriction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` int(11) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userRoleId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userRoleName` varchar(192) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `membershipCardGiftTask_1_idx`(`expirationDate_start`, `expirationDate_end`, `type`, `enable`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `membershipcardorder`  (
  `orderId` bigint(20) NOT NULL,
  `accountPayable` decimal(12, 2) NOT NULL,
  `accountPoint` bigint(20) NULL DEFAULT NULL,
  `createDate` datetime NULL DEFAULT NULL,
  `duration` int(11) NULL DEFAULT NULL,
  `membershipCardId` bigint(20) NULL DEFAULT NULL,
  `paymentAmount` decimal(12, 2) NOT NULL,
  `paymentPoint` bigint(20) NULL DEFAULT NULL,
  `quantity` int(11) NULL DEFAULT NULL,
  `roleName` varchar(192) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `specificationId` bigint(20) NULL DEFAULT NULL,
  `specificationName` varchar(192) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userRoleId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`orderId`) USING BTREE,
  INDEX `membershipCardOrder_1_idx`(`userName`, `createDate`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `onlinepaymentinterface`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dynamicParameter` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `enable` bit(1) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `supportEquipment` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `paymentlog_0`  (
  `paymentRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14, 4) NOT NULL,
  `amountState` int(11) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `paymentModule` int(11) NULL DEFAULT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sourceParameterId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `times` datetime NULL DEFAULT NULL,
  `tradeNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`paymentRunningNumber`) USING BTREE,
  INDEX `paymentlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `paymentlog_1`  (
  `paymentRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14, 4) NOT NULL,
  `amountState` int(11) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `paymentModule` int(11) NULL DEFAULT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sourceParameterId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `times` datetime NULL DEFAULT NULL,
  `tradeNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`paymentRunningNumber`) USING BTREE,
  INDEX `paymentlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `paymentlog_2`  (
  `paymentRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14, 4) NOT NULL,
  `amountState` int(11) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `paymentModule` int(11) NULL DEFAULT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sourceParameterId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `times` datetime NULL DEFAULT NULL,
  `tradeNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`paymentRunningNumber`) USING BTREE,
  INDEX `paymentlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `paymentlog_3`  (
  `paymentRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14, 4) NOT NULL,
  `amountState` int(11) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `paymentModule` int(11) NULL DEFAULT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sourceParameterId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `times` datetime NULL DEFAULT NULL,
  `tradeNo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`paymentRunningNumber`) USING BTREE,
  INDEX `paymentlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `paymentverificationlog`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `parameterId` bigint(20) NULL DEFAULT NULL,
  `paymentAmount` decimal(12, 2) NOT NULL,
  `paymentModule` int(11) NULL DEFAULT NULL,
  `times` datetime NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userName_idx`(`parameterId`, `userName`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `pointlog_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `parameterId` bigint(20) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `pointState` int(11) NOT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `times` datetime NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pointlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `pointlog_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `parameterId` bigint(20) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `pointState` int(11) NOT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `times` datetime NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pointlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `pointlog_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `parameterId` bigint(20) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `pointState` int(11) NOT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `times` datetime NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pointlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `pointlog_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `operationUserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operationUserType` int(11) NULL DEFAULT NULL,
  `parameterId` bigint(20) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `pointState` int(11) NOT NULL,
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `times` datetime NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pointlog_idx`(`userName`, `times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `privatemessage_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendUserId` bigint(20) NULL DEFAULT NULL,
  `messageContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `privateMessage_1_idx`(`userId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `privateMessage_2_idx`(`userId`, `friendUserId`, `status`, `sendTimeFormat`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `privatemessage_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendUserId` bigint(20) NULL DEFAULT NULL,
  `messageContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `privateMessage_1_idx`(`userId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `privateMessage_2_idx`(`userId`, `friendUserId`, `status`, `sendTimeFormat`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `privatemessage_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendUserId` bigint(20) NULL DEFAULT NULL,
  `messageContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `privateMessage_1_idx`(`userId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `privateMessage_2_idx`(`userId`, `friendUserId`, `status`, `sendTimeFormat`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `privatemessage_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendUserId` bigint(20) NULL DEFAULT NULL,
  `messageContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `privateMessage_1_idx`(`userId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `privateMessage_2_idx`(`userId`, `friendUserId`, `status`, `sendTimeFormat`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `pv`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `browserName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `deviceType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `operatingSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `referrer` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `times` datetime NULL DEFAULT NULL,
  `url` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pv_1_idx`(`times`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `question`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `adoptionAnswerId` bigint(20) NULL DEFAULT NULL COMMENT '采纳的回答ID',
  `allow` bit(1) NOT NULL COMMENT '允许显示用户动态',
  `amount` decimal(12, 2) NOT NULL COMMENT '余额',
  `answerTotal` bigint(20) NULL DEFAULT NULL COMMENT '回答总数',
  `appendContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '追加回答',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `isStaff` bit(1) NULL DEFAULT NULL COMMENT '是否员工',
  `lastAnswerTime` datetime NULL DEFAULT NULL COMMENT '最近回答时间',
  `lastUpdateTime` datetime NULL DEFAULT NULL COMMENT '最近更新时间',
  `point` bigint(20) NULL DEFAULT NULL COMMENT '分数',
  `postTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '摘要',
  `title` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `viewTotal` bigint(20) NULL DEFAULT NULL COMMENT '查看数量',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `question_1_idx`(`userName`, `postTime`) USING BTREE,
  INDEX `question_4_idx`(`status`, `sort`, `lastAnswerTime`) USING BTREE,
  INDEX `question_5_idx`(`adoptionAnswerId`, `status`, `sort`, `lastAnswerTime`) USING BTREE,
  INDEX `question_6_idx`(`point`, `status`, `sort`, `lastAnswerTime`) USING BTREE,
  INDEX `question_7_idx`(`amount`, `status`, `sort`, `lastAnswerTime`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionfavorite_0`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionFavorite_1_idx`(`questionId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionfavorite_1`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionFavorite_1_idx`(`questionId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionfavorite_2`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionFavorite_1_idx`(`questionId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionfavorite_3`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionFavorite_1_idx`(`questionId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionindex`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `dataId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `indexState` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questionrewardplatformshare`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `adoptionTime` datetime NULL DEFAULT NULL,
  `answerUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `answerUserShareRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `platformShareProportion` int(11) NULL DEFAULT NULL,
  `postUserName` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `shareAmount` decimal(14, 4) NOT NULL,
  `staff` bit(1) NOT NULL,
  `totalAmount` decimal(12, 2) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionRewardPlatformShare_1_idx`(`adoptionTime`) USING BTREE,
  INDEX `questionRewardPlatformShare_2_idx`(`questionId`, `answerUserName`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questiontag`  (
  `id` bigint(20) NOT NULL,
  `childNodeNumber` int(11) NULL DEFAULT NULL,
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `parentId` bigint(20) NULL DEFAULT NULL,
  `parentIdGroup` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionTag_1_idx`(`sort`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `questiontagassociation`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `questionTagId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `questionTagAssociation_1_idx`(`questionId`) USING BTREE,
  INDEX `questionTagAssociation_2_idx`(`questionTagId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `receiveredenvelope_0`  (
  `id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(12, 2) NULL DEFAULT NULL,
  `giveRedEnvelopeId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `giveUserId` bigint(20) NULL DEFAULT NULL,
  `receiveTime` datetime NULL DEFAULT NULL,
  `receiveUserId` bigint(20) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `receiveRedEnvelope_1_idx`(`receiveUserId`, `receiveTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `receiveredenvelope_1`  (
  `id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(12, 2) NULL DEFAULT NULL,
  `giveRedEnvelopeId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `giveUserId` bigint(20) NULL DEFAULT NULL,
  `receiveTime` datetime NULL DEFAULT NULL,
  `receiveUserId` bigint(20) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `receiveRedEnvelope_1_idx`(`receiveUserId`, `receiveTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `receiveredenvelope_2`  (
  `id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(12, 2) NULL DEFAULT NULL,
  `giveRedEnvelopeId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `giveUserId` bigint(20) NULL DEFAULT NULL,
  `receiveTime` datetime NULL DEFAULT NULL,
  `receiveUserId` bigint(20) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `receiveRedEnvelope_1_idx`(`receiveUserId`, `receiveTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `receiveredenvelope_3`  (
  `id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(12, 2) NULL DEFAULT NULL,
  `giveRedEnvelopeId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `giveUserId` bigint(20) NULL DEFAULT NULL,
  `receiveTime` datetime NULL DEFAULT NULL,
  `receiveUserId` bigint(20) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `receiveRedEnvelope_1_idx`(`receiveUserId`, `receiveTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `remind_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendQuestionAnswerId` bigint(20) NULL DEFAULT NULL,
  `friendQuestionReplyId` bigint(20) NULL DEFAULT NULL,
  `friendTopicCommentId` bigint(20) NULL DEFAULT NULL,
  `friendTopicReplyId` bigint(20) NULL DEFAULT NULL,
  `questionAnswerId` bigint(20) NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `questionReplyId` bigint(20) NULL DEFAULT NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicCommentId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `topicReplyId` bigint(20) NULL DEFAULT NULL,
  `typeCode` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `remind_1_idx`(`receiverUserId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_2_idx`(`topicId`) USING BTREE,
  INDEX `remind_3_idx`(`receiverUserId`, `typeCode`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_4_idx`(`questionId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `remind_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendQuestionAnswerId` bigint(20) NULL DEFAULT NULL,
  `friendQuestionReplyId` bigint(20) NULL DEFAULT NULL,
  `friendTopicCommentId` bigint(20) NULL DEFAULT NULL,
  `friendTopicReplyId` bigint(20) NULL DEFAULT NULL,
  `questionAnswerId` bigint(20) NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `questionReplyId` bigint(20) NULL DEFAULT NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicCommentId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `topicReplyId` bigint(20) NULL DEFAULT NULL,
  `typeCode` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `remind_1_idx`(`receiverUserId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_2_idx`(`topicId`) USING BTREE,
  INDEX `remind_3_idx`(`receiverUserId`, `typeCode`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_4_idx`(`questionId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `remind_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendQuestionAnswerId` bigint(20) NULL DEFAULT NULL,
  `friendQuestionReplyId` bigint(20) NULL DEFAULT NULL,
  `friendTopicCommentId` bigint(20) NULL DEFAULT NULL,
  `friendTopicReplyId` bigint(20) NULL DEFAULT NULL,
  `questionAnswerId` bigint(20) NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `questionReplyId` bigint(20) NULL DEFAULT NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicCommentId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `topicReplyId` bigint(20) NULL DEFAULT NULL,
  `typeCode` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `remind_1_idx`(`receiverUserId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_2_idx`(`topicId`) USING BTREE,
  INDEX `remind_3_idx`(`receiverUserId`, `typeCode`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_4_idx`(`questionId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `remind_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `friendQuestionAnswerId` bigint(20) NULL DEFAULT NULL,
  `friendQuestionReplyId` bigint(20) NULL DEFAULT NULL,
  `friendTopicCommentId` bigint(20) NULL DEFAULT NULL,
  `friendTopicReplyId` bigint(20) NULL DEFAULT NULL,
  `questionAnswerId` bigint(20) NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `questionReplyId` bigint(20) NULL DEFAULT NULL,
  `readTimeFormat` bigint(20) NULL DEFAULT NULL,
  `receiverUserId` bigint(20) NULL DEFAULT NULL,
  `sendTimeFormat` bigint(20) NULL DEFAULT NULL,
  `senderUserId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicCommentId` bigint(20) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `topicReplyId` bigint(20) NULL DEFAULT NULL,
  `typeCode` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `remind_1_idx`(`receiverUserId`, `status`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_2_idx`(`topicId`) USING BTREE,
  INDEX `remind_3_idx`(`receiverUserId`, `typeCode`, `sendTimeFormat`) USING BTREE,
  INDEX `remind_4_idx`(`questionId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `reply`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `commentId` bigint(20) NULL DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `isStaff` bit(1) NULL DEFAULT NULL,
  `lastUpdateTime` datetime NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `reply_1_idx`(`commentId`, `status`) USING BTREE,
  INDEX `reply_2_idx`(`topicId`) USING BTREE,
  INDEX `reply_3_idx`(`userName`, `isStaff`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sendsmslog`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `code` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createDate` datetime NULL DEFAULT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `message` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `platformUserId` varchar(90) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `serviceId` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `smsinterface`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dynamicParameter` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `enable` bit(1) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sendService` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `specification`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `duration` int(11) NULL DEFAULT NULL,
  `enable` bit(1) NOT NULL,
  `marketPrice` decimal(12, 2) NULL DEFAULT NULL,
  `membershipCardId` bigint(20) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `sellingPrice` decimal(12, 2) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `specificationName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `stock` bigint(20) NULL DEFAULT NULL,
  `stockOccupy` bigint(20) NULL DEFAULT NULL,
  `unit` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `specification_1_idx`(`membershipCardId`, `sort`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `staffloginlog_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `staffId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `staffLoginLog_idx`(`staffId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `staffloginlog_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `staffId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `staffLoginLog_idx`(`staffId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `staffloginlog_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `staffId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `staffLoginLog_idx`(`staffId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `staffloginlog_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `staffId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `staffLoginLog_idx`(`staffId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `subscriptionsystemnotify_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `readTime` datetime NULL DEFAULT NULL,
  `sendTime` datetime NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `systemNotifyId` bigint(20) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subscriptionSystemNotify_1_idx`(`systemNotifyId`) USING BTREE,
  INDEX `subscriptionSystemNotify_2_idx`(`userId`, `status`, `systemNotifyId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `subscriptionsystemnotify_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `readTime` datetime NULL DEFAULT NULL,
  `sendTime` datetime NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `systemNotifyId` bigint(20) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subscriptionSystemNotify_1_idx`(`systemNotifyId`) USING BTREE,
  INDEX `subscriptionSystemNotify_2_idx`(`userId`, `status`, `systemNotifyId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `subscriptionsystemnotify_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `readTime` datetime NULL DEFAULT NULL,
  `sendTime` datetime NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `systemNotifyId` bigint(20) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subscriptionSystemNotify_1_idx`(`systemNotifyId`) USING BTREE,
  INDEX `subscriptionSystemNotify_2_idx`(`userId`, `status`, `systemNotifyId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `subscriptionsystemnotify_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `readTime` datetime NULL DEFAULT NULL,
  `sendTime` datetime NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `systemNotifyId` bigint(20) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subscriptionSystemNotify_1_idx`(`systemNotifyId`) USING BTREE,
  INDEX `subscriptionSystemNotify_2_idx`(`userId`, `status`, `systemNotifyId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `syspermission`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `methods` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `priority` int(11) NULL DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `syspermissionresources`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `permissionId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `resourceId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1535 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sysresources`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `module` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `priority` int(11) NULL DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `urlParentId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `urlType` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sysroles`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sysrolespermission`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `permissionId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `roleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `systemnotify`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sendTime` datetime NULL DEFAULT NULL,
  `staffName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `systemNotify_1_idx`(`sendTime`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `systemsetting`  (
  `id` int(11) NOT NULL,
  `allowAnswer` bit(1) NOT NULL,
  `allowComment` bit(1) NOT NULL,
  `allowFeedback` bit(1) NOT NULL,
  `allowFilterWord` bit(1) NOT NULL,
  `allowQuestion` bit(1) NOT NULL,
  `allowRegisterAccount` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `allowTopic` bit(1) NOT NULL,
  `answerEditorTag` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `answerReply_review` int(11) NULL DEFAULT NULL,
  `answerReply_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `answer_review` int(11) NULL DEFAULT NULL,
  `answer_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `answer_submitQuantity` int(11) NULL DEFAULT NULL,
  `backstagePageNumber` int(11) NULL DEFAULT NULL,
  `closeSite` int(11) NULL DEFAULT NULL,
  `closeSitePrompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `comment_review` int(11) NULL DEFAULT NULL,
  `comment_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `comment_submitQuantity` int(11) NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `editorTag` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `fileSecureLinkExpire` bigint(20) NULL DEFAULT NULL,
  `fileSecureLinkSecret` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `filterWordReplace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `forestagePageNumber` int(11) NULL DEFAULT NULL,
  `giveRedEnvelopeAmountMax` decimal(12, 2) NULL DEFAULT NULL,
  `giveRedEnvelopeAmountMin` decimal(12, 2) NOT NULL,
  `keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `login_submitQuantity` int(11) NULL DEFAULT NULL,
  `maxQuestionTagQuantity` int(11) NULL DEFAULT NULL,
  `privateMessage_submitQuantity` int(11) NULL DEFAULT NULL,
  `questionEditorTag` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `questionRewardAmountMax` decimal(12, 2) NULL DEFAULT NULL,
  `questionRewardAmountMin` decimal(12, 2) NOT NULL,
  `questionRewardPlatformShareProportion` int(11) NULL DEFAULT NULL,
  `questionRewardPointMax` bigint(20) NULL DEFAULT NULL,
  `questionRewardPointMin` bigint(20) NULL DEFAULT NULL,
  `question_review` int(11) NULL DEFAULT NULL,
  `question_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `question_submitQuantity` int(11) NULL DEFAULT NULL,
  `realNameUserAllowAnswer` bit(1) NOT NULL,
  `realNameUserAllowComment` bit(1) NOT NULL,
  `realNameUserAllowQuestion` bit(1) NOT NULL,
  `realNameUserAllowTopic` bit(1) NOT NULL,
  `registerCaptcha` bit(1) NOT NULL,
  `reply_review` int(11) NULL DEFAULT NULL,
  `reply_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `supportAccessDevice` int(11) NULL DEFAULT NULL,
  `temporaryFileValidPeriod` int(11) NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicEditorTag` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `topicUnhidePlatformShareProportion` int(11) NULL DEFAULT NULL,
  `topic_review` int(11) NULL DEFAULT NULL,
  `topic_rewardPoint` bigint(20) NULL DEFAULT NULL,
  `topic_submitQuantity` int(11) NULL DEFAULT NULL,
  `userSentSmsCount` int(11) NULL DEFAULT NULL,
  `version` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sysusers`  (
  `userId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户ID',
  `enabled` bit(1) NOT NULL COMMENT '是否可用',
  `fullName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '完整名称',
  `issys` bit(1) NOT NULL COMMENT '是否超级管理员',
  `securityDigest` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '安全摘要',
  `userAccount` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户账号',
  `userDesc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户描述',
  `userDuty` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '职位',
  `userPassword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户密码',
  PRIMARY KEY (`userId`) USING BTREE,
  UNIQUE INDEX `UKi13uxat3wa9pt2glvqr05g7rn`(`userAccount`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `sysusersroles`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `roleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userAccount` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `tag`  (
  `id` bigint(20) NOT NULL,
  `name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `tag_1_idx`(`sort`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `templates`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `columns` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `dirName` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `introduction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `thumbnailSuffix` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `uses` bit(1) NOT NULL,
  `verifyCSRF` bit(1) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `thirdpartylogininterface`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dynamicParameter` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `enable` bit(1) NOT NULL,
  `interfaceProduct` int(11) NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `supportEquipment` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `thumbnail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `high` int(11) NULL DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `specificationGroup` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `width` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UKi1c51f71y0grwc0d7wyoe5mig`(`specificationGroup`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topic`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '话题',
  `allow` bit(1) NOT NULL COMMENT '是否允许发布',
  `commentTotal` bigint(20) NULL DEFAULT NULL COMMENT '评论综述',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `essence` bit(1) NULL DEFAULT NULL COMMENT '默认值',
  `giveRedEnvelopeId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '红包ID',
  `image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '图片',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ip地址',
  `isStaff` bit(1) NULL DEFAULT NULL COMMENT '是否员工',
  `lastReplyTime` datetime NULL DEFAULT NULL COMMENT '最近回复时间',
  `lastUpdateTime` datetime NULL DEFAULT NULL COMMENT '最近更新时间',
  `postTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '摘要',
  `tagId` bigint(20) NULL DEFAULT NULL COMMENT '标签ID',
  `title` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `viewTotal` bigint(20) NULL DEFAULT NULL COMMENT '浏览量',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topic_idx`(`tagId`, `status`) USING BTREE,
  INDEX `topic_3_idx`(`userName`, `postTime`) USING BTREE,
  INDEX `topic_5_idx`(`status`, `sort`, `lastReplyTime`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicfavorite_0`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicFavorite_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicfavorite_1`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicFavorite_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicfavorite_2`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicFavorite_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicfavorite_3`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicFavorite_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicindex`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `dataId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `indexState` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topiclike_0`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicLike_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topiclike_1`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicLike_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topiclike_2`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicLike_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topiclike_3`  (
  `id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `addtime` datetime NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicLike_1_idx`(`topicId`, `addtime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicunhide_0`  (
  `id` varchar(43) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(19, 2) NULL DEFAULT NULL,
  `cancelTime` datetime NULL DEFAULT NULL,
  `hideTagType` int(11) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicUnhide_1_idx`(`topicId`, `cancelTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicunhide_1`  (
  `id` varchar(43) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(19, 2) NULL DEFAULT NULL,
  `cancelTime` datetime NULL DEFAULT NULL,
  `hideTagType` int(11) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicunhide_1_idx`(`topicId`, `cancelTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicunhide_2`  (
  `id` varchar(43) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(19, 2) NULL DEFAULT NULL,
  `cancelTime` datetime NULL DEFAULT NULL,
  `hideTagType` int(11) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicunhide_1_idx`(`topicId`, `cancelTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicunhide_3`  (
  `id` varchar(43) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(19, 2) NULL DEFAULT NULL,
  `cancelTime` datetime NULL DEFAULT NULL,
  `hideTagType` int(11) NULL DEFAULT NULL,
  `point` bigint(20) NULL DEFAULT NULL,
  `postUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicunhide_1_idx`(`topicId`, `cancelTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `topicunhideplatformshare`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `platformShareProportion` int(11) NULL DEFAULT NULL,
  `postUserName` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `postUserShareRunningNumber` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `shareAmount` decimal(14, 4) NOT NULL,
  `staff` bit(1) NOT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `totalAmount` decimal(12, 2) NOT NULL,
  `unlockTime` datetime NULL DEFAULT NULL,
  `unlockUserName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `topicUnhidePlatformShare_1_idx`(`unlockTime`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `upgradesystem`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `deleteFilePath` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `explanation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `interruptStatus` int(11) NULL DEFAULT NULL,
  `oldSystemVersion` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `runningStatus` int(11) NULL DEFAULT NULL,
  `sort` bigint(20) NULL DEFAULT NULL,
  `updatePackageFirstDirectory` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `updatePackageName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `updatePackageTime` datetime NULL DEFAULT NULL,
  `updatePackageVersion` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `upgradeLog` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `upgradeTime` datetime NULL DEFAULT NULL,
  `version` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `account` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '账号',
  `allowUserDynamic` bit(1) NULL DEFAULT NULL COMMENT '允许显示用户动态 ',
  `answer` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回答',
  `avatarName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `cancelAccountTime` bigint(20) NULL DEFAULT NULL COMMENT '注销账号时间',
  `deposit` decimal(14, 4) NULL DEFAULT NULL COMMENT '预存款',
  `email` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `issue` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '问题',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `password` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `platformUserId` varchar(90) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '平台用户ID',
  `point` bigint(20) NULL DEFAULT NULL COMMENT '积分',
  `realNameAuthentication` bit(1) NOT NULL COMMENT '真实名称',
  `registrationDate` datetime NULL DEFAULT NULL COMMENT '注册时间',
  `remarks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '备注',
  `salt` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '盐',
  `securityDigest` bigint(20) NULL DEFAULT NULL COMMENT '安全摘要',
  `state` int(11) NULL DEFAULT NULL COMMENT '状态',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型',
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `userVersion` int(11) NULL DEFAULT NULL COMMENT '用户版本',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UKdnq7r8jcmlft7l8l4j79l1h74`(`account`) USING BTREE,
  UNIQUE INDEX `UKmtrfpdps3j0ce18c8xglgjf7n`(`platformUserId`) USING BTREE,
  INDEX `user_idx`(`state`) USING BTREE,
  INDEX `user_2_idx`(`userName`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `usercustom`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `chooseType` int(11) NULL DEFAULT NULL,
  `cols` int(11) NULL DEFAULT NULL,
  `fieldFilter` int(11) NULL DEFAULT NULL,
  `maxlength` int(11) NULL DEFAULT NULL,
  `multiple` bit(1) NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `regular` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `required` bit(1) NOT NULL,
  `rows` int(11) NULL DEFAULT NULL,
  `search` bit(1) NOT NULL,
  `selete_size` int(11) NULL DEFAULT NULL,
  `size` int(11) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `tip` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `visible` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userdynamic_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `answerId` bigint(20) NULL DEFAULT NULL,
  `answerReplyId` bigint(20) NULL DEFAULT NULL,
  `commentId` bigint(20) NULL DEFAULT NULL,
  `functionIdGroup` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `quoteCommentId` bigint(20) NULL DEFAULT NULL,
  `replyId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userDynamic_1_idx`(`userName`, `status`, `postTime`) USING BTREE,
  INDEX `userDynamic_5_idx`(`functionIdGroup`, `userName`, `module`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userdynamic_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `answerId` bigint(20) NULL DEFAULT NULL,
  `answerReplyId` bigint(20) NULL DEFAULT NULL,
  `commentId` bigint(20) NULL DEFAULT NULL,
  `functionIdGroup` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `quoteCommentId` bigint(20) NULL DEFAULT NULL,
  `replyId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userDynamic_1_idx`(`userName`, `status`, `postTime`) USING BTREE,
  INDEX `userDynamic_5_idx`(`functionIdGroup`, `userName`, `module`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userdynamic_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `answerId` bigint(20) NULL DEFAULT NULL,
  `answerReplyId` bigint(20) NULL DEFAULT NULL,
  `commentId` bigint(20) NULL DEFAULT NULL,
  `functionIdGroup` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `quoteCommentId` bigint(20) NULL DEFAULT NULL,
  `replyId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userDynamic_1_idx`(`userName`, `status`, `postTime`) USING BTREE,
  INDEX `userDynamic_5_idx`(`functionIdGroup`, `userName`, `module`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userdynamic_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `answerId` bigint(20) NULL DEFAULT NULL,
  `answerReplyId` bigint(20) NULL DEFAULT NULL,
  `commentId` bigint(20) NULL DEFAULT NULL,
  `functionIdGroup` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `postTime` datetime NULL DEFAULT NULL,
  `questionId` bigint(20) NULL DEFAULT NULL,
  `quoteCommentId` bigint(20) NULL DEFAULT NULL,
  `replyId` bigint(20) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `topicId` bigint(20) NULL DEFAULT NULL,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userDynamic_1_idx`(`userName`, `status`, `postTime`) USING BTREE,
  INDEX `userDynamic_5_idx`(`functionIdGroup`, `userName`, `module`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `usergrade`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `needPoint` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userinputvalue`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `options` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userCustomId` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userinputvalue_idx`(`userId`, `options`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userloginlog_0`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `typeNumber` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userLoginLog_idx`(`userId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userloginlog_1`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `typeNumber` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userLoginLog_idx`(`userId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userloginlog_2`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `typeNumber` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userLoginLog_idx`(`userId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userloginlog_3`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logonTime` datetime NULL DEFAULT NULL,
  `typeNumber` int(11) NULL DEFAULT NULL,
  `userId` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userLoginLog_idx`(`userId`, `logonTime`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userrole`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ID',
  `defaultRole` bit(1) NULL DEFAULT NULL COMMENT '默认角色',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `remark` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '备注',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `userResourceFormat` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '格式',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `userrolegroup`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `userName` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userRoleId` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `validPeriodEnd` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userRoleGroup_1_idx`(`userName`, `validPeriodEnd`) USING BTREE,
  INDEX `userRoleGroup_3_idx`(`userRoleId`, `userName`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;