/*
 Navicat Premium Data Transfer

 Source Server         : Mysql01
 Source Server Type    : MySQL
 Source Server Version : 80035
 Source Host           : localhost:3306
 Source Schema         : rule

 Target Server Type    : MySQL
 Target Server Version : 80035
 File Encoding         : 65001

 Date: 13/04/2025 02:32:13
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for knn_data
-- ----------------------------
DROP TABLE IF EXISTS `knn_data`;
CREATE TABLE `knn_data`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `formula` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn_data
-- ----------------------------
INSERT INTO `knn_data` VALUES (1, 'Na12Ta3Al9P18O72');
INSERT INTO `knn_data` VALUES (2, 'Na20.94Cr9Co3P18O72');
INSERT INTO `knn_data` VALUES (3, 'Na12.006Fe6Sn6P18O72');
INSERT INTO `knn_data` VALUES (4, 'Na7.566Ti10.176Al1.824P18O72');
INSERT INTO `knn_data` VALUES (5, 'Na6.558Hf11.448Al0.552P18O72');
INSERT INTO `knn_data` VALUES (6, 'Na24Zr12Si18O72');
INSERT INTO `knn_data` VALUES (7, 'Na24Zr12Si18O72');
INSERT INTO `knn_data` VALUES (8, 'Na24Zr12Si18O72');
INSERT INTO `knn_data` VALUES (9, 'Na20.94Cr9Co3P18O72');
INSERT INTO `knn_data` VALUES (10, 'Na11.994Fe6Sn6P18O72');
INSERT INTO `knn_data` VALUES (11, 'Na24Fe6Ni6P18O72');
INSERT INTO `knn_data` VALUES (12, 'Na17.994Mg6Zr6P18O72');
INSERT INTO `knn_data` VALUES (13, 'Na18.006Zr6Ni6P18O72');
INSERT INTO `knn_data` VALUES (14, 'Na16.74Cr12P18O72');
INSERT INTO `knn_data` VALUES (15, 'Na6Zr12As9P9O72');
INSERT INTO `knn_data` VALUES (16, 'Na6Zr12V2.394P15.606O72');
INSERT INTO `knn_data` VALUES (17, 'Na6Zr12P18O72');
INSERT INTO `knn_data` VALUES (18, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (19, 'Na6Ce1.2Zr10.8P18O72');
INSERT INTO `knn_data` VALUES (20, 'Na6Zr10.8P18Se1.2O72');
INSERT INTO `knn_data` VALUES (21, 'Na7.8Zr10.992P18O72');
INSERT INTO `knn_data` VALUES (22, 'Na17.88Cr12P18O72');
INSERT INTO `knn_data` VALUES (23, 'Na17.46Cr12P18O72');
INSERT INTO `knn_data` VALUES (24, 'Na17.736Cr12P18O72');
INSERT INTO `knn_data` VALUES (25, 'Na19.32Zr12Si13.5P4.5O72');
INSERT INTO `knn_data` VALUES (26, 'Na14.94Zr10.8Sc1.2Si7.74P10.26O72');
INSERT INTO `knn_data` VALUES (27, 'Na6Mo12P18O72');
INSERT INTO `knn_data` VALUES (28, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (29, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (30, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (31, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (32, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (33, 'Na18Sc12P18O72');
INSERT INTO `knn_data` VALUES (34, 'Na17.1006Sc12Si0.5994P17.4006O72');
INSERT INTO `knn_data` VALUES (35, 'Na17.94Sc12Si1.2006P16.7994O72');
INSERT INTO `knn_data` VALUES (36, 'Na18.18Sc12Si1.8P16.2O72');
INSERT INTO `knn_data` VALUES (37, 'Na18.24Sc12Si2.3994P15.6006O72');
INSERT INTO `knn_data` VALUES (38, 'Na20.04Sc12Si3.0006P14.9994O72');
INSERT INTO `knn_data` VALUES (39, 'Na20.04Sc12Si3.6P14.4O72');
INSERT INTO `knn_data` VALUES (40, 'Na21.06Sc12Si4.8006P13.1994O72');
INSERT INTO `knn_data` VALUES (41, 'Na17.988V12P18O72');
INSERT INTO `knn_data` VALUES (42, 'Na16.56Ti5.976Mn5.976P18O72');
INSERT INTO `knn_data` VALUES (43, 'Na24Fe12P18O72');
INSERT INTO `knn_data` VALUES (44, 'Na20.442Mn2.4108Fe9.5892P18O72');
INSERT INTO `knn_data` VALUES (45, 'Na6Ti12P18O72');
INSERT INTO `knn_data` VALUES (46, 'Na7.2006Ti10.8Al1.2P18O72');
INSERT INTO `knn_data` VALUES (47, 'Na8.3994Ti9.6Al2.4P18O72');
INSERT INTO `knn_data` VALUES (48, 'Na9.6Ti8.4Al3.6P18O72');
INSERT INTO `knn_data` VALUES (49, 'Na10.8006Ti7.2Al4.8P18O72');
INSERT INTO `knn_data` VALUES (50, 'Na11.4Ti6.6Al5.4P18O72');
INSERT INTO `knn_data` VALUES (51, 'Na18.534Zr10.692Si7.434P10.566O72');
INSERT INTO `knn_data` VALUES (52, 'Na4.0002Co3Mo22.332O72');
INSERT INTO `knn_data` VALUES (53, 'Na24Zr12Si18O72');
INSERT INTO `knn_data` VALUES (54, 'Na24Zr12Si18O72');
INSERT INTO `knn_data` VALUES (55, 'Na6Ti12As18O72');
INSERT INTO `knn_data` VALUES (56, 'Na23.99976Mg5.99976Fe5.99976P18O72');
INSERT INTO `knn_data` VALUES (57, 'Na6Zr12P18O72');
INSERT INTO `knn_data` VALUES (58, 'Na18.18Zr12Si12.24P5.76O72');
INSERT INTO `knn_data` VALUES (59, 'Na18.894Zr12Si12.906P5.094O72');
INSERT INTO `knn_data` VALUES (60, 'Na19.566Zr12Si13.536P4.464O72');
INSERT INTO `knn_data` VALUES (61, 'Na20.202Zr12Si14.22P3.78O72');
INSERT INTO `knn_data` VALUES (62, 'Na17.994Sc12P18O72');
INSERT INTO `knn_data` VALUES (63, 'Na17.88Sc12P18O72');
INSERT INTO `knn_data` VALUES (64, 'Na6.6156Zr12Si0.666P17.334O72');
INSERT INTO `knn_data` VALUES (65, 'Na6.864Zr12Si0.666P17.334O72');
INSERT INTO `knn_data` VALUES (66, 'Na7.044Zr12Si0.666P17.334O72');
INSERT INTO `knn_data` VALUES (67, 'Na6.648Zr12Si0.666P17.334O72');
INSERT INTO `knn_data` VALUES (68, 'Na3Nb12P18O72');
INSERT INTO `knn_data` VALUES (69, 'Na6Ti6Sn6P18O72');
INSERT INTO `knn_data` VALUES (70, 'Na6Sn12P18O72');
INSERT INTO `knn_data` VALUES (71, 'Na6Sn12P18O72');
INSERT INTO `knn_data` VALUES (72, 'Na6Zr6Nb6P18O72');
INSERT INTO `knn_data` VALUES (73, 'Na19.512Zr11.664Si12.006P5.994O72');
INSERT INTO `knn_data` VALUES (74, 'Na19.548Zr11.628Si12.006P5.994O72');
INSERT INTO `knn_data` VALUES (75, 'Na18.006Sc12P18O72');
INSERT INTO `knn_data` VALUES (76, 'Na18.006Sc12P18O72');
INSERT INTO `knn_data` VALUES (77, 'Na18.06Fe12P18O72');
INSERT INTO `knn_data` VALUES (78, 'Na6Ti12As1.8P16.2O72');
INSERT INTO `knn_data` VALUES (79, 'Na6Zr12P18O72');
INSERT INTO `knn_data` VALUES (80, 'Na6Zr12As18O72');
INSERT INTO `knn_data` VALUES (81, 'Na12Ti6Fe6P18O72');
INSERT INTO `knn_data` VALUES (82, 'Na12.06Ti6Cr6P18O72');
INSERT INTO `knn_data` VALUES (83, 'NaZr2(MoO4)0.1(PO4)2.9');
INSERT INTO `knn_data` VALUES (84, 'Na3VCr(PO4)3');
INSERT INTO `knn_data` VALUES (85, 'Na3MnZr(PO4)3');
INSERT INTO `knn_data` VALUES (86, NULL);

-- ----------------------------
-- Table structure for knn_tree
-- ----------------------------
DROP TABLE IF EXISTS `knn_tree`;
CREATE TABLE `knn_tree`  (
  `element1` int(0) NULL DEFAULT NULL,
  `element2` int(0) NULL DEFAULT NULL,
  `distance` int(0) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of knn_tree
-- ----------------------------
INSERT INTO `knn_tree` VALUES (47, 48, 0);
INSERT INTO `knn_tree` VALUES (5, 52, 0);
INSERT INTO `knn_tree` VALUES (34, 35, 0);
INSERT INTO `knn_tree` VALUES (1, 8, 0);
INSERT INTO `knn_tree` VALUES (11, 61, 0);
INSERT INTO `knn_tree` VALUES (49, 0, 0);
INSERT INTO `knn_tree` VALUES (45, 46, 0);
INSERT INTO `knn_tree` VALUES (62, 4, 0);
INSERT INTO `knn_tree` VALUES (27, 28, 0);
INSERT INTO `knn_tree` VALUES (56, 78, 0);
INSERT INTO `knn_tree` VALUES (21, 83, 0);
INSERT INTO `knn_tree` VALUES (53, 1, 0);
INSERT INTO `knn_tree` VALUES (40, 76, 0);
INSERT INTO `knn_tree` VALUES (32, 7, 0);
INSERT INTO `knn_tree` VALUES (3, 44, 0);
INSERT INTO `knn_tree` VALUES (16, 9, 0);
INSERT INTO `knn_tree` VALUES (81, 14, 0);
INSERT INTO `knn_tree` VALUES (18, 19, 0);
INSERT INTO `knn_tree` VALUES (5, 6, 0);
INSERT INTO `knn_tree` VALUES (22, 10, 0);
INSERT INTO `knn_tree` VALUES (57, 59, 0);
INSERT INTO `knn_tree` VALUES (29, 30, 0);
INSERT INTO `knn_tree` VALUES (4, 15, 0);
INSERT INTO `knn_tree` VALUES (3, 12, 0);
INSERT INTO `knn_tree` VALUES (17, 8, 0);
INSERT INTO `knn_tree` VALUES (36, 2, 0);
INSERT INTO `knn_tree` VALUES (55, 19, 0);
INSERT INTO `knn_tree` VALUES (16, 24, 0);
INSERT INTO `knn_tree` VALUES (68, 80, 0);
INSERT INTO `knn_tree` VALUES (10, 23, 0);
INSERT INTO `knn_tree` VALUES (31, 21, 0);
INSERT INTO `knn_tree` VALUES (74, 13, 0);
INSERT INTO `knn_tree` VALUES (26, 29, 0);
INSERT INTO `knn_tree` VALUES (41, 43, 0);
INSERT INTO `knn_tree` VALUES (9, 26, 0);
INSERT INTO `knn_tree` VALUES (13, 67, 0);
INSERT INTO `knn_tree` VALUES (27, 28, 0);
INSERT INTO `knn_tree` VALUES (20, 75, 0);
INSERT INTO `knn_tree` VALUES (71, 22, 0);
INSERT INTO `knn_tree` VALUES (54, 18, 0);
INSERT INTO `knn_tree` VALUES (42, 33, 0);
INSERT INTO `knn_tree` VALUES (12, 38, 0);
INSERT INTO `knn_tree` VALUES (36, 39, 0);
INSERT INTO `knn_tree` VALUES (32, 35, 0);
INSERT INTO `knn_tree` VALUES (39, 25, 0);
INSERT INTO `knn_tree` VALUES (2, 34, 0);
INSERT INTO `knn_tree` VALUES (79, 41, 0);
INSERT INTO `knn_tree` VALUES (30, 43, 1);
INSERT INTO `knn_tree` VALUES (31, 46, 1);
INSERT INTO `knn_tree` VALUES (69, 47, 1);
INSERT INTO `knn_tree` VALUES (7, 11, 1);
INSERT INTO `knn_tree` VALUES (42, 45, 1);
INSERT INTO `knn_tree` VALUES (14, 15, 1);
INSERT INTO `knn_tree` VALUES (17, 40, 1);
INSERT INTO `knn_tree` VALUES (0, 51, 1);
INSERT INTO `knn_tree` VALUES (25, 72, 1);
INSERT INTO `knn_tree` VALUES (6, 50, 1);
INSERT INTO `knn_tree` VALUES (49, 54, 1);
INSERT INTO `knn_tree` VALUES (63, 66, 1);
INSERT INTO `knn_tree` VALUES (37, 48, 1);
INSERT INTO `knn_tree` VALUES (82, 52, 1);
INSERT INTO `knn_tree` VALUES (53, 57, 1);
INSERT INTO `knn_tree` VALUES (58, 20, 1);
INSERT INTO `knn_tree` VALUES (56, 59, 1);
INSERT INTO `knn_tree` VALUES (51, 70, 2);
INSERT INTO `knn_tree` VALUES (61, 64, 2);
INSERT INTO `knn_tree` VALUES (24, 33, 2);
INSERT INTO `knn_tree` VALUES (37, 38, 2);
INSERT INTO `knn_tree` VALUES (63, 65, 2);
INSERT INTO `knn_tree` VALUES (77, 60, 2);
INSERT INTO `knn_tree` VALUES (73, 44, 3);
INSERT INTO `knn_tree` VALUES (50, 69, 4);
INSERT INTO `knn_tree` VALUES (60, 66, 4);
INSERT INTO `knn_tree` VALUES (64, 65, 5);
INSERT INTO `knn_tree` VALUES (68, 71, 6);
INSERT INTO `knn_tree` VALUES (67, 70, 6);
INSERT INTO `knn_tree` VALUES (62, 72, 8);
INSERT INTO `knn_tree` VALUES (58, 73, 10);
INSERT INTO `knn_tree` VALUES (23, 74, 11);
INSERT INTO `knn_tree` VALUES (55, 75, 13);
INSERT INTO `knn_tree` VALUES (76, 79, 21);
INSERT INTO `knn_tree` VALUES (77, 78, 31);
INSERT INTO `knn_tree` VALUES (84, 80, 40);
INSERT INTO `knn_tree` VALUES (81, 82, 23);

-- ----------------------------
-- Table structure for material_descriptors
-- ----------------------------
DROP TABLE IF EXISTS `material_descriptors`;
CREATE TABLE `material_descriptors`  (
  `id` int(0) NOT NULL COMMENT '序号（手动控制）',
  `descriptor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '描述符名称',
  `category` enum('M元素相关特性','X元素相关特性','通用结构参数','热力学与熵参数','通道瓶颈尺寸参数') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类大类',
  `property_type` enum('占据率','电负性','原子半径','氧化态','晶胞参数','配位多面体体积','温度参数','相变温度','构型熵','热容参数') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '特性类型',
  `physical_meaning` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '物理意义',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `descriptor_name`(`descriptor_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '材料描述符分类表（手动序号版）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of material_descriptors
-- ----------------------------
INSERT INTO `material_descriptors` VALUES (0, 'Occu_6b', '通用结构参数', '占据率', '6b位点的原子占据率');
INSERT INTO `material_descriptors` VALUES (1, 'Occu_18e', '通用结构参数', '占据率', '18e位点的原子占据率');
INSERT INTO `material_descriptors` VALUES (2, 'Occu_36f', '通用结构参数', '占据率', '36f位点的原子占据率');
INSERT INTO `material_descriptors` VALUES (3, 'C_Na', '热力学与熵参数', '热容参数', '钠浓度或热容参数');
INSERT INTO `material_descriptors` VALUES (4, 'Occu_M1', 'M元素相关特性', '占据率', 'M1位点的M元素原子占据率');
INSERT INTO `material_descriptors` VALUES (5, 'Occu_M2', 'M元素相关特性', '占据率', 'M2位点的M元素原子占据率');
INSERT INTO `material_descriptors` VALUES (6, 'EN_M1', 'M元素相关特性', '电负性', 'M1元素的电负性');
INSERT INTO `material_descriptors` VALUES (7, 'EN_M2', 'M元素相关特性', '电负性', 'M2元素的电负性');
INSERT INTO `material_descriptors` VALUES (8, 'avg_EN_M', 'M元素相关特性', '电负性', 'M元素位点的平均电负性');
INSERT INTO `material_descriptors` VALUES (9, 'Radius_M1', 'M元素相关特性', '原子半径', 'M1元素的原子半径');
INSERT INTO `material_descriptors` VALUES (10, 'Radius_M2', 'M元素相关特性', '原子半径', 'M2元素的原子半径');
INSERT INTO `material_descriptors` VALUES (11, 'avg_Radius_M', 'M元素相关特性', '原子半径', 'M元素位点的平均原子半径');
INSERT INTO `material_descriptors` VALUES (12, 'Valence_M1', 'M元素相关特性', '氧化态', 'M1元素的氧化态');
INSERT INTO `material_descriptors` VALUES (13, 'Valence_M2', 'M元素相关特性', '氧化态', 'M2元素的氧化态');
INSERT INTO `material_descriptors` VALUES (14, 'avg_Valence_M', 'M元素相关特性', '氧化态', 'M元素位点的平均氧化态');
INSERT INTO `material_descriptors` VALUES (15, 'Occu_X1', 'X元素相关特性', '占据率', 'X1位点的X元素原子占据率');
INSERT INTO `material_descriptors` VALUES (16, 'Occu_X2', 'X元素相关特性', '占据率', 'X2位点的X元素原子占据率');
INSERT INTO `material_descriptors` VALUES (17, 'EN_X1', 'X元素相关特性', '电负性', 'X1元素的电负性');
INSERT INTO `material_descriptors` VALUES (18, 'EN_X2', 'X元素相关特性', '电负性', 'X2元素的电负性');
INSERT INTO `material_descriptors` VALUES (19, 'avg_EN_X', 'X元素相关特性', '电负性', 'X元素位点的平均电负性');
INSERT INTO `material_descriptors` VALUES (20, 'Radius_X1', 'X元素相关特性', '原子半径', 'X1元素的原子半径');
INSERT INTO `material_descriptors` VALUES (21, 'Radius_X2', 'X元素相关特性', '原子半径', 'X2元素的原子半径');
INSERT INTO `material_descriptors` VALUES (22, 'avg_Radius_X', 'X元素相关特性', '原子半径', 'X元素位点的平均原子半径');
INSERT INTO `material_descriptors` VALUES (23, 'Valence_X1', 'X元素相关特性', '氧化态', 'X1元素的氧化态');
INSERT INTO `material_descriptors` VALUES (24, 'Valence_X2', 'X元素相关特性', '氧化态', 'X2元素的氧化态');
INSERT INTO `material_descriptors` VALUES (25, 'avg_Valence_X', 'X元素相关特性', '氧化态', 'X元素位点的平均氧化态');
INSERT INTO `material_descriptors` VALUES (26, 'a', '通用结构参数', '晶胞参数', '晶胞a轴长度');
INSERT INTO `material_descriptors` VALUES (27, 'c', '通用结构参数', '晶胞参数', '晶胞c轴长度');
INSERT INTO `material_descriptors` VALUES (28, 'V', '通用结构参数', '晶胞参数', '晶胞体积');
INSERT INTO `material_descriptors` VALUES (29, 'V_MO6', '通用结构参数', '配位多面体体积', 'M元素-氧八面体体积');
INSERT INTO `material_descriptors` VALUES (30, 'V_XO4', '通用结构参数', '配位多面体体积', 'X元素-氧四面体体积');
INSERT INTO `material_descriptors` VALUES (31, 'V_Na(1)O6', '通道瓶颈尺寸参数', '配位多面体体积', 'Na(1)位点的氧配位八面体体积');
INSERT INTO `material_descriptors` VALUES (32, 'V_Na(2)O8', '通道瓶颈尺寸参数', '配位多面体体积', 'Na(2)位点的氧配位八面体体积');
INSERT INTO `material_descriptors` VALUES (33, 'V_Na(3)O5', '通道瓶颈尺寸参数', '配位多面体体积', 'Na(3)位点的氧配位五面体体积');
INSERT INTO `material_descriptors` VALUES (34, 'BT2', '通道瓶颈尺寸参数', '相变温度', '高温相变点');
INSERT INTO `material_descriptors` VALUES (35, 'BT1', '通道瓶颈尺寸参数', '相变温度', '低温相变导致的通道收缩效应');
INSERT INTO `material_descriptors` VALUES (36, 'Min_BT', '热力学与熵参数', '相变温度', '最低相变温度');
INSERT INTO `material_descriptors` VALUES (37, 'RT', '通道瓶颈尺寸参数', '温度参数', '温度诱导的结构膨胀系数');
INSERT INTO `material_descriptors` VALUES (38, 'Entropy_6b', '热力学与熵参数', '构型熵', '6b位点的构型熵');
INSERT INTO `material_descriptors` VALUES (39, 'Entropy_18e', '热力学与熵参数', '构型熵', '18e位点的构型熵');
INSERT INTO `material_descriptors` VALUES (40, 'Entropy_36f', '热力学与熵参数', '构型熵', '36f位点的构型熵');
INSERT INTO `material_descriptors` VALUES (41, 'Entropy_Na', '热力学与熵参数', '构型熵', '钠位点的构型熵');
INSERT INTO `material_descriptors` VALUES (42, 'Entropy_M', '热力学与熵参数', '构型熵', 'M元素位点的构型熵');
INSERT INTO `material_descriptors` VALUES (43, 'Entropy_X', '热力学与熵参数', '构型熵', 'X元素位点的构型熵');
INSERT INTO `material_descriptors` VALUES (44, 'T', '热力学与熵参数', '温度参数', '温度参数');

-- ----------------------------
-- Table structure for mlr
-- ----------------------------
DROP TABLE IF EXISTS `mlr`;
CREATE TABLE `mlr`  (
  `No.` tinyint(0) NULL DEFAULT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Importance` float(10, 4) NULL DEFAULT NULL,
  `PCC` float(10, 4) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr
-- ----------------------------
INSERT INTO `mlr` VALUES (0, 'Occu_6b', -0.0028, 0.4625);
INSERT INTO `mlr` VALUES (3, 'C_Na', -0.0541, -0.3864);
INSERT INTO `mlr` VALUES (7, 'EN_M2', 0.0154, 0.4520);
INSERT INTO `mlr` VALUES (9, 'R_M1', -0.0093, -0.7955);
INSERT INTO `mlr` VALUES (11, 'avg_R_M', 0.0265, -0.8214);
INSERT INTO `mlr` VALUES (12, 'V_M1', -0.0462, -0.2230);
INSERT INTO `mlr` VALUES (13, 'V_M2', -0.0714, 0.4141);
INSERT INTO `mlr` VALUES (29, 'V_MO6', 0.0422, -0.7496);
INSERT INTO `mlr` VALUES (42, 'E_M', 0.0379, 0.4132);
INSERT INTO `mlr` VALUES (8, 'avg_EN_M', 0.0261, 0.5696);
INSERT INTO `mlr` VALUES (17, 'EN_X1', -0.0163, 0.6900);
INSERT INTO `mlr` VALUES (16, 'Occu_X2', 0.0133, -0.3962);
INSERT INTO `mlr` VALUES (18, 'EN_X2', -0.0724, -0.5248);
INSERT INTO `mlr` VALUES (21, 'R_X2', 0.0583, -0.4378);
INSERT INTO `mlr` VALUES (22, 'avg_R_X', 0.0304, -0.3503);
INSERT INTO `mlr` VALUES (26, 'a', -0.9938, -0.8162);
INSERT INTO `mlr` VALUES (27, 'c', -0.4230, -0.7684);
INSERT INTO `mlr` VALUES (28, 'V', 1.1546, -0.8935);
INSERT INTO `mlr` VALUES (31, 'V_Na(1)O6', -0.0755, -0.9258);
INSERT INTO `mlr` VALUES (35, 'BT1', -0.0155, -0.8986);
INSERT INTO `mlr` VALUES (37, 'RT', -0.0787, -0.9341);
INSERT INTO `mlr` VALUES (44, 'T', -0.0090, -0.2082);

-- ----------------------------
-- Table structure for mlr1
-- ----------------------------
DROP TABLE IF EXISTS `mlr1`;
CREATE TABLE `mlr1`  (
  `No.` tinyint(0) NULL DEFAULT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Importance` float(10, 4) NULL DEFAULT NULL,
  `PCC` float(10, 4) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr1
-- ----------------------------
INSERT INTO `mlr1` VALUES (1, 'Occu_18e', 0.0473, -0.3446);
INSERT INTO `mlr1` VALUES (3, 'C_Na', -0.0693, -0.3864);
INSERT INTO `mlr1` VALUES (4, 'Occu_M1', -0.0323, -0.3649);
INSERT INTO `mlr1` VALUES (5, 'Occu_M2', -0.0184, 0.3835);
INSERT INTO `mlr1` VALUES (6, 'EN_M1', 0.0114, 0.5940);
INSERT INTO `mlr1` VALUES (7, 'EN_M2', -0.0040, 0.4520);
INSERT INTO `mlr1` VALUES (9, 'Radius_M1', -0.0016, -0.7955);
INSERT INTO `mlr1` VALUES (11, 'avg_Radius_M', -0.0166, -0.8214);
INSERT INTO `mlr1` VALUES (13, 'Valence_M2', -0.0174, 0.4141);
INSERT INTO `mlr1` VALUES (14, 'avg_Valence_M', 0.0029, -0.1653);
INSERT INTO `mlr1` VALUES (16, 'Occu_X2', 0.0322, -0.3962);
INSERT INTO `mlr1` VALUES (21, 'Radius_X2', 0.0123, -0.4378);
INSERT INTO `mlr1` VALUES (23, 'Valence_X1', 0.0447, 0.6683);
INSERT INTO `mlr1` VALUES (31, 'V_Na(1)O6', -0.0803, -0.9258);
INSERT INTO `mlr1` VALUES (32, 'V_Na(2)O8', -0.0206, -0.8620);
INSERT INTO `mlr1` VALUES (37, 'RT', -0.1131, -0.9341);
INSERT INTO `mlr1` VALUES (38, 'Entropy_6b', -0.0189, -0.3734);
INSERT INTO `mlr1` VALUES (40, 'Entropy_36f', 0.0073, -0.5338);
INSERT INTO `mlr1` VALUES (41, 'Entropy_Na', 0.0269, -0.3768);
INSERT INTO `mlr1` VALUES (43, 'Entropy_X', -0.0138, -0.5650);

-- ----------------------------
-- Table structure for mlr2
-- ----------------------------
DROP TABLE IF EXISTS `mlr2`;
CREATE TABLE `mlr2`  (
  `No.` tinyint(0) NULL DEFAULT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Importance` float(10, 4) NULL DEFAULT NULL,
  `PCC` float(10, 4) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mlr2
-- ----------------------------
INSERT INTO `mlr2` VALUES (3, 'C_Na', -0.0693, -0.3864);
INSERT INTO `mlr2` VALUES (4, 'Occu_M1', -0.0323, -0.3649);
INSERT INTO `mlr2` VALUES (6, 'EN_M1', 0.0114, 0.5940);
INSERT INTO `mlr2` VALUES (9, 'Radius_M1', -0.0016, -0.7955);
INSERT INTO `mlr2` VALUES (11, 'avg_Radius_M', -0.0166, -0.8214);
INSERT INTO `mlr2` VALUES (23, 'Valence_X1', 0.0447, 0.6683);
INSERT INTO `mlr2` VALUES (31, 'V_Na(1)O6', -0.0803, -0.9258);
INSERT INTO `mlr2` VALUES (32, 'V_Na(2)O8', -0.0206, -0.8620);
INSERT INTO `mlr2` VALUES (37, 'RT', -0.1131, -0.9341);
INSERT INTO `mlr2` VALUES (38, 'Entropy_6b', -0.0189, -0.3734);
INSERT INTO `mlr2` VALUES (43, 'Entropy_X', -0.0138, -0.5650);

SET FOREIGN_KEY_CHECKS = 1;
