/*
 Navicat Premium Data Transfer

 Source Server         : Mysql01
 Source Server Type    : MySQL
 Source Server Version : 80035
 Source Host           : localhost:3306
 Source Schema         : data_table

 Target Server Type    : MySQL
 Target Server Version : 80035
 File Encoding         : 65001

 Date: 13/04/2025 02:31:24
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bestgpr
-- ----------------------------
DROP TABLE IF EXISTS `bestgpr`;
CREATE TABLE `bestgpr`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bestgpr
-- ----------------------------
INSERT INTO `bestgpr` VALUES (1, '[0, 1, 3, 4, 5, 6, 11, 12, 14, 15, 16, 17, 25, 26, 27, 28, 31, 37, 38, 40, 41]', 21, 0.3083, 0.0509, 0.0408, 0.9712, 0.8251);

-- ----------------------------
-- Table structure for bestknn
-- ----------------------------
DROP TABLE IF EXISTS `bestknn`;
CREATE TABLE `bestknn`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bestknn
-- ----------------------------
INSERT INTO `bestknn` VALUES (1, '[0, 3, 4, 5, 6, 7, 8, 11, 17, 18, 19, 22, 23, 26, 29, 31, 33, 34, 36, 40, 41, 42]', 22, 0.5321, 0.0449, 0.0582, 0.9415, 0.7924);

-- ----------------------------
-- Table structure for bestmlr
-- ----------------------------
DROP TABLE IF EXISTS `bestmlr`;
CREATE TABLE `bestmlr`  (
  `id` int(0) NULL DEFAULT NULL,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bestmlr
-- ----------------------------
INSERT INTO `bestmlr` VALUES (1, '[1, 3, 4, 5, 6, 7, 9, 11, 13, 14, 16, 21, 23, 31, 32, 37, 38, 40, 41, 43]', 20, 0.4318, 0.0574, 0.0362, 0.9765, 0.8331);

-- ----------------------------
-- Table structure for bestsvr
-- ----------------------------
DROP TABLE IF EXISTS `bestsvr`;
CREATE TABLE `bestsvr`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bestsvr
-- ----------------------------
INSERT INTO `bestsvr` VALUES (1, '[0, 3, 4, 5, 6, 7, 8, 9, 11, 19, 20, 21, 22, 24, 25, 26, 27, 28, 31, 33, 37, 38, 39, 40]', 24, 0.6167, 0.0507, 0.0295, 0.985, 0.8355);

-- ----------------------------
-- Table structure for gpr0
-- ----------------------------
DROP TABLE IF EXISTS `gpr0`;
CREATE TABLE `gpr0`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr0
-- ----------------------------
INSERT INTO `gpr0` VALUES ('[2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 15, 16, 17, 19, 20, 23, 26, 27, 30, 31, 33, 34, 35, 36, 41, 42]', 27, 1.0722, 0.0517, 0.0848, 0.8758, 0.9524);
INSERT INTO `gpr0` VALUES ('[1, 2, 3, 4, 5, 6, 7, 9, 12, 13, 14, 16, 17, 22, 27, 30, 31, 32, 34, 35, 36, 37, 38, 41, 42]', 25, 0.8472, 0.0522, 0.0894, 0.8619, 0.9491);
INSERT INTO `gpr0` VALUES ('[0, 1, 3, 4, 5, 6, 11, 12, 14, 15, 16, 17, 25, 26, 27, 28, 31, 37, 38, 40, 41]', 21, 0.3083, 0.0509, 0.0408, 0.9712, 0.8251);
INSERT INTO `gpr0` VALUES ('[0, 1, 3, 4, 5, 6, 11, 12, 16, 17, 18, 19, 20, 22, 26, 27, 31, 33, 34, 35, 37, 39, 41, 42]', 24, 0.55, 0.0529, 0.0634, 0.9305, 0.8137);
INSERT INTO `gpr0` VALUES ('[3, 4, 5, 6, 9, 12, 15, 16, 17, 19, 20, 22, 26, 27, 28, 31, 33, 34, 35, 37, 39, 40, 42]', 23, 0.5583, 0.0493, 0.0902, 0.8595, 0.8097);

-- ----------------------------
-- Table structure for gpr1
-- ----------------------------
DROP TABLE IF EXISTS `gpr1`;
CREATE TABLE `gpr1`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr1
-- ----------------------------
INSERT INTO `gpr1` VALUES ('[0, 2, 3, 5, 6, 8, 9, 10, 11, 12, 13, 15, 16, 18, 20, 24, 25, 26, 28, 29, 30, 31, 34, 35, 37, 42]', 26, 0.8277, 0.046, 0.1103, 0.7797, 1.0452);

-- ----------------------------
-- Table structure for gpr10
-- ----------------------------
DROP TABLE IF EXISTS `gpr10`;
CREATE TABLE `gpr10`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr10
-- ----------------------------
INSERT INTO `gpr10` VALUES (1, '[1, 2, 3, 6, 10, 12, 13, 15, 16, 22, 23, 28, 30, 31, 33, 34, 35, 36, 37, 38, 42]', 21, 0.5393, 0.0468, 0.0607, 0.946, 1.127);

-- ----------------------------
-- Table structure for gpr2
-- ----------------------------
DROP TABLE IF EXISTS `gpr2`;
CREATE TABLE `gpr2`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr2
-- ----------------------------
INSERT INTO `gpr2` VALUES ('[0, 1, 3, 5, 6, 9, 10, 11, 12, 13, 15, 21, 22, 23, 27, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43]', 29, 0.9494, 0.0546, 0.0705, 0.9194, 1.1227);

-- ----------------------------
-- Table structure for gpr3
-- ----------------------------
DROP TABLE IF EXISTS `gpr3`;
CREATE TABLE `gpr3`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr3
-- ----------------------------
INSERT INTO `gpr3` VALUES ('[1, 2, 3, 6, 8, 10, 12, 16, 17, 19, 20, 22, 23, 26, 27, 28, 29, 31, 34, 35, 36, 37, 39]', 23, 0.731, 0.049, 0.0582, 0.9323, 1.1397);

-- ----------------------------
-- Table structure for gpr4
-- ----------------------------
DROP TABLE IF EXISTS `gpr4`;
CREATE TABLE `gpr4`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr4
-- ----------------------------
INSERT INTO `gpr4` VALUES ('[1, 3, 6, 8, 12, 13, 14, 15, 18, 19, 23, 25, 26, 27, 28, 31, 32, 33, 34, 35, 36, 38, 44]', 23, 0.8839, 0.0445, 0.0453, 0.9627, 1.118);

-- ----------------------------
-- Table structure for gpr5
-- ----------------------------
DROP TABLE IF EXISTS `gpr5`;
CREATE TABLE `gpr5`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr5
-- ----------------------------
INSERT INTO `gpr5` VALUES ('[0, 4, 5, 7, 8, 12, 15, 16, 19, 20, 22, 23, 26, 27, 28, 30, 31, 32, 34, 35, 36, 39, 41]', 23, 0.1833, 0.0402, 0.2306, -0.4934, 1.275);

-- ----------------------------
-- Table structure for gpr6
-- ----------------------------
DROP TABLE IF EXISTS `gpr6`;
CREATE TABLE `gpr6`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr6
-- ----------------------------
INSERT INTO `gpr6` VALUES ('[1, 3, 7, 8, 9, 10, 11, 12, 15, 16, 20, 22, 23, 25, 27, 31, 32, 34, 35, 37, 39, 40, 41, 42, 43]', 25, 0.8282, 0.052, 0.0764, 0.8772, 1.1124);

-- ----------------------------
-- Table structure for gpr7
-- ----------------------------
DROP TABLE IF EXISTS `gpr7`;
CREATE TABLE `gpr7`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr7
-- ----------------------------
INSERT INTO `gpr7` VALUES ('[2, 3, 4, 7, 8, 10, 12, 17, 19, 20, 22, 25, 27, 28, 30, 31, 34, 35, 36, 39]', 20, 0.254, 0.051, 0.0487, 0.9566, 1.0562);

-- ----------------------------
-- Table structure for gpr8
-- ----------------------------
DROP TABLE IF EXISTS `gpr8`;
CREATE TABLE `gpr8`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr8
-- ----------------------------
INSERT INTO `gpr8` VALUES ('[1, 2, 3, 4, 7, 8, 9, 10, 12, 17, 18, 20, 28, 31, 34, 35, 37, 39, 43]', 19, 0.2646, 0.0524, 0.0668, 0.8904, 1.1603);

-- ----------------------------
-- Table structure for gpr9
-- ----------------------------
DROP TABLE IF EXISTS `gpr9`;
CREATE TABLE `gpr9`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gpr9
-- ----------------------------
INSERT INTO `gpr9` VALUES ('[6, 10, 11, 13, 15, 16, 17, 20, 23, 26, 28, 29, 30, 31, 34, 35, 36, 37, 38, 42, 43, 44]', 22, 0.1492, 0.0747, 0.0483, 0.9651, 1.0664);

-- ----------------------------
-- Table structure for knn0
-- ----------------------------
DROP TABLE IF EXISTS `knn0`;
CREATE TABLE `knn0`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn0
-- ----------------------------
INSERT INTO `knn0` VALUES ('[3, 4, 5, 6, 8, 9, 11, 14, 15, 17, 19, 22, 25, 26, 27, 28, 29, 30, 31, 34, 37, 39, 40, 43, 44]', 25, 0.9821, 0.0469, 0.1079, 0.7991, 0.8439);
INSERT INTO `knn0` VALUES ('[0, 3, 4, 5, 6, 7, 8, 11, 17, 18, 19, 22, 23, 26, 29, 31, 33, 34, 36, 40, 41, 42]', 22, 0.5321, 0.0449, 0.0582, 0.9415, 0.7924);
INSERT INTO `knn0` VALUES ('[0, 2, 3, 4, 5, 6, 8, 12, 13, 15, 17, 20, 22, 24, 26, 27, 29, 31, 34, 38, 44]', 21, 0.2308, 0.05, 0.0599, 0.938, 0.7804);
INSERT INTO `knn0` VALUES ('[0, 1, 3, 4, 5, 6, 7, 9, 11, 15, 17, 22, 24, 25, 26, 27, 31, 33, 34, 36, 37, 39, 41, 44]', 24, 0.8321, 0.0531, 0.1084, 0.7971, 0.8014);
INSERT INTO `knn0` VALUES ('[1, 2, 3, 4, 5, 6, 9, 11, 13, 15, 17, 19, 20, 23, 24, 27, 28, 32, 33, 34, 35, 42]', 22, 0.5551, 0.0581, 0.0682, 0.9196, 0.8955);

-- ----------------------------
-- Table structure for knn1
-- ----------------------------
DROP TABLE IF EXISTS `knn1`;
CREATE TABLE `knn1`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn1
-- ----------------------------
INSERT INTO `knn1` VALUES ('[3, 8, 10, 12, 14, 15, 16, 18, 22, 25, 26, 34, 35, 37, 38, 39, 41, 43]', 18, 0.4872, 0.0494, 0.0479, 0.9653, 0.9899);

-- ----------------------------
-- Table structure for knn10
-- ----------------------------
DROP TABLE IF EXISTS `knn10`;
CREATE TABLE `knn10`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn10
-- ----------------------------
INSERT INTO `knn10` VALUES (1, '[0, 1, 5, 6, 7, 8, 9, 12, 14, 15, 16, 18, 20, 23, 26, 28, 31, 32, 33, 34, 36, 38, 42, 44]', 24, 0.8366, 0.0447, 0.0825, 0.8767, 1.1082);
INSERT INTO `knn10` VALUES (2, '[1, 2, 4, 5, 6, 8, 10, 11, 14, 16, 18, 21, 22, 24, 25, 26, 27, 28, 30, 31, 32, 33, 35, 36, 37]', 25, 0.4875, 0.0473, 0.049, 0.9611, 1.1039);
INSERT INTO `knn10` VALUES (3, '[0, 2, 3, 8, 10, 11, 15, 16, 17, 20, 22, 23, 24, 27, 29, 30, 31, 34, 35, 36, 38, 40, 42, 44]', 24, 0.4701, 0.0503, 0.0731, 0.8933, 0.9804);
INSERT INTO `knn10` VALUES (4, '[0, 3, 6, 7, 9, 10, 11, 13, 14, 15, 16, 17, 19, 20, 23, 24, 26, 27, 28, 30, 31, 32, 36, 37, 39, 42, 43]', 27, 0.4485, 0.0704, 0.0692, 0.9128, 1.2581);
INSERT INTO `knn10` VALUES (5, '[1, 3, 4, 7, 9, 11, 12, 13, 14, 17, 19, 20, 26, 27, 28, 29, 31, 32, 36, 38, 39, 40, 41, 42, 43]', 25, 1.0256, 0.0478, 0.1207, 0.5911, 1.2303);
INSERT INTO `knn10` VALUES (6, '[0, 1, 2, 6, 8, 12, 13, 16, 17, 18, 19, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42]', 27, 1.003, 0.0372, 0.0549, 0.9368, 1.098);
INSERT INTO `knn10` VALUES (7, '[3, 6, 8, 9, 10, 11, 12, 13, 14, 15, 20, 23, 24, 25, 26, 27, 28, 29, 31, 35, 36, 38, 40, 42, 43, 44]', 26, 0.5994, 0.0736, 0.036, 0.9762, 1.408);
INSERT INTO `knn10` VALUES (8, '[1, 4, 6, 8, 10, 12, 15, 16, 19, 20, 23, 26, 27, 28, 31, 32, 33, 36, 37, 39]', 20, 0.5618, 0.0527, 0.0444, 0.9515, 1.1193);
INSERT INTO `knn10` VALUES (9, '[0, 2, 5, 6, 7, 8, 9, 11, 14, 15, 16, 17, 21, 23, 24, 26, 28, 30, 33, 35, 36, 37, 43, 44]', 24, 0.3927, 0.0755, 2.318, -79.4702, 1.1948);
INSERT INTO `knn10` VALUES (10, '[3, 4, 9, 10, 11, 12, 15, 16, 21, 22, 25, 27, 28, 30, 31, 32, 34, 36, 37, 40, 43, 44]', 22, 0.3595, 0.0478, 0.0986, 0.8572, 1.3057);

-- ----------------------------
-- Table structure for knn2
-- ----------------------------
DROP TABLE IF EXISTS `knn2`;
CREATE TABLE `knn2`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn2
-- ----------------------------
INSERT INTO `knn2` VALUES ('[0, 6, 7, 17, 20, 21, 22, 25, 28, 29, 31, 32, 36, 41, 42, 44]', 16, 0.1714, 0.0483, 0.216, 0.0671, 0.9823);

-- ----------------------------
-- Table structure for knn3
-- ----------------------------
DROP TABLE IF EXISTS `knn3`;
CREATE TABLE `knn3`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn3
-- ----------------------------
INSERT INTO `knn3` VALUES ('[1, 4, 9, 10, 13, 18, 19, 21, 26, 27, 30, 31, 32, 33, 34, 35, 36, 37, 40, 41, 43]', 21, 0.2576, 0.0663, 0.0573, 0.9402, 0.9075);

-- ----------------------------
-- Table structure for knn4
-- ----------------------------
DROP TABLE IF EXISTS `knn4`;
CREATE TABLE `knn4`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn4
-- ----------------------------
INSERT INTO `knn4` VALUES ('[0, 2, 7, 9, 11, 12, 18, 19, 21, 22, 23, 24, 26, 28, 30, 31, 35, 36, 37, 38]', 20, 0.5192, 0.0495, 0.0771, 0.8332, 0.5835);

-- ----------------------------
-- Table structure for knn5
-- ----------------------------
DROP TABLE IF EXISTS `knn5`;
CREATE TABLE `knn5`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn5
-- ----------------------------
INSERT INTO `knn5` VALUES ('[1, 4, 6, 8, 10, 13, 15, 18, 19, 24, 25, 26, 27, 28, 31, 32, 33, 34, 35, 36, 42, 43]', 22, 0.5667, 0.0517, 0.0494, 0.9488, 0.7988);

-- ----------------------------
-- Table structure for knn6
-- ----------------------------
DROP TABLE IF EXISTS `knn6`;
CREATE TABLE `knn6`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn6
-- ----------------------------
INSERT INTO `knn6` VALUES ('[2, 3, 6, 8, 9, 11, 12, 13, 22, 23, 25, 26, 27, 29, 31, 34, 35, 36, 39, 42, 43, 44]', 22, 0.1467, 0.0473, 0.0492, 0.9556, 0.7692);

-- ----------------------------
-- Table structure for knn7
-- ----------------------------
DROP TABLE IF EXISTS `knn7`;
CREATE TABLE `knn7`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn7
-- ----------------------------
INSERT INTO `knn7` VALUES ('[0, 6, 8, 10, 12, 14, 15, 18, 19, 20, 22, 23, 26, 30, 31, 32, 33, 34, 35, 36, 37, 40, 42, 44]', 24, 0.3729, 0.0564, 0.0369, 0.9664, 0.8704);

-- ----------------------------
-- Table structure for knn8
-- ----------------------------
DROP TABLE IF EXISTS `knn8`;
CREATE TABLE `knn8`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn8
-- ----------------------------
INSERT INTO `knn8` VALUES ('[4, 6, 9, 10, 11, 12, 13, 15, 16, 23, 24, 26, 27, 28, 33, 36, 37]', 17, 0.04, 0.0739, 0.0464, 0.9677, 0.7405);

-- ----------------------------
-- Table structure for knn9
-- ----------------------------
DROP TABLE IF EXISTS `knn9`;
CREATE TABLE `knn9`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn9
-- ----------------------------
INSERT INTO `knn9` VALUES ('[2, 6, 8, 9, 11, 12, 14, 16, 17, 21, 22, 25, 26, 30, 31, 32, 34, 36, 39, 40, 41, 43, 44]', 23, 0.7381, 0.0504, 0.0692, 0.9297, 0.8887);

-- ----------------------------
-- Table structure for mlr0
-- ----------------------------
DROP TABLE IF EXISTS `mlr0`;
CREATE TABLE `mlr0`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr0
-- ----------------------------
INSERT INTO `mlr0` VALUES ('[1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 15, 16, 19, 22, 24, 28, 29, 30, 31, 33, 35, 36, 39, 40, 41, 43]', 28, 0.8485, 0.0593, 0.0401, 0.9713, 0.9196);
INSERT INTO `mlr0` VALUES ('[1, 3, 4, 5, 6, 7, 8, 11, 12, 13, 17, 18, 21, 24, 26, 27, 31, 32, 35, 36, 40, 43]', 22, 0.2222, 0.0548, 0.072, 0.9074, 0.8157);
INSERT INTO `mlr0` VALUES ('[1, 2, 3, 4, 5, 6, 7, 11, 16, 17, 18, 20, 26, 28, 31, 32, 35, 36, 38, 39, 40]', 21, 0.4545, 0.0566, 0.0683, 0.9167, 0.773);
INSERT INTO `mlr0` VALUES ('[1, 3, 4, 5, 6, 7, 9, 11, 13, 14, 16, 21, 23, 31, 32, 37, 38, 40, 41, 43]', 20, 0.4318, 0.0574, 0.0362, 0.9765, 0.8331);
INSERT INTO `mlr0` VALUES ('[0, 1, 2, 3, 4, 5, 6, 7, 11, 12, 13, 16, 21, 22, 27, 31, 32, 33, 38, 39, 40, 41, 43]', 23, 0.6944, 0.0633, 0.0404, 0.9709, 0.9118);

-- ----------------------------
-- Table structure for mlr1
-- ----------------------------
DROP TABLE IF EXISTS `mlr1`;
CREATE TABLE `mlr1`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr1
-- ----------------------------
INSERT INTO `mlr1` VALUES ('[3, 4, 5, 6, 8, 9, 11, 12, 14, 15, 16, 17, 18, 21, 22, 25, 29, 30, 31, 34, 36, 37, 40, 42, 44]', 25, 0.7115, 0.048, 0.0543, 0.949, 0.9367);

-- ----------------------------
-- Table structure for mlr10
-- ----------------------------
DROP TABLE IF EXISTS `mlr10`;
CREATE TABLE `mlr10`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr10
-- ----------------------------
INSERT INTO `mlr10` VALUES (1, '[4, 5, 6, 7, 8, 9, 12, 13, 14, 16, 18, 19, 23, 26, 27, 29, 30, 31, 32, 34, 35, 36, 37, 38, 39, 40, 41, 44]', 28, 0.6667, 0.0486, 0.0975, 0.8279, 0.7678);
INSERT INTO `mlr10` VALUES (2, '[0, 2, 6, 8, 10, 12, 15, 16, 17, 20, 22, 23, 26, 29, 30, 31, 33, 34, 35, 36, 37, 39, 41, 43, 44]', 25, 0.3838, 0.0463, 0.0571, 0.9472, 1.0496);
INSERT INTO `mlr10` VALUES (3, '[2, 3, 6, 7, 9, 11, 12, 14, 15, 17, 19, 20, 21, 23, 26, 27, 29, 30, 32, 36, 37, 38, 43]', 23, 0.4762, 0.0588, 0.1015, 0.794, 1.0345);
INSERT INTO `mlr10` VALUES (4, '[1, 3, 5, 6, 7, 12, 13, 14, 16, 17, 22, 24, 26, 27, 28, 29, 31, 32, 34, 35, 36, 37, 39, 40, 42]', 25, 0.8841, 0.0451, 0.0557, 0.9436, 1.0704);
INSERT INTO `mlr10` VALUES (5, '[0, 1, 2, 4, 5, 6, 11, 12, 13, 14, 15, 22, 24, 26, 28, 29, 30, 31, 32, 34, 36, 37, 39, 40, 41, 42, 44]', 27, 1.0897, 0.0516, 0.1052, 0.6889, 0.9601);
INSERT INTO `mlr10` VALUES (6, '[0, 3, 5, 6, 7, 8, 9, 11, 12, 13, 14, 22, 23, 24, 26, 28, 32, 35, 36, 37, 39, 40, 41, 44]', 24, 1.0375, 0.0463, 0.1026, 0.7787, 0.9779);
INSERT INTO `mlr10` VALUES (7, '[1, 2, 6, 7, 9, 10, 12, 13, 14, 21, 22, 23, 28, 29, 31, 32, 34, 35, 36, 37, 38, 40, 41, 43]', 24, 0.604, 0.0579, 0.0542, 0.9461, 1.0355);
INSERT INTO `mlr10` VALUES (8, '[2, 3, 6, 7, 8, 9, 10, 12, 13, 15, 16, 17, 18, 21, 22, 24, 28, 31, 32, 33, 34, 35, 37, 38, 42]', 25, 0.1562, 0.0621, 0.0743, 0.8641, 1.0582);
INSERT INTO `mlr10` VALUES (9, '[0, 4, 8, 11, 12, 13, 14, 19, 20, 22, 24, 26, 27, 28, 29, 31, 32, 33, 34, 37, 42, 43]', 22, 0.8273, 0.0431, 0.0541, 0.9562, 1.0207);
INSERT INTO `mlr10` VALUES (10, '[2, 3, 6, 7, 8, 14, 15, 16, 19, 22, 29, 31, 32, 34, 35, 36, 37, 39, 41, 42, 43, 44]', 22, 0.7462, 0.0498, 0.1021, 0.8468, 0.9535);

-- ----------------------------
-- Table structure for mlr2
-- ----------------------------
DROP TABLE IF EXISTS `mlr2`;
CREATE TABLE `mlr2`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr2
-- ----------------------------
INSERT INTO `mlr2` VALUES ('[4, 6, 12, 13, 16, 17, 20, 21, 22, 23, 28, 30, 31, 32, 34, 36, 37, 40, 43, 44]', 20, 0.4131, 0.0537, 0.1142, 0.7393, 1.397);

-- ----------------------------
-- Table structure for mlr3
-- ----------------------------
DROP TABLE IF EXISTS `mlr3`;
CREATE TABLE `mlr3`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr3
-- ----------------------------
INSERT INTO `mlr3` VALUES ('[1, 2, 3, 6, 7, 9, 10, 14, 16, 21, 24, 25, 28, 29, 30, 31, 32, 33, 37, 38, 42]', 21, 0.3755, 0.0616, 0.0544, 0.9461, 1.303);

-- ----------------------------
-- Table structure for mlr4
-- ----------------------------
DROP TABLE IF EXISTS `mlr4`;
CREATE TABLE `mlr4`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr4
-- ----------------------------
INSERT INTO `mlr4` VALUES ('[0, 1, 3, 5, 7, 8, 10, 11, 12, 14, 17, 19, 21, 22, 24, 26, 27, 28, 29, 31, 33, 34, 37, 38, 40]', 25, 0.859, 0.0493, 0.0847, 0.7984, 1.3163);

-- ----------------------------
-- Table structure for mlr5
-- ----------------------------
DROP TABLE IF EXISTS `mlr5`;
CREATE TABLE `mlr5`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr5
-- ----------------------------
INSERT INTO `mlr5` VALUES ('[0, 3, 5, 7, 8, 9, 13, 19, 22, 23, 24, 31, 32, 33, 35, 37, 39, 40, 41, 42]', 20, 0.5733, 0.0532, 0.0821, 0.8585, 1.1684);

-- ----------------------------
-- Table structure for mlr6
-- ----------------------------
DROP TABLE IF EXISTS `mlr6`;
CREATE TABLE `mlr6`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr6
-- ----------------------------
INSERT INTO `mlr6` VALUES ('[1, 2, 4, 5, 6, 7, 8, 10, 15, 20, 22, 23, 26, 27, 28, 29, 30, 31, 32, 34, 35, 36, 37, 39, 41, 43, 44]', 27, 0.844, 0.0579, 0.0663, 0.9194, 1.1641);

-- ----------------------------
-- Table structure for mlr7
-- ----------------------------
DROP TABLE IF EXISTS `mlr7`;
CREATE TABLE `mlr7`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr7
-- ----------------------------
INSERT INTO `mlr7` VALUES ('[1, 2, 6, 7, 10, 11, 12, 13, 14, 15, 17, 18, 21, 25, 26, 27, 30, 32, 33, 37, 38, 39, 42]', 23, 0.151, 0.0645, 0.0791, 0.8463, 1.4501);

-- ----------------------------
-- Table structure for mlr8
-- ----------------------------
DROP TABLE IF EXISTS `mlr8`;
CREATE TABLE `mlr8`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr8
-- ----------------------------
INSERT INTO `mlr8` VALUES ('[2, 4, 6, 10, 11, 12, 13, 15, 17, 21, 22, 27, 28, 29, 31, 34, 37, 39, 42]', 19, 0.4348, 0.05, 0.0545, 0.9555, 0.9614);

-- ----------------------------
-- Table structure for mlr9
-- ----------------------------
DROP TABLE IF EXISTS `mlr9`;
CREATE TABLE `mlr9`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr9
-- ----------------------------
INSERT INTO `mlr9` VALUES ('[1, 5, 6, 7, 8, 9, 12, 13, 15, 16, 17, 22, 25, 26, 27, 29, 31, 32, 33, 35, 36, 37, 43, 44]', 24, 0.7103, 0.0568, 0.079, 0.9084, 0.9985);

-- ----------------------------
-- Table structure for svr0
-- ----------------------------
DROP TABLE IF EXISTS `svr0`;
CREATE TABLE `svr0`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr0
-- ----------------------------
INSERT INTO `svr0` VALUES ('[3, 4, 5, 6, 9, 12, 15, 17, 18, 19, 20, 22, 25, 26, 27, 28, 31, 32, 33, 35, 37, 38, 40, 43, 44]', 25, 0.375, 0.0563, 0.0758, 0.9008, 1.1577);
INSERT INTO `svr0` VALUES ('[0, 1, 2, 3, 4, 5, 6, 7, 9, 11, 15, 17, 19, 20, 25, 26, 28, 29, 30, 31, 33, 37, 38, 40, 41, 42]', 26, 0.6083, 0.0708, 0.1071, 0.8018, 0.909);
INSERT INTO `svr0` VALUES ('[0, 3, 4, 5, 6, 7, 8, 9, 11, 19, 20, 21, 22, 24, 25, 26, 27, 28, 31, 33, 37, 38, 39, 40]', 24, 0.6167, 0.0507, 0.0295, 0.985, 0.8355);
INSERT INTO `svr0` VALUES ('[3, 4, 5, 6, 7, 8, 9, 13, 16, 17, 18, 19, 20, 25, 26, 28, 29, 31, 32, 35, 36, 37, 44]', 23, 0.4667, 0.0468, 0.0767, 0.8984, 1.0677);
INSERT INTO `svr0` VALUES ('[0, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 15, 17, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 35, 37, 39, 40, 41, 42, 44]', 32, 0.7417, 0.0581, 0.1331, 0.6942, 0.8248);

-- ----------------------------
-- Table structure for svr1
-- ----------------------------
DROP TABLE IF EXISTS `svr1`;
CREATE TABLE `svr1`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr1
-- ----------------------------

-- ----------------------------
-- Table structure for svr10
-- ----------------------------
DROP TABLE IF EXISTS `svr10`;
CREATE TABLE `svr10`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr10
-- ----------------------------
INSERT INTO `svr10` VALUES (1, '[2, 6, 12, 14, 15, 16, 22, 24, 25, 26, 31, 33, 36, 37, 39, 40, 44]', 17, 0.5128, 0.0473, 0.0758, 0.9156, 0.8637);

-- ----------------------------
-- Table structure for svr2
-- ----------------------------
DROP TABLE IF EXISTS `svr2`;
CREATE TABLE `svr2`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr2
-- ----------------------------
INSERT INTO `svr2` VALUES ('[0, 6, 8, 13, 15, 17, 18, 19, 20, 23, 25, 26, 30, 31, 34, 36, 37, 39, 44]', 19, 0.2667, 0.0562, 0.0513, 0.9574, 1.0176);

-- ----------------------------
-- Table structure for svr3
-- ----------------------------
DROP TABLE IF EXISTS `svr3`;
CREATE TABLE `svr3`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr3
-- ----------------------------
INSERT INTO `svr3` VALUES ('[0, 1, 4, 8, 9, 10, 13, 15, 16, 19, 20, 21, 25, 29, 30, 31, 35, 36, 37, 39, 40, 41, 43]', 23, 0.6549, 0.0519, 0.1429, 0.5915, 1.1121);

-- ----------------------------
-- Table structure for svr4
-- ----------------------------
DROP TABLE IF EXISTS `svr4`;
CREATE TABLE `svr4`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr4
-- ----------------------------
INSERT INTO `svr4` VALUES ('[3, 4, 7, 8, 9, 11, 12, 19, 24, 25, 29, 30, 31, 32, 33, 35, 36, 37, 38, 44]', 20, 0.3068, 0.0605, 0.0634, 0.9269, 1.1112);

-- ----------------------------
-- Table structure for svr5
-- ----------------------------
DROP TABLE IF EXISTS `svr5`;
CREATE TABLE `svr5`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr5
-- ----------------------------
INSERT INTO `svr5` VALUES ('[0, 6, 11, 13, 14, 20, 21, 22, 23, 24, 26, 28, 29, 30, 31, 32, 36, 37, 38, 39, 40, 41, 44]', 23, 0.641, 0.0502, 0.0796, 0.822, 0.7594);

-- ----------------------------
-- Table structure for svr6
-- ----------------------------
DROP TABLE IF EXISTS `svr6`;
CREATE TABLE `svr6`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr6
-- ----------------------------
INSERT INTO `svr6` VALUES ('[0, 3, 4, 6, 7, 8, 13, 14, 17, 20, 21, 29, 31, 32, 33, 34, 35, 36, 37, 38, 43, 44]', 22, 0.3808, 0.0425, 0.0805, 0.8639, 1.1627);

-- ----------------------------
-- Table structure for svr7
-- ----------------------------
DROP TABLE IF EXISTS `svr7`;
CREATE TABLE `svr7`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr7
-- ----------------------------
INSERT INTO `svr7` VALUES ('[1, 3, 4, 5, 6, 8, 9, 14, 18, 22, 28, 31, 32, 33, 34, 35, 36, 37]', 18, 0.4727, 0.0513, 0.0501, 0.9541, 1.0722);

-- ----------------------------
-- Table structure for svr8
-- ----------------------------
DROP TABLE IF EXISTS `svr8`;
CREATE TABLE `svr8`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr8
-- ----------------------------
INSERT INTO `svr8` VALUES ('[3, 6, 7, 8, 13, 18, 19, 22, 23, 24, 25, 26, 28, 32, 34, 35, 36, 37, 39, 40, 42, 43, 44]', 23, 0.1944, 0.0525, 0.0626, 0.9035, 1.048);

-- ----------------------------
-- Table structure for svr9
-- ----------------------------
DROP TABLE IF EXISTS `svr9`;
CREATE TABLE `svr9`  (
  `Features` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL,
  `Length` tinyint(0) NULL DEFAULT NULL,
  `Score` double NULL DEFAULT NULL,
  `CV_RMSE` double NULL DEFAULT NULL,
  `RMSE` double NULL DEFAULT NULL,
  `R2` double NULL DEFAULT NULL,
  `Time` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_unicode_520_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of svr9
-- ----------------------------
INSERT INTO `svr9` VALUES ('[0, 3, 5, 6, 11, 12, 13, 24, 25, 26, 28, 30, 31, 32, 34, 37, 38, 40]', 18, 0.505, 0.0465, 0.0838, 0.8948, 0.9598);

SET FOREIGN_KEY_CHECKS = 1;
