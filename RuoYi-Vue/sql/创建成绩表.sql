-- ============================================
-- 创建成绩表 biz_score
-- ============================================

-- 检查表是否存在
-- SELECT COUNT(*) FROM information_schema.tables 
-- WHERE table_schema = DATABASE() AND table_name = 'biz_score';

-- 如果表不存在，执行以下SQL创建表
CREATE TABLE IF NOT EXISTS `biz_score` (
  `score_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '成绩ID',
  `enrollment_id` bigint(20) DEFAULT NULL COMMENT '选课记录ID',
  `student_id` bigint(20) DEFAULT NULL COMMENT '学生ID',
  `student_no` varchar(50) DEFAULT NULL COMMENT '冗余学号',
  `student_name` varchar(100) DEFAULT NULL COMMENT '冗余姓名',
  `course_id` bigint(20) DEFAULT NULL COMMENT '课程ID',
  `course_name` varchar(200) DEFAULT NULL COMMENT '冗余课名',
  `teacher_name` varchar(100) DEFAULT NULL COMMENT '任课教师',
  `usual_score` decimal(5,2) DEFAULT NULL COMMENT '平时分',
  `final_score` decimal(5,2) DEFAULT NULL COMMENT '期末成绩',
  `usual_weight` decimal(5,2) DEFAULT NULL COMMENT '平时分权重（百分比）',
  `final_weight` decimal(5,2) DEFAULT NULL COMMENT '期末成绩权重（百分比）',
  `total_score` decimal(5,2) DEFAULT NULL COMMENT '总成绩',
  `grade` varchar(10) DEFAULT NULL COMMENT '等级',
  `record_time` datetime DEFAULT NULL COMMENT '录入时间',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`score_id`),
  KEY `idx_enrollment_id` (`enrollment_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_course_id` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩信息表';

-- 验证表是否创建成功
-- SELECT * FROM biz_score LIMIT 1;






