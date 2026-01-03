<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="课程名称" prop="courseName">
        <el-input
          v-model="queryParams.courseName"
          placeholder="请输入课程名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <!-- 调试信息 -->
    <div v-if="!loading && courseGroups.length === 0" style="text-align: center; padding: 20px; color: #999;">
      暂无课程数据
    </div>

    <!-- 菜单式课程列表 -->
    <el-collapse v-loading="loading" v-model="activeNames" v-if="courseGroups.length > 0">
      <el-collapse-item
        v-for="(courseGroup, index) in courseGroups"
        :key="courseGroup.courseName || index"
        :name="courseGroup.courseName || 'course-' + index"
        :title="courseGroup.courseName + ' (' + (courseGroup.credit || 0) + '学分)'"
      >
        <template #title>
          <div class="course-header">
            <span class="course-name">{{ courseGroup.courseName }}</span>
            <span class="course-info">{{ courseGroup.credit || 0 }}学分 · {{ courseGroup.teachers ? courseGroup.teachers.length : 0 }}个教学班</span>
          </div>
        </template>

        <!-- 教师列表 -->
        <div class="teacher-list" v-if="courseGroup.teachers && courseGroup.teachers.length > 0">
          <div
            v-for="course in courseGroup.teachers"
            :key="course.courseId || 'course-' + index"
            class="teacher-item"
          >
            <div class="teacher-info">
              <div class="teacher-basic">
                <span class="teacher-name">{{ course.teacherName }}</span>
                <span class="teacher-status">
                  <el-tag v-if="course.status == '0'" type="success" size="small">可选</el-tag>
                  <el-tag v-else-if="course.status == '1'" type="danger" size="small">已满</el-tag>
                  <el-tag v-else type="info" size="small">未开启</el-tag>
                </span>
              </div>

              <div class="course-details">
                <div class="detail-item">
                  <span class="label">容量：</span>
                  <span class="value">{{ course.capacity }}</span>
                </div>
                <div class="detail-item">
                  <span class="label">已选：</span>
                  <span class="value">{{ course.enrolledNum }}</span>
                </div>
                <div class="detail-item progress-item">
                  <el-progress
                    :percentage="calculatePercentage(course.enrolledNum, course.capacity)"
                    :format="() => course.enrolledNum + '/' + course.capacity"
                    :status="course.enrolledNum >= course.capacity ? 'exception' : 'success'"
                    :stroke-width="8"
                  ></el-progress>
                </div>
              </div>
            </div>

            <div class="action-buttons">
              <!-- 已选课程 -->
              <el-button
                v-if="course.isSelected"
                size="small"
                type="danger"
                icon="el-icon-minus"
                @click="handleDrop(course)"
              >
                退课
              </el-button>
              <!-- 可选课程 -->
              <el-button
                v-else-if="course.status == '0' && course.enrolledNum < course.capacity"
                size="small"
                type="primary"
                icon="el-icon-plus"
                @click="handleSelect(course)"
              >
                选课
              </el-button>
              <!-- 已满或不可选课程 -->
              <el-button
                v-else
                size="small"
                type="info"
                disabled
              >
                禁选
              </el-button>
            </div>
          </div>
        </div>
      </el-collapse-item>
    </el-collapse>

    <!-- 分页暂时移除，因为分组显示不需要分页 -->
  </div>
</template>

<script setup name="Market">
import { listCourseMarket, listCourseMarketGrouped } from "@/api/course/course";
import { selectCourse, listMyCourses, dropCourse } from "@/api/system/enrollment";

const { proxy } = getCurrentInstance();

const courseGroups = ref([]); // 按课程分组的数据
const myCourses = ref([]); // 学生的已选课程
const loading = ref(false); // 暂时设为false进行调试
const showSearch = ref(true);
const activeNames = ref([]); // 展开的折叠面板

// 临时添加测试数据
courseGroups.value = [
  {
    courseName: "测试课程1",
    credit: 2,
    teachers: [
      {
        courseId: 1,
        teacherName: "老师A",
        capacity: 50,
        enrolledNum: 30,
        status: "0",
        credits: 2
      },
      {
        courseId: 2,
        teacherName: "老师B",
        capacity: 40,
        enrolledNum: 40,
        status: "1",
        credits: 2
      }
    ]
  },
  {
    courseName: "测试课程2",
    credit: 3,
    teachers: [
      {
        courseId: 3,
        teacherName: "老师C",
        capacity: 30,
        enrolledNum: 20,
        status: "0",
        credits: 3
      }
    ]
  }
];

const data = reactive({
  queryParams: {
    courseName: null
    // 只保留课程名称搜索，移除分页参数（分组显示不需要分页）
  }
});

const { queryParams } = toRefs(data);

/** 查询课程列表 */
function getList() {
  loading.value = true;

  // 暂时使用原来的API进行测试
  Promise.all([
    listCourseMarket({ pageNum: 1, pageSize: 100 }),
    listMyCourses({ pageNum: 1, pageSize: 1000 }) // 获取所有已选课程
  ]).then(([courseResponse, myCourseResponse]) => {
    // 临时使用原来的数据结构进行测试
    const courses = courseResponse.rows || [];
    console.log('原始课程数据:', courses);

    // 手动分组（临时测试）
    const courseMap = {};
    courses.forEach(course => {
      const key = course.courseName;
      if (!courseMap[key]) {
        courseMap[key] = [];
      }
      courseMap[key].push(course);
    });

    courseGroups.value = Object.entries(courseMap).map(([courseName, teachers]) => ({
      courseName,
      credit: teachers[0]?.credits || 0,
      teachers
    }));

    myCourses.value = myCourseResponse.rows || [];

    console.log('转换后的分组数据:', courseGroups.value);

    // 标记已选课程
    markSelectedCourses();

    loading.value = false;
  }).catch(err => {
    console.error("加载失败", err);
    console.error("错误详情:", err.response || err);
    proxy.$modal.msgError("加载课程列表失败，请稍后重试。" + (err.response?.data?.msg || ""));
    courseGroups.value = [];
    myCourses.value = [];
    loading.value = false;
  });
}

/** 标记已选课程 */
function markSelectedCourses() {
  const selectedCourseIds = new Set(myCourses.value.map(course => course.courseId));

  // 遍历所有课程组和其中的教师课程
  courseGroups.value.forEach(courseGroup => {
    courseGroup.teachers.forEach(course => {
      course.isSelected = selectedCourseIds.has(course.courseId);
    });
  });
}

/** 计算进度条百分比 */
function calculatePercentage(num, total) {
  if (!total || total === 0) return 100;
  let p = Math.floor((num / total) * 100);
  return p > 100 ? 100 : p;
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryForm");
  handleQuery();
}

/** 核心业务：点击选课 */
function handleSelect(row) {
  const courseName = row.courseName;
  const courseId = row.courseId;

  proxy.$modal.confirm('确认要选择课程 "' + courseName + '" 吗？').then(function() {
    // 调用后端选课接口
    return selectCourse({ courseId: courseId });
  }).then(() => {
    proxy.$modal.msgSuccess("选课成功！");
    getList(); // 刷新列表，更新剩余名额和已选状态
  }).catch((error) => {
    // 解析并美化错误信息
    let errorMsg = error?.response?.data?.msg || error?.message || "选课失败，请稍后重试";

    // 根据不同错误类型提供更友好的提示（注意处理顺序，避免重复匹配）
    if (errorMsg.includes("未绑定学生档案")) {
      errorMsg = "选课失败：您的账号未绑定学生信息，请联系管理员进行绑定。";
    } else if (errorMsg.includes("课程不存在")) {
      errorMsg = "选课失败：该课程信息不存在，请刷新页面重试。";
    } else if (errorMsg.includes("不能再选择同一课程的其他老师班级")) {
      // 互斥性错误，后端已经提供了完整的错误信息
      errorMsg = errorMsg;
    } else if (errorMsg.includes("时间冲突")) {
      // 时间冲突错误，后端已经提供了完整的错误信息
      errorMsg = errorMsg;
    } else if (errorMsg.includes("重复选择") || errorMsg.includes("您已选修过该课程")) {
      errorMsg = "选课失败：您已经选择过这门课程了。";
    } else if (errorMsg.includes("暂未开放") || errorMsg.includes("已满")) {
      errorMsg = "选课失败：" + errorMsg;
    } else if (errorMsg.includes("名额已满")) {
      errorMsg = "选课失败：课程名额已满，请选择其他课程。";
    } else if (errorMsg.includes("用户未登录")) {
      errorMsg = "选课失败：登录已过期，请重新登录。";
    } else if (errorMsg.includes("Column 'course_id'") || errorMsg.includes("ambiguous") ||
               errorMsg.includes("SQLIntegrityConstraintViolationException")) {
      errorMsg = "选课失败：您已经选择过这门课程了。";
    } else {
      // 其他未知错误，添加统一前缀
      errorMsg = "选课失败：" + errorMsg;
    }

    proxy.$modal.msgError(errorMsg);
  });
}

/** 退课功能 */
function handleDrop(row) {
  const courseName = row.courseName;
  // 找到对应的选课记录ID
  const selectedCourse = myCourses.value.find(course => course.courseId === row.courseId);

  if (!selectedCourse) {
    proxy.$modal.msgError("未找到选课记录，请刷新页面重试");
    return;
  }

  proxy.$modal.confirm('确认要退选课程 "' + courseName + '" 吗？').then(function() {
    // 调用后端退课接口
    return dropCourse(selectedCourse.enrollmentId);
  }).then(() => {
    proxy.$modal.msgSuccess("退课成功！");
    getList(); // 刷新列表，更新剩余名额和已选状态
  }).catch((error) => {
    // 解析并美化错误信息
    let errorMsg = error?.response?.data?.msg || error?.message || "退课失败，请稍后重试";

    // 根据不同错误类型提供更友好的提示
    if (errorMsg.includes("未绑定学生档案")) {
      errorMsg = "退课失败：您的账号未绑定学生信息，请联系管理员进行绑定。";
    } else if (errorMsg.includes("选课记录不存在")) {
      errorMsg = "退课失败：该选课记录不存在，请刷新页面重试。";
    } else if (errorMsg.includes("无权操作")) {
      errorMsg = "退课失败：您只能退选自己的课程。";
    } else if (errorMsg.includes("用户未登录")) {
      errorMsg = "退课失败：登录已过期，请重新登录。";
    }

    proxy.$modal.msgError(errorMsg);
  });
}

getList();
</script>

<style scoped>
.course-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
}

.course-name {
  font-weight: bold;
  font-size: 16px;
}

.course-info {
  font-size: 12px;
  color: #909399;
}

.teacher-list {
  margin-top: 10px;
}

.teacher-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid #f0f0f0;
}

.teacher-item:last-child {
  border-bottom: none;
}

.teacher-info {
  flex: 1;
}

.teacher-basic {
  display: flex;
  align-items: center;
  margin-bottom: 8px;
}

.teacher-name {
  font-weight: 500;
  margin-right: 12px;
}

.course-details {
  display: flex;
  gap: 20px;
  align-items: center;
}

.detail-item {
  display: flex;
  align-items: center;
  font-size: 13px;
}

.detail-item .label {
  color: #909399;
  margin-right: 4px;
}

.progress-item {
  min-width: 120px;
}

.action-buttons {
  margin-left: 20px;
}

.pagination-container {
  margin-top: 20px;
  text-align: center;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .teacher-item {
    flex-direction: column;
    align-items: flex-start;
  }

  .action-buttons {
    margin-left: 0;
    margin-top: 10px;
    width: 100%;
    text-align: right;
  }

  .course-details {
    flex-wrap: wrap;
    gap: 10px;
  }
}
</style>