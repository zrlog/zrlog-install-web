# 这个文件仅用于程序初始化数据库表结构使用, 程序初始化使用提供的安装向导进行初始化, 及不要手动导入这个文件到数据库
# Date: 2014-07-22 13:23:19
# Generator: MySQL-Front 5.3  (Build 4.43)

/*!40101 SET NAMES utf8mb4 */;

#
# Structure for table "link"
#

CREATE TABLE `link`
(
    `linkId`   int(11) NOT NULL AUTO_INCREMENT,
    `alt`      varchar(255) DEFAULT NULL,
    `linkName` varchar(255) DEFAULT NULL,
    `sort`     int(11) DEFAULT NULL,
    `status`   bit(1)       DEFAULT NULL,
    `url`      varchar(255) DEFAULT NULL,
    `icon`     longtext     DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`linkId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

#
# Structure for table "lognav"
#

CREATE TABLE `lognav`
(
    `navId`   int(11) NOT NULL AUTO_INCREMENT,
    `navName` varchar(32)  DEFAULT NULL,
    `sort`    int(11) DEFAULT NULL,
    `url`     varchar(255) DEFAULT NULL,
    `icon`    longtext     DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`navId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

#
# Structure for table "plugin"
#

CREATE TABLE `plugin`
(
    `pluginId`   int(11) NOT NULL AUTO_INCREMENT,
    `content`    text,
    `isSystem`   bit(1)       DEFAULT NULL,
    `pTitle`     varchar(255) DEFAULT NULL,
    `sort`       int(11) DEFAULT NULL,
    `pluginName` varchar(255) DEFAULT NULL,
    `level`      int(11) DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`pluginId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

#
# Structure for table "tag"
#

CREATE TABLE `tag`
(
    `tagId` int(11) NOT NULL AUTO_INCREMENT,
    `count` int(11) NOT NULL DEFAULT '0',
    `text`  varchar(64) DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`tagId`),
    UNIQUE KEY `text` (`text`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

#
# Structure for table "type"
#

CREATE TABLE `type`
(
    `typeId`   int(11) NOT NULL AUTO_INCREMENT,
    `alias`    varchar(32)   DEFAULT NULL,
    `remark`   varchar(2000) DEFAULT NULL,
    `typeName` varchar(128)  DEFAULT NULL,
    `pid`      int(11) DEFAULT NULL,
    `arrange_plugin`  varchar(64)  DEFAULT null COMMENT '文章分类统筹重排插件名称',
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`typeId`),
    UNIQUE KEY `alias` (`alias`),
    KEY        `pid` (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;


#
# Structure for table "user"
#

CREATE TABLE `user`
(
    `userId`            int(11) NOT NULL AUTO_INCREMENT,
    `email`             varchar(64)   DEFAULT NULL,
    `password`          varchar(128)  DEFAULT NULL,
    `userName`          varchar(16)   DEFAULT NULL,
    `header`            varchar(255)  DEFAULT NULL,
    `secretKey`         varchar(1024) DEFAULT NULL COMMENT '密钥',
    `mfaEnabled`        bit(1)        DEFAULT b'0' COMMENT '是否启用 MFA',
    `mfaSecret`         varchar(128)  DEFAULT NULL COMMENT 'MFA 密钥',
    `passkeyUserHandle` varchar(64)   DEFAULT NULL,
    `role`             varchar(24)   NOT NULL DEFAULT 'contributor',
    `enabled`          bit(1)        NOT NULL DEFAULT true,
    `authVersion`      int(11)       NOT NULL DEFAULT 0,
    `preferences`      text          DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`userId`),
    UNIQUE KEY `userName` (`userName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE UNIQUE INDEX `user_passkey_handle`
    ON `user` (`passkeyUserHandle`);

#
# Structure for table "user_passkey"
#

CREATE TABLE `user_passkey`
(
    `id`               int(11) NOT NULL AUTO_INCREMENT,
    `userId`           int(11)      NOT NULL,
    `credentialIdHash` varchar(64)  NOT NULL,
    `credentialId`     longtext     NOT NULL,
    `publicKeyCose`    longtext     NOT NULL,
    `signatureCount`   bigint       NOT NULL DEFAULT 0,
    `transports`       varchar(255) DEFAULT NULL,
    `name`             varchar(128) DEFAULT NULL,
    `aaguid`           varchar(64)  DEFAULT NULL,
    `backupEligible`   bit(1)       NOT NULL DEFAULT b'0',
    `backupState`      bit(1)       NOT NULL DEFAULT b'0',
    `origin`           varchar(512) NOT NULL,
    `rpId`             varchar(255) NOT NULL,
    `createdAt`        datetime(3) DEFAULT NULL,
    `lastUsedAt`       bigint       DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE UNIQUE INDEX `user_passkey_credential_hash`
    ON `user_passkey` (`credentialIdHash`);
CREATE INDEX `user_passkey_user`
    ON `user_passkey` (`userId`);

#
# Structure for table "user_passkey_challenge"
#

CREATE TABLE `user_passkey_challenge`
(
    `id`          int(11) NOT NULL AUTO_INCREMENT,
    `requestId`   varchar(64) NOT NULL,
    `ceremony`    varchar(32) NOT NULL,
    `userId`      int(11) DEFAULT NULL,
    `requestJson` longtext    NOT NULL,
    `createdAt`   datetime(3) DEFAULT NULL,
    `expiresAt`   bigint      NOT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE UNIQUE INDEX `user_passkey_challenge_request`
    ON `user_passkey_challenge` (`requestId`);
CREATE INDEX `user_passkey_challenge_expiry`
    ON `user_passkey_challenge` (`expiresAt`);
CREATE INDEX `user_passkey_challenge_user_ceremony`
    ON `user_passkey_challenge` (`userId`, `ceremony`);

#
# Structure for table "log"
#

CREATE TABLE `log`
(
    `logId`            int(11) NOT NULL AUTO_INCREMENT,
    `alias`            varchar(64)  DEFAULT NULL,
    `canComment`       bit(1)       DEFAULT b'1',
    `click`            int(11) DEFAULT '0',
    `version`          int(11) DEFAULT '0',
    `content`          longtext,
    `plain_content`    longtext,
    `markdown`         longtext,
    `digest`           text,
    `keywords`         varchar(255) DEFAULT NULL,
    `thumbnail`        varchar(255) DEFAULT NULL,
    `recommended`      bit(1)       DEFAULT b'0',
    `sticky`           INTEGER      NOT NULL DEFAULT 0,
    `releaseTime`      datetime     DEFAULT NULL,
    `last_update_date` datetime     DEFAULT NULL,
    `title`            varchar(255) DEFAULT NULL,
    `typeId`           int(11) DEFAULT NULL,
    `userId`           int(11) DEFAULT NULL,
    `hot`              bit(1)       DEFAULT NULL,
    `rubbish`          bit(1)       DEFAULT NULL,
    `privacy`          bit(1)       DEFAULT NULL,
    `editor_type`      varchar(256) DEFAULT NULL,
    `arrange_plugin`   varchar(64)  DEFAULT null COMMENT '文章统筹重排插件名称',
    `extensions`       longtext,
    `createdAt` datetime(3) DEFAULT NULL,
    PRIMARY KEY (`logId`),
    KEY                `typeId` (`typeId`),
    KEY                `userId` (`userId`),
    UNIQUE KEY `alias` (`alias`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE INDEX `log_public_order`
    ON `log` (`rubbish`, `privacy`, `logId`, `typeId`, `userId`);
CREATE INDEX `log_public_sticky`
    ON `log` (`rubbish`, `privacy`, `sticky`, `logId`, `typeId`, `userId`);
CREATE INDEX `log_public_type`
    ON `log` (`typeId`, `rubbish`, `privacy`, `logId`, `userId`);

#
# Structure for table "log_extension_index"
#

CREATE TABLE `log_extension_index`
(
    `id`              int(11) NOT NULL AUTO_INCREMENT,
    `log_id`          int(11)      NOT NULL,
    `namespace`       varchar(64)  NOT NULL,
    `extension_path`  varchar(191) NOT NULL,
    `extension_value` varchar(512) DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE INDEX `log_extension_article`
    ON `log_extension_index` (`log_id`, `namespace`);
CREATE INDEX `log_extension_filter`
    ON `log_extension_index` (`namespace`, `extension_path`, `extension_value`);


#
# Structure for table "comment"
#

CREATE TABLE `comment`
(
    `commentId`   int(11) NOT NULL AUTO_INCREMENT,
    `commTime`    datetime      DEFAULT NULL,
    `hide`        bit(1)        DEFAULT NULL,
    `have_read`   bit(1)        DEFAULT false COMMENT '评论是否已读',
    `td`          datetime      DEFAULT NULL,
    `userComment` varchar(2048) DEFAULT NULL,
    `userHome`    varchar(64)   DEFAULT NULL,
    `userIp`      varchar(64)   DEFAULT NULL,
    `userMail`    varchar(64)   DEFAULT NULL,
    `userName`    varchar(64)   DEFAULT NULL,
    `logId`       int(11) DEFAULT NULL,
    `postId`      varchar(128)  DEFAULT NULL COMMENT '多说评论使用',
    `header`      varchar(1024) DEFAULT NULL COMMENT '评论者头像',
    `user_agent`  varchar(1024) DEFAULT NULL COMMENT '浏览器信息',
    `reply_id`    int(11) DEFAULT NULL COMMENT '回复评论的ID',
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`commentId`),
    UNIQUE KEY `postId` (`postId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE INDEX `logId` ON `comment` (`logId`);

#
# Structure for table "log_version"
#

CREATE TABLE `log_version`
(
    `id`              int(11) NOT NULL AUTO_INCREMENT,
    `log_id`          int(11) NOT NULL,
    `article_version` int(11) NOT NULL,
    `from_version`    int(11) NOT NULL,
    `patch_json`      longtext,
    `title`           varchar(255) DEFAULT NULL,
    `user_id`         int(11) DEFAULT NULL,
    `created_at`      datetime     DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `log_id_article_version` (`log_id`, `article_version`),
    KEY               `log_id` (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;


#
# Structure for table "log_draft"
#

CREATE TABLE IF NOT EXISTS `log_draft`
(
    `id`           int(11) NOT NULL AUTO_INCREMENT,
    `log_id`       int(11) NOT NULL,
    `user_id`      int(11) NOT NULL,
    `base_version` int(11) NOT NULL,
    `draft_json`   longtext NOT NULL,
    `createdAt`    datetime(3) DEFAULT NULL,
    `updatedAt`    datetime(3) DEFAULT NULL,
    `version`      bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `log_draft_article_user` (`log_id`, `user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `log_publication`
(
    `id`              int(11) NOT NULL AUTO_INCREMENT,
    `user_id`         int(11) NOT NULL,
    `publish_id`      varchar(36) NOT NULL,
    `log_id`          int(11) NOT NULL DEFAULT 0,
    `article_version` int(11) NOT NULL DEFAULT 0,
    `state`           varchar(16) NOT NULL,
    `started_at`      bigint NOT NULL,
    `createdAt`       datetime(3) DEFAULT NULL,
    `updatedAt`       datetime(3) DEFAULT NULL,
    `version`         bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `log_publication_request` (`user_id`, `publish_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

#
# Structure for table "website"
#

CREATE TABLE `website`
(
    `siteId` int(11) NOT NULL AUTO_INCREMENT,
    `name`   varchar(255)  DEFAULT NULL,
    `value`  longtext      DEFAULT NULL,
    `remark` varchar(2000) DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`siteId`),
    UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `oauth_client` (
    `clientId` varchar(64) NOT NULL,
    `name` varchar(128) NOT NULL,
    `redirectUris` longtext NOT NULL,
    `enabled` bit(1) NOT NULL DEFAULT true,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`clientId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `oauth_grant` (
    `id` varchar(64) NOT NULL,
    `userId` int(11) NOT NULL,
    `clientId` varchar(64) NOT NULL,
    `scope` varchar(512) NOT NULL,
    `resource` varchar(1024) NOT NULL,
    `authVersion` int(11) NOT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `revoked` bit(1) NOT NULL DEFAULT false,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE INDEX `oauth_grant_user` ON `oauth_grant` (`userId`);

CREATE TABLE IF NOT EXISTS `oauth_credential` (
    `hash` varchar(64) NOT NULL,
    `kind` varchar(16) NOT NULL,
    `grantId` varchar(64) DEFAULT NULL,
    `payload` longtext NOT NULL,
    `expiresAt` bigint NOT NULL,
    `used` bit(1) NOT NULL DEFAULT false,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE INDEX `oauth_credential_grant` ON `oauth_credential` (`grantId`);
CREATE INDEX `oauth_credential_expiry` ON `oauth_credential` (`expiresAt`);

CREATE UNIQUE INDEX `oauth_client_identifier` ON `oauth_client` (`clientId`);
CREATE UNIQUE INDEX `oauth_grant_identifier` ON `oauth_grant` (`id`);
CREATE UNIQUE INDEX `oauth_credential_hash` ON `oauth_credential` (`hash`);

CREATE TABLE IF NOT EXISTS `user_access_token` (
    `id` varchar(64) NOT NULL,
    `userId` int(11) NOT NULL,
    `name` varchar(128) NOT NULL,
    `tokenHash` varchar(64) NOT NULL,
    `scope` varchar(512) NOT NULL,
    `resource` varchar(2048) NOT NULL,
    `authVersion` int(11) NOT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `expiresAt` bigint NOT NULL,
    `revoked` bit(1) NOT NULL DEFAULT false,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE UNIQUE INDEX `user_access_token_hash` ON `user_access_token` (`tokenHash`);
CREATE UNIQUE INDEX `user_access_token_identifier` ON `user_access_token` (`id`);
CREATE INDEX `user_access_token_user` ON `user_access_token` (`userId`);

CREATE TABLE IF NOT EXISTS `assistant_task` (
    `id` varchar(48) NOT NULL,
    `ownerId` int NOT NULL,
    `name` varchar(160) NOT NULL,
    `nameKey` varchar(160) DEFAULT NULL,
    `type` varchar(120) NOT NULL,
    `enabled` bit(1) NOT NULL,
    `revision` bigint NOT NULL,
    `updatedBy` int DEFAULT NULL,
    `schedule` longtext NOT NULL,
    `parameters` longtext NOT NULL,
    `executionActions` longtext NOT NULL,
    `nextRunAt` datetime(3) DEFAULT NULL,
    `lastRunAt` datetime(3) DEFAULT NULL,
    `lastStatus` varchar(32) DEFAULT NULL,
    `activeRunId` varchar(80) DEFAULT NULL,
    `activeRun` longtext DEFAULT NULL,
    `leaseUntil` datetime(3) DEFAULT NULL,
    `dueAt` datetime(3) DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `assistant_task_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE INDEX `assistant_task_owner` ON `assistant_task` (`ownerId`, `id`);
CREATE INDEX `assistant_task_due` ON `assistant_task` (`dueAt`, `id`);
CREATE INDEX `assistant_task_active` ON `assistant_task` (`activeRunId`);

CREATE TABLE IF NOT EXISTS `assistant_task_run` (
    `id` varchar(80) NOT NULL,
    `taskId` varchar(48) NOT NULL,
    `ownerId` int NOT NULL,
    `taskName` varchar(160) NOT NULL,
    `taskNameKey` varchar(160) DEFAULT NULL,
    `taskType` varchar(120) NOT NULL,
    `taskRevision` bigint NOT NULL,
    `scheduledAt` datetime(3) NOT NULL,
    `startedAt` datetime(3) NOT NULL,
    `finishedAt` datetime(3) DEFAULT NULL,
    `trigger` varchar(16) NOT NULL,
    `triggeredBy` int DEFAULT NULL,
    `executionUserId` int DEFAULT NULL,
    `status` varchar(32) NOT NULL,
    `errorCode` varchar(160) DEFAULT NULL,
    `notifyOwner` bit(1) NOT NULL,
    `summary` text DEFAULT NULL,
    `planSnapshot` longtext DEFAULT NULL,
    `result` longtext DEFAULT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `assistant_task_run_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE INDEX `assistant_run_owner` ON `assistant_task_run` (`ownerId`, `startedAt`, `id`);
CREATE INDEX `assistant_run_task` ON `assistant_task_run` (`taskId`, `startedAt`, `id`);
CREATE INDEX `assistant_run_notice` ON `assistant_task_run` (`ownerId`, `notifyOwner`, `finishedAt`, `id`);
CREATE INDEX `assistant_run_retention` ON `assistant_task_run` (`status`, `finishedAt`, `id`);

CREATE TABLE IF NOT EXISTS `assistant_notice_read` (
    `id` varchar(100) NOT NULL,
    `runId` varchar(80) NOT NULL,
    `userId` int NOT NULL,
    `readAt` datetime(3) NOT NULL,
    `createdAt` datetime(3) DEFAULT NULL,
    `updatedAt` datetime(3) DEFAULT NULL,
    `version` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `assistant_notice_read_id` (`id`),
    UNIQUE KEY `assistant_notice_user_run` (`userId`, `runId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE INDEX `assistant_notice_run` ON `assistant_notice_read` (`runId`);
