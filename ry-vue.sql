/*
 Navicat Premium Dump SQL

 Source Server         : database
 Source Server Type    : MySQL
 Source Server Version : 80044 (8.0.44)
 Source Host           : localhost:3306
 Source Schema         : ry-vue

 Target Server Type    : MySQL
 Target Server Version : 80044 (8.0.44)
 File Encoding         : 65001

 Date: 27/12/2025 11:36:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for biz_course
-- ----------------------------
DROP TABLE IF EXISTS `biz_course`;
CREATE TABLE `biz_course`  (
  `course_id` bigint NOT NULL AUTO_INCREMENT COMMENT '课程ID',
  `course_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '课程代码',
  `course_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '课程名称',
  `class_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '班级编号',
  `teacher_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '授课教师',
  `capacity` int NULL DEFAULT 0 COMMENT '课程容量',
  `enrolled_num` int NULL DEFAULT 0 COMMENT '已选人数',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '课程状态(0=可选,1=已满)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`course_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '课程班级信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of biz_course
-- ----------------------------
INSERT INTO `biz_course` VALUES (1, '08305014', '数据库原理(1)', '08305014-0001', '李卫民', 45, 1, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (2, '08305014', '数据库原理(1)', '08305014-0002', '刘悦', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (3, '08305014', '数据库原理(1)', '08305014-0003', '李晓强', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (4, '08305014', '数据库原理(1)', '08305014-0004', '刘洋', 49, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (5, '08305014', '数据库原理(1)', '08305014-0005', '宋安平', 48, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (6, '08305014', '数据库原理(2)', '08305014-0006', '刘宗田', 45, 1, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (7, '08305014', '数据库原理(2)', '08305014-0007', '李晓强', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (8, '08305014', '数据库原理(2)', '08305014-0008', '陆首哲', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (9, '08305014', '数据库原理(2)', '08305014-0009', '辛立勤', 49, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (10, '08305014', '数据库原理(2)', '08305014-0010', '韩静', 48, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (11, '08305015', '数据挖掘A', '08305015-0001', '武星', 60, 1, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (12, '08305019', '编译原理', '08305019-0001', '张博锋', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (13, '08305019', '编译原理', '08305019-0002', '朱永华', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (14, '08305019', '编译原理', '08305019-0003', '陶静', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (15, '08305019', '编译原理', '08305019-0004', '张景玲', 49, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (16, '08305019', '编译原理', '08305019-0005', '赵秀兰', 48, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (17, '08305041', '编码理论', '08305041-0001', '张焕国', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (18, '08305051', '计算机系统结构', '08305051-0001', '张博锋', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (19, '08305051', '计算机系统结构', '08305051-0002', '李晓强', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (20, '08305051', '计算机系统结构', '08305051-0003', '金健', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (21, '08305051', '计算机系统结构', '08305051-0004', '朱文博', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (22, '08305052', '计算机视觉', '08305052-0001', '张泉方', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (23, '08305052', '计算机视觉', '08305052-0002', '方廷健', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (24, '08305054', 'Web开发技术A', '08305054-0001', '骆祥峰', 130, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (25, '08305072', '研究方法与前沿(计算机)', '08305072-0001', '谢江', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (26, '08305072', '研究方法与前沿(计算机)', '08305072-0002', '张博锋', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (27, '08305072', '研究方法与前沿(计算机)', '08305072-0003', '曾红', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (28, '08305072', '研究方法与前沿(计算机)', '08305072-0004', '张景玲', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (29, '08305072', '研究方法与前沿(计算机)', '08305072-0005', '王瑞', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (30, '08305072', '研究方法与前沿(计算机)', '08305072-0006', '张克', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (31, '08305072', '研究方法与前沿(计算机)', '08305072-0007', '张武', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (32, '08305072', '研究方法与前沿(计算机)', '08305072-0008', '李晓强', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (33, '08305078', '机器学习基础', '08305078-0001', '岳晓冬', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (34, '08305078', '机器学习基础', '08305078-0002', '邹国兵', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (35, '08305080', '人工智能与脑认知A', '08305080-0001', '杨帮华', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (36, '08305080', '人工智能与脑认知A', '08305080-0002', '李卫民', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (37, '08305081', '智能控制', '08305081-0001', '苏洲', 40, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (38, '08305081', '智能控制', '08305081-0002', '彭艳', 40, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (39, '08305081', '智能控制', '08305081-0003', '王昊', 40, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (40, '08305084', '自然语言语义处理概论', '08305084-0001', '刘宗田', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (41, '08305089', '区块链技术与数据经济学A', '08305089-0001', '张博锋', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (42, '08305096', '机器学习进阶A', '08305096-0001', '邹国兵', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (43, '08305097', '研究方法与前沿(智能)', '08305097-0001', '岳晓冬', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (44, '08305097', '研究方法与前沿(智能)', '08305097-0002', '邹国兵', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (45, '08305097', '研究方法与前沿(智能)', '08305097-0003', '彭艳', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (46, '08305097', '研究方法与前沿(智能)', '08305097-0004', '杨帮华', 30, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (47, '08305109', '数据库原理', '08305109-0001', '李卫民', 45, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (48, '08305116', '计算机安全与保密技术', '08305116-0001', '张博锋', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (49, '08305117', '网络入侵检测A', '08305117-0001', '张博锋', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (50, '08305118', '数据隐私保护', '08305118-0001', '张博锋', 60, 0, '0', '', '2025-12-24 18:21:22');
INSERT INTO `biz_course` VALUES (51, '08305121', '研究方法与前沿(网络空间安全)', '08305121-0001', '张博锋', 30, 0, '0', '', '2025-12-24 18:21:22');

-- ----------------------------
-- Table structure for biz_enrollment
-- ----------------------------
DROP TABLE IF EXISTS `biz_enrollment`;
CREATE TABLE `biz_enrollment`  (
  `enrollment_id` bigint NOT NULL AUTO_INCREMENT COMMENT '选课记录ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `student_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '冗余学号',
  `student_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '冗余姓名',
  `course_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '冗余课名',
  `enroll_time` datetime NULL DEFAULT NULL COMMENT '选课时间',
  PRIMARY KEY (`enrollment_id`) USING BTREE,
  UNIQUE INDEX `uk_student_course`(`student_id` ASC, `course_id` ASC) USING BTREE COMMENT '防止重复选同一门'
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生选课记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of biz_enrollment
-- ----------------------------
INSERT INTO `biz_enrollment` VALUES (1, 1, 1, '23121301', '赵伟', '数据库原理(1)', '2025-12-26 00:00:00');
INSERT INTO `biz_enrollment` VALUES (2, 1, 6, '23121301', '赵伟', '数据库原理(2)', '2025-12-26 23:12:58');
INSERT INTO `biz_enrollment` VALUES (3, 1, 11, '23121301', '赵伟', '数据挖掘A', '2025-12-26 23:13:03');

-- ----------------------------
-- Table structure for biz_schedule
-- ----------------------------
DROP TABLE IF EXISTS `biz_schedule`;
CREATE TABLE `biz_schedule`  (
  `schedule_id` bigint NOT NULL AUTO_INCREMENT COMMENT '排课ID',
  `course_id` bigint NOT NULL COMMENT '关联课程ID',
  `day_of_week` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '星期几',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '节次',
  `week_range` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '周次范围',
  PRIMARY KEY (`schedule_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '排课时间表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of biz_schedule
-- ----------------------------
INSERT INTO `biz_schedule` VALUES (1, 1, '星期一', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (2, 1, '星期三', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (3, 1, '星期一', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (4, 2, '星期一', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (5, 2, '星期三', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (6, 2, '星期一', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (7, 3, '星期一', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (8, 3, '星期三', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (9, 3, '星期一', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (10, 4, '星期二', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (11, 4, '星期四', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (12, 4, '星期二', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (13, 5, '星期二', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (14, 5, '星期四', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (15, 5, '星期二', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (16, 6, '星期二', '3-4节', '9-12周');
INSERT INTO `biz_schedule` VALUES (17, 6, '星期四', '5-6节', '9-16周');
INSERT INTO `biz_schedule` VALUES (18, 6, '星期二', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (19, 7, '星期一', '7-8节', '9-12周');
INSERT INTO `biz_schedule` VALUES (20, 7, '星期三', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (21, 7, '星期一', '3-4节', '9-16周');
INSERT INTO `biz_schedule` VALUES (22, 8, '星期一', '7-8节', '9-12周');
INSERT INTO `biz_schedule` VALUES (23, 8, '星期三', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (24, 8, '星期一', '3-4节', '9-16周');
INSERT INTO `biz_schedule` VALUES (25, 9, '星期一', '7-8节', '9-12周');
INSERT INTO `biz_schedule` VALUES (26, 9, '星期三', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (27, 9, '星期一', '3-4节', '9-16周');
INSERT INTO `biz_schedule` VALUES (28, 10, '星期二', '3-4节', '9-12周');
INSERT INTO `biz_schedule` VALUES (29, 10, '星期四', '5-6节', '9-16周');
INSERT INTO `biz_schedule` VALUES (30, 10, '星期二', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (31, 11, '星期二', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (32, 11, '星期一', '11-12节', '1-8周');
INSERT INTO `biz_schedule` VALUES (33, 12, '星期一', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (34, 12, '星期三', '7-8节', '1-6周');
INSERT INTO `biz_schedule` VALUES (35, 12, '星期五', '1-2节', '7-16周');
INSERT INTO `biz_schedule` VALUES (36, 13, '星期三', '1-2节', '1-6周');
INSERT INTO `biz_schedule` VALUES (37, 13, '星期五', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (38, 13, '星期一', '1-2节', '7-16周');
INSERT INTO `biz_schedule` VALUES (39, 14, '星期三', '1-2节', '1-6周');
INSERT INTO `biz_schedule` VALUES (40, 14, '星期五', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (41, 14, '星期一', '1-2节', '7-16周');
INSERT INTO `biz_schedule` VALUES (42, 15, '星期一', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (43, 15, '星期四', '5-6节', '1-6周');
INSERT INTO `biz_schedule` VALUES (44, 15, '星期五', '1-2节', '7-16周');
INSERT INTO `biz_schedule` VALUES (45, 16, '星期一', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (46, 16, '星期三', '1-2节', '1-6周');
INSERT INTO `biz_schedule` VALUES (47, 16, '星期五', '1-2节', '7-16周');
INSERT INTO `biz_schedule` VALUES (48, 17, '星期二', '5-6节', '9-16周');
INSERT INTO `biz_schedule` VALUES (49, 17, '星期四', '7-8节', '9-12周');
INSERT INTO `biz_schedule` VALUES (50, 18, '星期四', '7-8节', '1-16周');
INSERT INTO `biz_schedule` VALUES (51, 18, '星期二', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (52, 19, '星期三', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (53, 19, '星期五', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (54, 20, '星期三', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (55, 20, '星期五', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (56, 21, '星期三', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (57, 21, '星期五', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (58, 22, '星期四', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (59, 22, '星期一', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (60, 23, '星期四', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (61, 23, '星期二', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (62, 24, '星期二', '3-4节', '5-8周');
INSERT INTO `biz_schedule` VALUES (63, 24, '星期四', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (64, 24, '星期五', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (65, 25, '星期二', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (66, 26, '星期一', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (67, 27, '星期二', '11-12节', '1-8周');
INSERT INTO `biz_schedule` VALUES (68, 28, '星期二', '11-12节', '1-8周');
INSERT INTO `biz_schedule` VALUES (69, 29, '星期二', '11-12节', '1-8周');
INSERT INTO `biz_schedule` VALUES (70, 30, '星期二', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (71, 31, '星期二', '11-12节', '1-8周');
INSERT INTO `biz_schedule` VALUES (72, 32, '星期二', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (73, 33, '星期四', '3-4节', '1-13周');
INSERT INTO `biz_schedule` VALUES (74, 33, '星期三', '9-10节', '3-13周');
INSERT INTO `biz_schedule` VALUES (75, 34, '星期三', '3-4节', '1-13周');
INSERT INTO `biz_schedule` VALUES (76, 34, '星期四', '3-4节', '3-13周');
INSERT INTO `biz_schedule` VALUES (77, 35, '星期一', '7-8节', '1-16周');
INSERT INTO `biz_schedule` VALUES (78, 35, '星期三', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (79, 35, '星期三', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (80, 36, '星期一', '3-4节', '1-16周');
INSERT INTO `biz_schedule` VALUES (81, 36, '星期三', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (82, 36, '星期三', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (83, 37, '星期三', '5-6节', '1-16周');
INSERT INTO `biz_schedule` VALUES (84, 37, '星期四', '5-6节', '2-16周(双)');
INSERT INTO `biz_schedule` VALUES (85, 38, '星期二', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (86, 38, '星期五', '3-4节', '2-16周(双)');
INSERT INTO `biz_schedule` VALUES (87, 39, '星期二', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (88, 39, '星期五', '3-4节', '2-16周(双)');
INSERT INTO `biz_schedule` VALUES (89, 40, '星期一', '5-6节', '9-16周');
INSERT INTO `biz_schedule` VALUES (90, 40, '星期五', '7-8节', '9-12周');
INSERT INTO `biz_schedule` VALUES (91, 40, '星期四', '1-2节', '9-16周');
INSERT INTO `biz_schedule` VALUES (92, 41, '星期四', '9-10节', '1-8周');
INSERT INTO `biz_schedule` VALUES (93, 41, '星期五', '9-10节', '1-8周');
INSERT INTO `biz_schedule` VALUES (94, 42, '星期一', '1-2节', '9-16周');
INSERT INTO `biz_schedule` VALUES (95, 42, '星期一', '5-6节', '9-16周');
INSERT INTO `biz_schedule` VALUES (96, 43, '星期一', '7-8节', '1-8周');
INSERT INTO `biz_schedule` VALUES (97, 44, '星期二', '3-4节', '1-8周');
INSERT INTO `biz_schedule` VALUES (98, 45, '星期一', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (99, 46, '星期一', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (100, 47, '星期三', '1-2节', '1-16周');
INSERT INTO `biz_schedule` VALUES (101, 47, '星期四', '5-6节', '2-16周(双)');
INSERT INTO `biz_schedule` VALUES (102, 48, '星期一', '1-2节', '1-8周');
INSERT INTO `biz_schedule` VALUES (103, 48, '星期三', '7-8节', '1-16周');
INSERT INTO `biz_schedule` VALUES (104, 48, '星期一', '7-8节', '9-16周');
INSERT INTO `biz_schedule` VALUES (105, 49, '星期二', '7-8节', '1-14周');
INSERT INTO `biz_schedule` VALUES (106, 49, '星期四', '7-8节', '1-10周');
INSERT INTO `biz_schedule` VALUES (107, 50, '星期一', '5-6节', '1-8周');
INSERT INTO `biz_schedule` VALUES (108, 50, '星期三', '5-6节', '5-8周');
INSERT INTO `biz_schedule` VALUES (109, 51, '星期一', '9-10节', '9-16周');

-- ----------------------------
-- Table structure for biz_student
-- ----------------------------
DROP TABLE IF EXISTS `biz_student`;
CREATE TABLE `biz_student`  (
  `student_id` bigint NOT NULL AUTO_INCREMENT COMMENT '学生ID',
  `student_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '学生姓名',
  `student_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '学号',
  `major` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '专业',
  `sys_user_id` bigint NULL DEFAULT NULL COMMENT '关联系统用户ID',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`student_id`) USING BTREE,
  INDEX `idx_student_sys_user`(`sys_user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生档案表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of biz_student
-- ----------------------------
INSERT INTO `biz_student` VALUES (1, '赵伟', '23121301', '网安', 163, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (2, '杨军', '23121302', '计科', 164, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (3, '黄艳', '23121303', '计科', 165, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (4, '周磊', '23121304', '计科', 166, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (5, '王娜', '23121305', '智科', 167, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (6, '张军', '23121306', '智科', 168, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (7, '陈静', '23121307', '网安', 169, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (8, '吴伟', '23121308', '计科', 170, '', '2025-12-24 18:14:37', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (9, '王强', '23121309', '网安', 171, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (10, '陈杰', '23121310', '智科', 172, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (11, '赵磊', '23121311', '网安', 173, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (12, '赵艳', '23121312', '计科', 174, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (13, '赵艳', '23121313', '计科', 175, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (14, '张娜', '23121314', '智科', 176, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (15, '王强', '23121315', '计科', 177, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (16, '黄强', '23121316', '人工智能', 178, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (17, '杨伟', '23121317', '智科', 179, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (18, '赵军', '23121318', '智科', 180, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (19, '杨勇', '23121319', '计科', 181, '', '2025-12-24 18:14:38', '', NULL, NULL);
INSERT INTO `biz_student` VALUES (20, '黄伟', '23121320', '网安', 182, '', '2025-12-24 18:14:38', '', NULL, NULL);

-- ----------------------------
-- Table structure for biz_teacher
-- ----------------------------
DROP TABLE IF EXISTS `biz_teacher`;
CREATE TABLE `biz_teacher`  (
  `teacher_id` bigint NOT NULL AUTO_INCREMENT COMMENT '教师ID',
  `teacher_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '教师姓名',
  `teacher_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '工号',
  `sys_user_id` bigint NULL DEFAULT NULL COMMENT '关联系统用户ID',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`teacher_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教师档案表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of biz_teacher
-- ----------------------------
INSERT INTO `biz_teacher` VALUES (1, '李卫民', '10001', 100, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (2, '刘悦', '10002', 101, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (3, '李晓强', '10003', 102, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (4, '刘洋', '10004', 103, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (5, '宋安平', '10005', 104, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (6, '余航', '10006', 105, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (7, '沈俊', '10007', 106, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (8, '周健航', '10008', 107, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (9, '滕中梅', '10009', 108, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (10, '魏晓', '10010', 109, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (11, '许东', '10011', 110, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (12, '牛志华', '10012', 111, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (13, '陈雪', '10013', 112, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (14, '崔阳光', '10014', 113, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (15, '刘方方', '10015', 114, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (16, '支小莉', '10016', 115, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (17, '王路', '10017', 116, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (18, '陈侨川', '10018', 117, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (19, '张云华', '10019', 118, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (20, '雷州', '10020', 119, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (21, '王冰', '10021', 120, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (22, '徐凌宇', '10022', 121, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (23, '王鹏', '10023', 122, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (24, '王含章', '10024', 123, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (25, '李颖', '10025', 124, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (26, '王昊', '10026', 125, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (27, '张惠然', '10027', 126, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (28, '辛立明', '10028', 127, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (29, '刘娜', '10029', 128, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (30, '孙轲', '10030', 129, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (31, '隋智美', '10031', 130, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (32, '刘月华', '10032', 131, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (33, '武频', '10033', 132, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (34, '马丽艳', '10034', 133, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (35, '戴佳筑', '10035', 134, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (36, '杨军港', '10036', 135, '', '2025-12-24 18:14:37', '', NULL);
INSERT INTO `biz_teacher` VALUES (37, '李玉峰', '10037', 136, '', '2025-12-24 18:14:37', '', NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'biz_course', '课程班级信息表', 'biz_schedule', 'course_id', 'Course', 'sub', 'element-plus', 'com.ruoyi.system', 'course', 'course', '课程班级信息', 'dearX', '0', '/', '{\"parentMenuId\":\"\"}', 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00', NULL);
INSERT INTO `gen_table` VALUES (2, 'biz_enrollment', '学生选课记录表', NULL, NULL, 'Enrollment', 'crud', 'element-plus', 'com.ruoyi.system', 'enrollment', 'enrollment', '学生选课记录', 'dearX', '0', '/', '{\"parentMenuId\":\"\"}', 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41', NULL);
INSERT INTO `gen_table` VALUES (3, 'biz_schedule', '排课时间表', NULL, NULL, 'Schedule', 'crud', 'element-plus', 'com.ruoyi.system', 'schedule', 'schedule', '排课时间', 'dearX', '0', '/', '{\"parentMenuId\":\"\"}', 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23', NULL);
INSERT INTO `gen_table` VALUES (4, 'biz_student', '学生档案表', NULL, NULL, 'Student', 'crud', 'element-plus', 'com.ruoyi.system', 'seudent', 'student', '学生档案', 'dearX', '0', '/', '{\"parentMenuId\":\"\"}', 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12', NULL);
INSERT INTO `gen_table` VALUES (5, 'biz_teacher', '教师档案表', NULL, NULL, 'Teacher', 'crud', 'element-plus', 'com.ruoyi.system', 'teacher', 'teacher', '教师档案', 'dearX', '0', '/', '{\"parentMenuId\":\"\"}', 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'course_id', '课程ID', 'bigint', 'Long', 'courseId', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (2, 1, 'course_code', '课程代码', 'varchar(20)', 'String', 'courseCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (3, 1, 'course_name', '课程名称', 'varchar(50)', 'String', 'courseName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (4, 1, 'class_no', '班级编号', 'varchar(20)', 'String', 'classNo', '0', '0', '0', '0', '0', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (5, 1, 'teacher_name', '授课教师', 'varchar(30)', 'String', 'teacherName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (6, 1, 'capacity', '课程容量', 'int', 'Integer', 'capacity', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (7, 1, 'enrolled_num', '已选人数', 'int', 'Integer', 'enrolledNum', '0', '0', '0', '0', '0', '1', '0', 'EQ', 'input', '', 7, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (8, 1, 'status', '课程状态(0=可选,1=已满)', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'biz_course_status', 8, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (9, 1, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (10, 1, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:16:00');
INSERT INTO `gen_table_column` VALUES (11, 2, 'enrollment_id', '选课记录ID', 'bigint', 'Long', 'enrollmentId', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (12, 2, 'student_id', '学生ID', 'bigint', 'Long', 'studentId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 2, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (13, 2, 'course_id', '课程ID', 'bigint', 'Long', 'courseId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 3, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (14, 2, 'student_no', '冗余学号', 'varchar(20)', 'String', 'studentNo', '0', '0', '0', '0', '0', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (15, 2, 'student_name', '冗余姓名', 'varchar(30)', 'String', 'studentName', '0', '0', '0', '0', '0', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (16, 2, 'course_name', '冗余课名', 'varchar(50)', 'String', 'courseName', '0', '0', '0', '0', '0', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (17, 2, 'enroll_time', '选课时间', 'datetime', 'Date', 'enrollTime', '0', '0', '0', '0', '0', '1', '1', 'BETWEEN', 'datetime', '', 7, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:24:41');
INSERT INTO `gen_table_column` VALUES (18, 3, 'schedule_id', '排课ID', 'bigint', 'Long', 'scheduleId', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23');
INSERT INTO `gen_table_column` VALUES (19, 3, 'course_id', '关联课程ID', 'bigint', 'Long', 'courseId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 2, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23');
INSERT INTO `gen_table_column` VALUES (20, 3, 'day_of_week', '星期几', 'varchar(10)', 'Integer', 'dayOfWeek', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23');
INSERT INTO `gen_table_column` VALUES (21, 3, 'section', '节次', 'varchar(20)', 'Integer', 'section', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23');
INSERT INTO `gen_table_column` VALUES (22, 3, 'week_range', '周次范围', 'varchar(20)', 'Integer', 'weekRange', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:22:23');
INSERT INTO `gen_table_column` VALUES (23, 4, 'student_id', '学生ID', 'bigint', 'Long', 'studentId', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (24, 4, 'student_name', '学生姓名', 'varchar(30)', 'String', 'studentName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (25, 4, 'student_no', '学号', 'varchar(20)', 'String', 'studentNo', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (26, 4, 'major', '专业', 'varchar(20)', 'String', 'major', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (27, 4, 'sys_user_id', '关联系统用户ID', 'bigint', 'Long', 'sysUserId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 5, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (28, 4, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (29, 4, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (30, 4, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (31, 4, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (32, 4, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '0', '0', '0', NULL, 'EQ', 'textarea', '', 10, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:19:12');
INSERT INTO `gen_table_column` VALUES (33, 5, 'teacher_id', '教师ID', 'bigint', 'Long', 'teacherId', '1', '1', '0', '0', NULL, '1', NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (34, 5, 'teacher_name', '教师姓名', 'varchar(30)', 'String', 'teacherName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (35, 5, 'teacher_no', '工号', 'varchar(20)', 'String', 'teacherNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (36, 5, 'sys_user_id', '关联系统用户ID', 'bigint', 'Long', 'sysUserId', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 4, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (37, 5, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (38, 5, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (39, 5, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');
INSERT INTO `gen_table_column` VALUES (40, 5, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-12-24 18:49:12', '', '2025-12-24 19:20:16');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-12-24 14:17:23', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 204 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-24 14:17:23', '', NULL);
INSERT INTO `sys_dept` VALUES (200, 100, '0,100', '计算机学院', 0, NULL, NULL, NULL, '0', '0', 'admin', '2025-12-24 18:33:43', '', NULL);
INSERT INTO `sys_dept` VALUES (201, 200, '0,100,200', '教师', 1, NULL, NULL, NULL, '0', '0', 'admin', '2025-12-24 18:37:50', 'admin', '2025-12-24 18:38:27');
INSERT INTO `sys_dept` VALUES (202, 200, '0,100,200', '学生', 2, NULL, NULL, NULL, '0', '0', 'admin', '2025-12-24 18:37:59', 'admin', '2025-12-24 18:38:31');
INSERT INTO `sys_dept` VALUES (203, 200, '0,100,200', '教务处', 0, NULL, NULL, NULL, '0', '0', 'admin', '2025-12-24 18:38:22', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 102 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '可选', '0', 'biz_course_status', NULL, 'primary', 'N', '0', 'admin', '2025-12-24 19:06:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (101, 0, '已满', '1', 'biz_course_status', NULL, 'danger', 'N', '0', 'admin', '2025-12-24 19:06:34', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '课程状态', 'biz_course_status', '0', 'admin', '2025-12-24 19:04:54', '', NULL, '课程选课状态');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-12-24 14:17:23', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 165 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码已失效', '2025-12-24 14:17:38');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 14:17:42');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 15:35:18');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 18:09:31');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:15:14');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:30:58');
INSERT INTO `sys_logininfor` VALUES (106, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:31:20');
INSERT INTO `sys_logininfor` VALUES (107, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:31:23');
INSERT INTO `sys_logininfor` VALUES (108, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:31:28');
INSERT INTO `sys_logininfor` VALUES (109, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:31:36');
INSERT INTO `sys_logininfor` VALUES (110, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:32:08');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:32:20');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:32:25');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:32:28');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:32:31');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:33:28');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:33:33');
INSERT INTO `sys_logininfor` VALUES (117, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:33:40');
INSERT INTO `sys_logininfor` VALUES (118, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '密码输入错误5次，帐户锁定10分钟', '2025-12-24 21:33:48');
INSERT INTO `sys_logininfor` VALUES (119, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '密码输入错误5次，帐户锁定10分钟', '2025-12-24 21:33:54');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:34:01');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:37:20');
INSERT INTO `sys_logininfor` VALUES (122, 'ry', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:37:30');
INSERT INTO `sys_logininfor` VALUES (123, 'ry', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:37:45');
INSERT INTO `sys_logininfor` VALUES (124, 'ry', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:37:54');
INSERT INTO `sys_logininfor` VALUES (125, 'ry', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:38:03');
INSERT INTO `sys_logininfor` VALUES (126, '10001', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:38:17');
INSERT INTO `sys_logininfor` VALUES (127, '10001', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:38:23');
INSERT INTO `sys_logininfor` VALUES (128, '10002', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:38:34');
INSERT INTO `sys_logininfor` VALUES (129, '23121312', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:39:04');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:39:31');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:39:34');
INSERT INTO `sys_logininfor` VALUES (132, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '用户不存在/密码错误', '2025-12-24 21:46:37');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:47:41');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:48:32');
INSERT INTO `sys_logininfor` VALUES (135, '10001', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-24 21:48:36');
INSERT INTO `sys_logininfor` VALUES (136, '10001', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:48:39');
INSERT INTO `sys_logininfor` VALUES (137, '10001', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 21:49:12');
INSERT INTO `sys_logininfor` VALUES (138, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 21:49:19');
INSERT INTO `sys_logininfor` VALUES (139, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 22:29:46');
INSERT INTO `sys_logininfor` VALUES (140, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-24 22:44:03');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-24 22:44:09');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-25 17:21:55');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-25 20:48:32');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '内网IP', 'Cursor 2.2.44', 'Windows 10.0', '0', '登录成功', '2025-12-25 20:49:17');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-25 20:49:42');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-25 21:15:49');
INSERT INTO `sys_logininfor` VALUES (147, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-25 21:15:54');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 22:43:20');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 22:44:10');
INSERT INTO `sys_logininfor` VALUES (150, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 22:44:20');
INSERT INTO `sys_logininfor` VALUES (151, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:33:58');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:33:58');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:44:10');
INSERT INTO `sys_logininfor` VALUES (154, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:44:16');
INSERT INTO `sys_logininfor` VALUES (155, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:47:40');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-26 23:47:43');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:47:45');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:48:34');
INSERT INTO `sys_logininfor` VALUES (159, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:48:50');
INSERT INTO `sys_logininfor` VALUES (160, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:50:57');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:51:04');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '退出成功', '2025-12-26 23:51:42');
INSERT INTO `sys_logininfor` VALUES (163, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '1', '验证码错误', '2025-12-26 23:51:48');
INSERT INTO `sys_logininfor` VALUES (164, '23121301', '127.0.0.1', '内网IP', 'Edge 143', 'Windows >=10', '0', '登录成功', '2025-12-26 23:51:50');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2033 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-12-24 14:17:23', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-12-24 14:17:23', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-12-24 14:17:23', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2025-12-24 14:17:23', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-12-24 14:17:23', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-12-24 14:17:23', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-12-24 14:17:23', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-12-24 14:17:23', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-12-24 14:17:23', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-12-24 14:17:23', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-12-24 14:17:23', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-12-24 14:17:23', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-12-24 14:17:23', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-12-24 14:17:23', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-12-24 14:17:23', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-12-24 14:17:23', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-12-24 14:17:23', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-12-24 14:17:23', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-12-24 14:17:23', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-12-24 14:17:23', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-12-24 14:17:23', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-12-24 14:17:23', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-12-24 14:17:23', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-12-24 14:17:23', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '教务管理', 0, 0, 'academic', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'education', 'admin', '2025-12-24 19:27:34', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2001, '课程班级信息', 2000, 1, 'course', 'course/course/index', NULL, '', 1, 0, 'C', '0', '0', 'course:course:list', '#', 'admin', '2025-12-24 19:32:44', 'admin', '2025-12-24 19:44:44', '课程班级信息菜单');
INSERT INTO `sys_menu` VALUES (2002, '课程班级信息查询', 2001, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'course:course:query', '#', 'admin', '2025-12-24 19:32:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '课程班级信息新增', 2001, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'course:course:add', '#', 'admin', '2025-12-24 19:32:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '课程班级信息修改', 2001, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'course:course:edit', '#', 'admin', '2025-12-24 19:32:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '课程班级信息删除', 2001, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'course:course:remove', '#', 'admin', '2025-12-24 19:32:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '课程班级信息导出', 2001, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'course:course:export', '#', 'admin', '2025-12-24 19:32:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2007, '学生选课记录', 2000, 1, 'enrollment', 'enrollment/enrollment/index', NULL, '', 1, 0, 'C', '0', '0', 'enrollment:enrollment:list', '#', 'admin', '2025-12-24 19:32:51', 'admin', '2025-12-24 19:44:54', '学生选课记录菜单');
INSERT INTO `sys_menu` VALUES (2008, '学生选课记录查询', 2007, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'enrollment:enrollment:query', '#', 'admin', '2025-12-24 19:32:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2009, '学生选课记录新增', 2007, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'enrollment:enrollment:add', '#', 'admin', '2025-12-24 19:32:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '学生选课记录修改', 2007, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'enrollment:enrollment:edit', '#', 'admin', '2025-12-24 19:32:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2011, '学生选课记录删除', 2007, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'enrollment:enrollment:remove', '#', 'admin', '2025-12-24 19:32:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '学生选课记录导出', 2007, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'enrollment:enrollment:export', '#', 'admin', '2025-12-24 19:32:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2013, '排课时间', 2000, 1, 'schedule', 'schedule/schedule/index', NULL, '', 1, 0, 'C', '0', '0', 'schedule:schedule:list', '#', 'admin', '2025-12-24 19:32:57', 'admin', '2025-12-24 19:45:03', '排课时间菜单');
INSERT INTO `sys_menu` VALUES (2014, '排课时间查询', 2013, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'schedule:schedule:query', '#', 'admin', '2025-12-24 19:32:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2015, '排课时间新增', 2013, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'schedule:schedule:add', '#', 'admin', '2025-12-24 19:32:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2016, '排课时间修改', 2013, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'schedule:schedule:edit', '#', 'admin', '2025-12-24 19:32:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2017, '排课时间删除', 2013, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'schedule:schedule:remove', '#', 'admin', '2025-12-24 19:32:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2018, '排课时间导出', 2013, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'schedule:schedule:export', '#', 'admin', '2025-12-24 19:32:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2019, '学生档案', 2000, 1, 'student', 'seudent/student/index', NULL, '', 1, 0, 'C', '0', '0', 'seudent:student:list', '#', 'admin', '2025-12-24 19:33:03', 'admin', '2025-12-24 19:44:19', '学生档案菜单');
INSERT INTO `sys_menu` VALUES (2020, '学生档案查询', 2019, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'seudent:student:query', '#', 'admin', '2025-12-24 19:33:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2021, '学生档案新增', 2019, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'seudent:student:add', '#', 'admin', '2025-12-24 19:33:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2022, '学生档案修改', 2019, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'seudent:student:edit', '#', 'admin', '2025-12-24 19:33:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2023, '学生档案删除', 2019, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'seudent:student:remove', '#', 'admin', '2025-12-24 19:33:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2024, '学生档案导出', 2019, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'seudent:student:export', '#', 'admin', '2025-12-24 19:33:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '教师档案', 2000, 1, 'teacher', 'teacher/teacher/index', NULL, '', 1, 0, 'C', '0', '0', 'teacher:teacher:list', '#', 'admin', '2025-12-24 19:33:10', 'admin', '2025-12-24 19:44:33', '教师档案菜单');
INSERT INTO `sys_menu` VALUES (2026, '教师档案查询', 2025, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'teacher:teacher:query', '#', 'admin', '2025-12-24 19:33:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2027, '教师档案新增', 2025, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'teacher:teacher:add', '#', 'admin', '2025-12-24 19:33:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2028, '教师档案修改', 2025, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'teacher:teacher:edit', '#', 'admin', '2025-12-24 19:33:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2029, '教师档案删除', 2025, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'teacher:teacher:remove', '#', 'admin', '2025-12-24 19:33:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '教师档案导出', 2025, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'teacher:teacher:export', '#', 'admin', '2025-12-24 19:33:10', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '学生选课中心', 2000, 0, 'market', 'system/course/market', NULL, '', 1, 0, 'C', '0', '0', 'course:market:list', '#', 'admin', '2025-12-24 19:46:40', 'admin', '2025-12-24 22:45:15', '');
INSERT INTO `sys_menu` VALUES (2032, '我的课表', 2000, 0, 'enrollment/schedule', 'enrollment/schedule/index', NULL, '', 1, 0, 'C', '0', '0', 'enrollment:schedule:list', 'date-range', 'admin', '2025-12-24 19:47:24', 'admin', '2025-12-26 23:51:36', '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 153 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '角色管理', 1, 'com.ruoyi.web.controller.system.SysRoleController.add()', 'POST', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptCheckStrictly\":true,\"deptIds\":[],\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117,4],\"params\":{},\"roleId\":100,\"roleKey\":\"student\",\"roleName\":\"学生\",\"roleSort\":3,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:31:49', 108);
INSERT INTO `sys_oper_log` VALUES (101, '角色管理', 1, 'com.ruoyi.web.controller.system.SysRoleController.add()', 'POST', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptCheckStrictly\":true,\"deptIds\":[],\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117,4],\"params\":{},\"roleId\":101,\"roleKey\":\"teacher\",\"roleName\":\"教师\",\"roleSort\":2,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:32:10', 54);
INSERT INTO `sys_oper_log` VALUES (102, '部门管理', 1, 'com.ruoyi.web.controller.system.SysDeptController.add()', 'POST', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"计算机学院\",\"orderNum\":0,\"params\":{},\"parentId\":100,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:33:43', 30);
INSERT INTO `sys_oper_log` VALUES (103, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/101', '127.0.0.1', '内网IP', '101 ', '{\"msg\":\"存在下级部门,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:36:42', 18);
INSERT INTO `sys_oper_log` VALUES (104, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:36:45', 25);
INSERT INTO `sys_oper_log` VALUES (105, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/107', '127.0.0.1', '内网IP', '107 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:03', 48);
INSERT INTO `sys_oper_log` VALUES (106, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/106', '127.0.0.1', '内网IP', '106 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:05', 42);
INSERT INTO `sys_oper_log` VALUES (107, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:37:06', 33);
INSERT INTO `sys_oper_log` VALUES (108, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/104', '127.0.0.1', '内网IP', '104 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:08', 46);
INSERT INTO `sys_oper_log` VALUES (109, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:37:10', 32);
INSERT INTO `sys_oper_log` VALUES (110, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/108', '127.0.0.1', '内网IP', '108 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:26', 65);
INSERT INTO `sys_oper_log` VALUES (111, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/109', '127.0.0.1', '内网IP', '109 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:28', 35);
INSERT INTO `sys_oper_log` VALUES (112, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/102', '127.0.0.1', '内网IP', '102 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:29', 44);
INSERT INTO `sys_oper_log` VALUES (113, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:37:31', 21);
INSERT INTO `sys_oper_log` VALUES (114, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:37:33', 27);
INSERT INTO `sys_oper_log` VALUES (115, '部门管理', 1, 'com.ruoyi.web.controller.system.SysDeptController.add()', 'POST', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,200\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"教师\",\"orderNum\":0,\"params\":{},\"parentId\":200,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:37:50', 24);
INSERT INTO `sys_oper_log` VALUES (116, '部门管理', 1, 'com.ruoyi.web.controller.system.SysDeptController.add()', 'POST', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,200\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"学生\",\"orderNum\":1,\"params\":{},\"parentId\":200,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:38:00', 26);
INSERT INTO `sys_oper_log` VALUES (117, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:38:04', 23);
INSERT INTO `sys_oper_log` VALUES (118, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103 ', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-24 18:38:05', 22);
INSERT INTO `sys_oper_log` VALUES (119, '部门管理', 1, 'com.ruoyi.web.controller.system.SysDeptController.add()', 'POST', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,200\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"教务处\",\"orderNum\":0,\"params\":{},\"parentId\":200,\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:38:22', 25);
INSERT INTO `sys_oper_log` VALUES (120, '部门管理', 2, 'com.ruoyi.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,200\",\"children\":[],\"deptId\":201,\"deptName\":\"教师\",\"orderNum\":1,\"params\":{},\"parentId\":200,\"parentName\":\"计算机学院\",\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:38:27', 50);
INSERT INTO `sys_oper_log` VALUES (121, '部门管理', 2, 'com.ruoyi.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,200\",\"children\":[],\"deptId\":202,\"deptName\":\"学生\",\"orderNum\":2,\"params\":{},\"parentId\":200,\"parentName\":\"计算机学院\",\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:38:31', 40);
INSERT INTO `sys_oper_log` VALUES (122, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/100,101,102,103,104,105,106,107,108,109', '127.0.0.1', '内网IP', '[100,101,102,103,104,105,106,107,108,109] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:39:56', 51);
INSERT INTO `sys_oper_log` VALUES (123, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/110,111,112,113,114,115,116,117,118,119', '127.0.0.1', '内网IP', '[110,111,112,113,114,115,116,117,118,119] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:40:05', 46);
INSERT INTO `sys_oper_log` VALUES (124, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/120,121,122,123,124,125,126,127,128,129', '127.0.0.1', '内网IP', '[120,121,122,123,124,125,126,127,128,129] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:40:07', 47);
INSERT INTO `sys_oper_log` VALUES (125, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/130,131,132,133,134,135,136,163,164,165', '127.0.0.1', '内网IP', '[130,131,132,133,134,135,136,163,164,165] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:40:10', 50);
INSERT INTO `sys_oper_log` VALUES (126, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/166,167,168,169,170,171,172,173,174,175', '127.0.0.1', '内网IP', '[166,167,168,169,170,171,172,173,174,175] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:40:12', 39);
INSERT INTO `sys_oper_log` VALUES (127, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/176,177,178,179,180,181,182', '127.0.0.1', '内网IP', '[176,177,178,179,180,181,182] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:40:14', 35);
INSERT INTO `sys_oper_log` VALUES (128, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"biz_course,biz_enrollment,biz_schedule,biz_student,biz_teacher\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 18:49:12', 451);
INSERT INTO `sys_oper_log` VALUES (129, '字典类型', 1, 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"课程状态\",\"dictType\":\"biz_course_status\",\"params\":{},\"remark\":\"课程选课状态\",\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:04:54', 27);
INSERT INTO `sys_oper_log` VALUES (130, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"可选\",\"dictSort\":0,\"dictType\":\"biz_course_status\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:06:10', 23);
INSERT INTO `sys_oper_log` VALUES (131, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已满\",\"dictSort\":0,\"dictType\":\"biz_course_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:06:34', 25);
INSERT INTO `sys_oper_log` VALUES (132, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"course\",\"className\":\"Course\",\"columns\":[{\"capJavaField\":\"CourseId\",\"columnComment\":\"课程ID\",\"columnId\":1,\"columnName\":\"course_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"courseId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CourseCode\",\"columnComment\":\"课程代码\",\"columnId\":2,\"columnName\":\"course_code\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"courseCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CourseName\",\"columnComment\":\"课程名称\",\"columnId\":3,\"columnName\":\"course_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"courseName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ClassNo\",\"columnComment\":\"班级编号\",\"columnId\":4,\"columnName\":\"class_no\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:16:00', 126);
INSERT INTO `sys_oper_log` VALUES (133, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"student\",\"className\":\"Student\",\"columns\":[{\"capJavaField\":\"StudentId\",\"columnComment\":\"学生ID\",\"columnId\":23,\"columnName\":\"student_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"studentId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StudentName\",\"columnComment\":\"学生姓名\",\"columnId\":24,\"columnName\":\"student_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"studentName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StudentNo\",\"columnComment\":\"学号\",\"columnId\":25,\"columnName\":\"student_no\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"studentNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Major\",\"columnComment\":\"专业\",\"columnId\":26,\"columnName\":\"major\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"is', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:19:12', 67);
INSERT INTO `sys_oper_log` VALUES (134, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"Teacher\",\"columns\":[{\"capJavaField\":\"TeacherId\",\"columnComment\":\"教师ID\",\"columnId\":33,\"columnName\":\"teacher_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherName\",\"columnComment\":\"教师姓名\",\"columnId\":34,\"columnName\":\"teacher_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherNo\",\"columnComment\":\"工号\",\"columnId\":35,\"columnName\":\"teacher_no\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SysUserId\",\"columnComment\":\"关联系统用户ID\",\"columnId\":36,\"columnName\":\"sys_user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"0\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:20:16', 57);
INSERT INTO `sys_oper_log` VALUES (135, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"schedule\",\"className\":\"Schedule\",\"columns\":[{\"capJavaField\":\"ScheduleId\",\"columnComment\":\"排课ID\",\"columnId\":18,\"columnName\":\"schedule_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"scheduleId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CourseId\",\"columnComment\":\"关联课程ID\",\"columnId\":19,\"columnName\":\"course_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"courseId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DayOfWeek\",\"columnComment\":\"星期几\",\"columnId\":20,\"columnName\":\"day_of_week\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"dayOfWeek\",\"javaType\":\"Integer\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Section\",\"columnComment\":\"节次\",\"columnId\":21,\"columnName\":\"section\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:22:23', 44);
INSERT INTO `sys_oper_log` VALUES (136, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"enrollment\",\"className\":\"Enrollment\",\"columns\":[{\"capJavaField\":\"EnrollmentId\",\"columnComment\":\"选课记录ID\",\"columnId\":11,\"columnName\":\"enrollment_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"enrollmentId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StudentId\",\"columnComment\":\"学生ID\",\"columnId\":12,\"columnName\":\"student_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"studentId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CourseId\",\"columnComment\":\"课程ID\",\"columnId\":13,\"columnName\":\"course_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"courseId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StudentNo\",\"columnComment\":\"冗余学号\",\"columnId\":14,\"columnName\":\"student_no\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-24 18:49:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isEdit\":\"0\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:24:41', 51);
INSERT INTO `sys_oper_log` VALUES (137, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"教务管理\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"academic\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:27:34', 23);
INSERT INTO `sys_oper_log` VALUES (138, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"biz_course,biz_enrollment,biz_schedule,biz_student,biz_teacher\"}', NULL, 0, NULL, '2025-12-24 19:29:52', 1146);
INSERT INTO `sys_oper_log` VALUES (139, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"seudent/student/index\",\"createTime\":\"2025-12-24 19:33:03\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2019,\"menuName\":\"学生档案\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"student\",\"perms\":\"seudent:student:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:44:20', 224);
INSERT INTO `sys_oper_log` VALUES (140, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"teacher/teacher/index\",\"createTime\":\"2025-12-24 19:33:10\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2025,\"menuName\":\"教师档案\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"teacher\",\"perms\":\"teacher:teacher:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:44:33', 21);
INSERT INTO `sys_oper_log` VALUES (141, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"course/course/index\",\"createTime\":\"2025-12-24 19:32:44\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2001,\"menuName\":\"课程班级信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"course\",\"perms\":\"course:course:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:44:44', 19);
INSERT INTO `sys_oper_log` VALUES (142, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"enrollment/enrollment/index\",\"createTime\":\"2025-12-24 19:32:51\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2007,\"menuName\":\"学生选课记录\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"enrollment\",\"perms\":\"enrollment:enrollment:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:44:54', 17);
INSERT INTO `sys_oper_log` VALUES (143, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"schedule/schedule/index\",\"createTime\":\"2025-12-24 19:32:57\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2013,\"menuName\":\"排课时间\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"schedule\",\"perms\":\"schedule:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:45:03', 26);
INSERT INTO `sys_oper_log` VALUES (144, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"course/market\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"学生选课中心\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"market\",\"perms\":\"course:market:list\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:46:40', 29);
INSERT INTO `sys_oper_log` VALUES (145, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"course/mySchedule\",\"createBy\":\"admin\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"我的课表\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"schedule/my\",\"perms\":\"course:schedule:my\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:47:24', 19);
INSERT INTO `sys_oper_log` VALUES (146, '角色管理', 2, 'com.ruoyi.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-12-24 18:31:49\",\"dataScope\":\"1\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[2000,2031,2032],\"params\":{},\"roleId\":100,\"roleKey\":\"student\",\"roleName\":\"学生\",\"roleSort\":3,\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:48:09', 81);
INSERT INTO `sys_oper_log` VALUES (147, '角色管理', 2, 'com.ruoyi.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-12-24 18:32:10\",\"dataScope\":\"1\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[2000,2032],\"params\":{},\"roleId\":101,\"roleKey\":\"teacher\",\"roleName\":\"教师\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 19:48:49', 45);
INSERT INTO `sys_oper_log` VALUES (148, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/course/market\",\"createTime\":\"2025-12-24 19:46:40\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2031,\"menuName\":\"学生选课中心\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"market\",\"perms\":\"course:market:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-24 22:45:15', 29);
INSERT INTO `sys_oper_log` VALUES (149, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"enrollment/schedule/index\",\"createTime\":\"2025-12-24 19:47:24\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2032,\"menuName\":\"我的课表\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"enrollment/schedule\",\"perms\":\"enrollment:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 23:42:46', 66);
INSERT INTO `sys_oper_log` VALUES (150, '学生选课记录', 2, 'com.ruoyi.system.controller.EnrollmentController.edit()', 'PUT', 1, 'admin', '研发部门', '/enrollment/enrollment', '127.0.0.1', '内网IP', '{\"courseId\":1,\"courseName\":\"数据库原理(1)\",\"enrollTime\":\"2025-12-26\",\"enrollmentId\":1,\"params\":{},\"studentId\":1,\"studentName\":\"赵伟\",\"studentNo\":\"23121301\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 23:43:27', 17);
INSERT INTO `sys_oper_log` VALUES (151, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"enrollment/schedule/index\",\"createTime\":\"2025-12-24 19:47:24\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2032,\"menuName\":\"我的课表\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"/enrollment/schedule/index\",\"perms\":\"enrollment:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 23:48:22', 17);
INSERT INTO `sys_oper_log` VALUES (152, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"enrollment/schedule/index\",\"createTime\":\"2025-12-24 19:47:24\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2032,\"menuName\":\"我的课表\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2000,\"path\":\"enrollment/schedule\",\"perms\":\"enrollment:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 23:51:36', 22);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-12-24 14:17:23', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 102 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-12-24 14:17:23', '', NULL, '普通角色');
INSERT INTO `sys_role` VALUES (100, '学生', 'student', 3, '1', 1, 1, '0', '0', 'admin', '2025-12-24 18:31:49', 'admin', '2025-12-24 19:48:09', NULL);
INSERT INTO `sys_role` VALUES (101, '教师', 'teacher', 2, '1', 1, 1, '0', '0', 'admin', '2025-12-24 18:32:10', 'admin', '2025-12-24 19:48:49', NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);
INSERT INTO `sys_role_menu` VALUES (100, 2000);
INSERT INTO `sys_role_menu` VALUES (100, 2031);
INSERT INTO `sys_role_menu` VALUES (100, 2032);
INSERT INTO `sys_role_menu` VALUES (101, 2000);
INSERT INTO `sys_role_menu` VALUES (101, 2032);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 183 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-26 23:51:05', '2025-12-24 14:17:23', 'admin', '2025-12-24 14:17:23', '', NULL, '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-24 21:37:55', '2025-12-24 14:17:23', 'admin', '2025-12-24 14:17:23', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (100, 201, '10001', '李卫民', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-24 21:48:40', NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (101, 201, '10002', '刘悦', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (102, 201, '10003', '李晓强', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (103, 201, '10004', '刘洋', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (104, 201, '10005', '宋安平', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (105, 201, '10006', '余航', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (106, 201, '10007', '沈俊', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (107, 201, '10008', '周健航', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (108, 201, '10009', '滕中梅', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (109, 201, '10010', '魏晓', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (110, 201, '10011', '许东', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (111, 201, '10012', '牛志华', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (112, 201, '10013', '陈雪', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (113, 201, '10014', '崔阳光', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (114, 201, '10015', '刘方方', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (115, 201, '10016', '支小莉', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (116, 201, '10017', '王路', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (117, 201, '10018', '陈侨川', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (118, 201, '10019', '张云华', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (119, 201, '10020', '雷州', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (120, 201, '10021', '王冰', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (121, 201, '10022', '徐凌宇', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (122, 201, '10023', '王鹏', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (123, 201, '10024', '王含章', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (124, 201, '10025', '李颖', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (125, 201, '10026', '王昊', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (126, 201, '10027', '张惠然', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (127, 201, '10028', '辛立明', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (128, 201, '10029', '刘娜', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (129, 201, '10030', '孙轲', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (130, 201, '10031', '隋智美', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (131, 201, '10032', '刘月华', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (132, 201, '10033', '武频', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (133, 201, '10034', '马丽艳', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (134, 201, '10035', '戴佳筑', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (135, 201, '10036', '杨军港', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (136, 201, '10037', '李玉峰', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成教师账号');
INSERT INTO `sys_user` VALUES (163, 202, '23121301', '赵伟', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-26 23:51:51', NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (164, 202, '23121302', '杨军', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (165, 202, '23121303', '黄艳', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (166, 202, '23121304', '周磊', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (167, 202, '23121305', '王娜', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (168, 202, '23121306', '张军', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (169, 202, '23121307', '陈静', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (170, 202, '23121308', '吴伟', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (171, 202, '23121309', '王强', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (172, 202, '23121310', '陈杰', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (173, 202, '23121311', '赵磊', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (174, 202, '23121312', '赵艳', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (175, 202, '23121313', '赵艳', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (176, 202, '23121314', '张娜', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (177, 202, '23121315', '王强', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (178, 202, '23121316', '黄强', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (179, 202, '23121317', '杨伟', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (180, 202, '23121318', '赵军', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (181, 202, '23121319', '杨勇', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');
INSERT INTO `sys_user` VALUES (182, 202, '23121320', '黄伟', '00', '', '', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, 'admin', '2025-12-24 18:36:00', '', NULL, '自动生成学生账号');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (100, 101);
INSERT INTO `sys_user_role` VALUES (101, 101);
INSERT INTO `sys_user_role` VALUES (102, 101);
INSERT INTO `sys_user_role` VALUES (103, 101);
INSERT INTO `sys_user_role` VALUES (104, 101);
INSERT INTO `sys_user_role` VALUES (105, 101);
INSERT INTO `sys_user_role` VALUES (106, 101);
INSERT INTO `sys_user_role` VALUES (107, 101);
INSERT INTO `sys_user_role` VALUES (108, 101);
INSERT INTO `sys_user_role` VALUES (109, 101);
INSERT INTO `sys_user_role` VALUES (110, 101);
INSERT INTO `sys_user_role` VALUES (111, 101);
INSERT INTO `sys_user_role` VALUES (112, 101);
INSERT INTO `sys_user_role` VALUES (113, 101);
INSERT INTO `sys_user_role` VALUES (114, 101);
INSERT INTO `sys_user_role` VALUES (115, 101);
INSERT INTO `sys_user_role` VALUES (116, 101);
INSERT INTO `sys_user_role` VALUES (117, 101);
INSERT INTO `sys_user_role` VALUES (118, 101);
INSERT INTO `sys_user_role` VALUES (119, 101);
INSERT INTO `sys_user_role` VALUES (120, 101);
INSERT INTO `sys_user_role` VALUES (121, 101);
INSERT INTO `sys_user_role` VALUES (122, 101);
INSERT INTO `sys_user_role` VALUES (123, 101);
INSERT INTO `sys_user_role` VALUES (124, 101);
INSERT INTO `sys_user_role` VALUES (125, 101);
INSERT INTO `sys_user_role` VALUES (126, 101);
INSERT INTO `sys_user_role` VALUES (127, 101);
INSERT INTO `sys_user_role` VALUES (128, 101);
INSERT INTO `sys_user_role` VALUES (129, 101);
INSERT INTO `sys_user_role` VALUES (130, 101);
INSERT INTO `sys_user_role` VALUES (131, 101);
INSERT INTO `sys_user_role` VALUES (132, 101);
INSERT INTO `sys_user_role` VALUES (133, 101);
INSERT INTO `sys_user_role` VALUES (134, 101);
INSERT INTO `sys_user_role` VALUES (135, 101);
INSERT INTO `sys_user_role` VALUES (136, 101);
INSERT INTO `sys_user_role` VALUES (163, 100);
INSERT INTO `sys_user_role` VALUES (164, 100);
INSERT INTO `sys_user_role` VALUES (165, 100);
INSERT INTO `sys_user_role` VALUES (166, 100);
INSERT INTO `sys_user_role` VALUES (167, 100);
INSERT INTO `sys_user_role` VALUES (168, 100);
INSERT INTO `sys_user_role` VALUES (169, 100);
INSERT INTO `sys_user_role` VALUES (170, 100);
INSERT INTO `sys_user_role` VALUES (171, 100);
INSERT INTO `sys_user_role` VALUES (172, 100);
INSERT INTO `sys_user_role` VALUES (173, 100);
INSERT INTO `sys_user_role` VALUES (174, 100);
INSERT INTO `sys_user_role` VALUES (175, 100);
INSERT INTO `sys_user_role` VALUES (176, 100);
INSERT INTO `sys_user_role` VALUES (177, 100);
INSERT INTO `sys_user_role` VALUES (178, 100);
INSERT INTO `sys_user_role` VALUES (179, 100);
INSERT INTO `sys_user_role` VALUES (180, 100);
INSERT INTO `sys_user_role` VALUES (181, 100);
INSERT INTO `sys_user_role` VALUES (182, 100);

SET FOREIGN_KEY_CHECKS = 1;
