<template>
  <div class="app-container">
    <!-- 班级选择区域 -->
    <el-card class="class-selector-card" shadow="never" v-if="!selectedClass">
      <template #header>
        <div class="card-header">
          <span>选择要查看的班级</span>
        </div>
      </template>

      <el-table
        v-loading="classLoading"
        :data="teacherClasses"
        border
        style="width: 100%"
        :show-header="true"
        max-height="400"
      >
        <el-table-column label="课程名称" align="center" prop="courseName" min-width="150" />
        <el-table-column label="班级" align="center" prop="classNo" width="120" />
        <el-table-column label="已选人数" align="center" width="100">
          <template #default="scope">
            {{ scope.row.enrolledNum || 0 }}
          </template>
        </el-table-column>
        <el-table-column label="容量" align="center" width="80">
          <template #default="scope">
            {{ scope.row.capacity || 0 }}
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="120" fixed="right">
          <template #default="scope">
            <el-button
              type="primary"
              size="small"
              icon="el-icon-view"
              @click="selectClass(scope.row)"
            >
              查看学生
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 班级学生列表区域 -->
    <el-card v-if="selectedClass" class="student-list-card" shadow="never">
      <template #header>
        <div class="card-header">
          <span>{{ selectedClass.courseName }} - {{ selectedClass.classNo }} 班学生名单</span>
          <el-button type="primary" icon="el-icon-back" @click="backToClassList">返回班级列表</el-button>
        </div>
      </template>

      <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
        <el-form-item label="学号" prop="studentNo">
          <el-input
            v-model="queryParams.studentNo"
            placeholder="请输入学号"
            clearable
            @keyup.enter="handleQuery"
          />
        </el-form-item>
        <el-form-item label="学生姓名" prop="studentName">
          <el-input
            v-model="queryParams.studentName"
            placeholder="请输入学生姓名"
            clearable
            @keyup.enter="handleQuery"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
          <el-button icon="Refresh" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
        <right-toolbar v-model:showSearch="showSearch" @queryTable="getStudentList"></right-toolbar>
      </el-row>

      <el-table v-loading="loading" :data="studentList" @selection-change="handleSelectionChange" border>
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="学号" align="center" prop="studentNo" />
        <el-table-column label="学生姓名" align="center" prop="studentName" />
        <el-table-column label="选课时间" align="center" prop="enrollTime" width="180">
          <template #default="scope">
            <span>{{ parseTime(scope.row.enrollTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
          </template>
        </el-table-column>
        <el-table-column label="联系方式" align="center" prop="phone" width="120" />
      </el-table>

      <pagination
        v-show="total>0"
        :total="total"
        v-model:page="queryParams.pageNum"
        v-model:limit="queryParams.pageSize"
        @pagination="getStudentList"
      />
    </el-card>
  </div>
</template>

<script setup name="MyClasses">
import { listMyCourses } from "@/api/teacher/teacher"
import { getStudentsByClass } from "@/api/teacher/teacher"

const { proxy } = getCurrentInstance()

// 数据定义
const teacherClasses = ref([]) // 教师的班级列表
const selectedClass = ref(null) // 选中的班级
const studentList = ref([]) // 班级学生列表
const classLoading = ref(true)
const loading = ref(false)
const showSearch = ref(true)
const total = ref(0)

// 查询参数
const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    studentNo: null,
    studentName: null
  }
})

const { queryParams } = toRefs(data)

/** 获取教师的班级列表 */
function getTeacherClasses() {
  classLoading.value = true
  listMyCourses({ pageNum: 1, pageSize: 1000 }).then(response => {
    if (response.code === 200) {
      // 按课程和班级分组
      const courses = response.rows || []
      const classMap = new Map()

      courses.forEach(course => {
        const key = `${course.courseId}-${course.classNo || '默认班级'}`
        if (!classMap.has(key)) {
          classMap.set(key, {
            courseId: course.courseId,
            courseName: course.courseName,
            classNo: course.classNo || '默认班级',
            capacity: course.capacity,
            enrolledNum: course.enrolledNum || 0,
            teacherName: course.teacherName
          })
        }
      })

      teacherClasses.value = Array.from(classMap.values())
    } else {
      teacherClasses.value = []
    }
  }).catch(error => {
    console.error("获取班级列表失败:", error)
    teacherClasses.value = []
    proxy.$modal.msgError("获取班级列表失败")
  }).finally(() => {
    classLoading.value = false
  })
}

/** 选择班级查看学生 */
function selectClass(classInfo) {
  selectedClass.value = classInfo
  getStudentList()
}

/** 返回班级列表 */
function backToClassList() {
  selectedClass.value = null
  queryParams.value.studentNo = null
  queryParams.value.studentName = null
}

/** 获取班级学生列表 */
function getStudentList() {
  if (!selectedClass.value) return

  loading.value = true

  // 调用后端API获取指定班级和课程的学生列表
  getStudentsByClass(selectedClass.value.courseId, selectedClass.value.classNo, queryParams.value).then(response => {
    if (response.code === 200) {
      let students = response.rows || response.data || []

      // 前端过滤搜索条件
      if (queryParams.value.studentNo) {
        students = students.filter(student =>
          student.studentNo && student.studentNo.includes(queryParams.value.studentNo)
        )
      }
      if (queryParams.value.studentName) {
        students = students.filter(student =>
          student.studentName && student.studentName.includes(queryParams.value.studentName)
        )
      }

      studentList.value = students
      total.value = students.length
    } else {
      studentList.value = []
      total.value = 0
    }
  }).catch(error => {
    console.error("获取学生列表失败:", error)
    studentList.value = []
    total.value = 0
    proxy.$modal.msgError("获取学生列表失败")
  }).finally(() => {
    loading.value = false
  })
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getStudentList()
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

/** 多选框选中事件 */
function handleSelectionChange(selection) {
  // 处理学生选择逻辑
  console.log('选中的学生:', selection)
}

// 组件挂载时获取班级列表
onMounted(() => {
  getTeacherClasses()
})
</script>

<style scoped lang="scss">
.app-container {
  padding: 20px;
}

.class-selector-card {
  margin-bottom: 20px;
}

.student-list-card {
  margin-top: 20px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 16px;
  font-weight: bold;
}

.class-selector-card .el-table {
  margin-top: 10px;
}

.student-list-card .el-form {
  margin-top: 15px;
}

.mb8 {
  margin-bottom: 8px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .card-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }

  .app-container {
    padding: 10px;
  }
}
</style>

