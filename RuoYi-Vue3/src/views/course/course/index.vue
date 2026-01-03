<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="课程代码" prop="courseCode">
        <el-input
          v-model="queryParams.courseCode"
          placeholder="请输入课程代码"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="课程名称" prop="courseName">
        <el-input
          v-model="queryParams.courseName"
          placeholder="请输入课程名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="班级编号" prop="classNo">
        <el-input
          v-model="queryParams.classNo"
          placeholder="请输入班级编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="授课教师" prop="teacherName">
        <el-input
          v-model="queryParams.teacherName"
          placeholder="请输入授课教师"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="课程容量" prop="capacity">
        <el-input
          v-model="queryParams.capacity"
          placeholder="请输入课程容量"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="课程状态(0=可选,1=已满)" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择课程状态(0=可选,1=已满)" clearable>
          <el-option
            v-for="dict in biz_course_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['course:course:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['course:course:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['course:course:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['course:course:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="courseList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="课程ID" align="center" prop="courseId" />
      <el-table-column label="课程代码" align="center" prop="courseCode" />
      <el-table-column label="课程名称" align="center" prop="courseName" />
      <el-table-column label="班级编号" align="center" prop="classNo" />
      <el-table-column label="授课教师" align="center" prop="teacherName" />
      <el-table-column label="课程容量" align="center" prop="capacity" />
      <el-table-column label="已选人数" align="center" prop="enrolledNum" />
      <el-table-column label="学分" align="center" prop="credits" />
      <el-table-column label="课程状态(0=可选,1=已满)" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="biz_course_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['course:course:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['course:course:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
      v-show="total>0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改课程班级信息对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="courseRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="课程代码" prop="courseCode">
          <el-input v-model="form.courseCode" placeholder="请输入课程代码" />
        </el-form-item>
        <el-form-item label="课程名称" prop="courseName">
          <el-input v-model="form.courseName" placeholder="请输入课程名称" />
        </el-form-item>
        <el-form-item label="授课教师" prop="teacherName">
          <el-input v-model="form.teacherName" placeholder="请输入授课教师" />
        </el-form-item>
        <el-form-item label="课程容量" prop="capacity">
          <el-input v-model="form.capacity" placeholder="请输入课程容量" />
        </el-form-item>
        <el-form-item label="学分" prop="credits">
          <el-input-number v-model="form.credits" :min="0" :max="10" placeholder="请输入学分" />
        </el-form-item>
        <el-form-item label="课程状态(0=可选,1=已满)" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio
              v-for="dict in biz_course_status"
              :key="dict.value"
              :label="dict.value"
            >{{dict.label}}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-divider content-position="center">排课时间信息</el-divider>
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="Plus" @click="handleAddSchedule">添加</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="Delete" @click="handleDeleteSchedule">删除</el-button>
          </el-col>
        </el-row>
        <el-table :data="scheduleList" :row-class-name="rowScheduleIndex" @selection-change="handleScheduleSelectionChange" ref="schedule">
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" prop="index" width="50"/>
          <el-table-column label="星期几" prop="dayOfWeek" width="150">
            <template #default="scope">
              <el-select v-model="scope.row.dayOfWeek" placeholder="请选择星期几" clearable>
                <el-option label="星期一" value="星期一" />
                <el-option label="星期二" value="星期二" />
                <el-option label="星期三" value="星期三" />
                <el-option label="星期四" value="星期四" />
                <el-option label="星期五" value="星期五" />
                <el-option label="星期六" value="星期六" />
                <el-option label="星期日" value="星期日" />
              </el-select>
            </template>
          </el-table-column>
          <el-table-column label="节次" prop="section" width="150">
            <template #default="scope">
              <el-input v-model="scope.row.section" placeholder="请输入节次" />
            </template>
          </el-table-column>
          <el-table-column label="周次范围" prop="weekRange" width="150">
            <template #default="scope">
              <el-input v-model="scope.row.weekRange" placeholder="请输入周次范围" />
            </template>
          </el-table-column>
        </el-table>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Course">
import { listCourse, getCourse, delCourse, addCourse, updateCourse } from "@/api/course/course"

const { proxy } = getCurrentInstance()
const { biz_course_status } = proxy.useDict('biz_course_status')

const courseList = ref([])
const scheduleList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const checkedSchedule = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    courseCode: null,
    courseName: null,
    classNo: null,
    teacherName: null,
    capacity: null,
    status: null,
  },
  rules: {
    courseCode: [
      { required: true, message: "课程代码不能为空", trigger: "blur" }
    ],
    courseName: [
      { required: true, message: "课程名称不能为空", trigger: "blur" }
    ],
    teacherName: [
      { required: true, message: "授课教师不能为空", trigger: "blur" }
    ],
    capacity: [
      { required: true, message: "课程容量不能为空", trigger: "blur" }
    ],
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询课程班级信息列表 */
function getList() {
  loading.value = true
  listCourse(queryParams.value).then(response => {
    courseList.value = response.rows
    total.value = response.total
    loading.value = false
  })
}

// 取消按钮
function cancel() {
  open.value = false
  reset()
}

// 表单重置
function reset() {
  form.value = {
    courseId: null,
    courseCode: null,
    courseName: null,
    classNo: null,
    teacherName: null,
    capacity: null,
    enrolledNum: null,
    credits: 0,
    status: null,
    createBy: null,
    createTime: null
  }
  scheduleList.value = []
  proxy.resetForm("courseRef")
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.courseId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加课程班级信息"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _courseId = row.courseId || ids.value
  getCourse(_courseId).then(response => {
    form.value = response.data
    scheduleList.value = response.data.scheduleList
    open.value = true
    title.value = "修改课程班级信息"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["courseRef"].validate(valid => {
    if (valid) {
      form.value.scheduleList = scheduleList.value
      if (form.value.courseId != null) {
        updateCourse(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addCourse(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功")
          open.value = false
          getList()
        })
      }
    }
  })
}

/** 删除按钮操作 */
function handleDelete(row) {
  const _courseIds = row.courseId || ids.value
  proxy.$modal.confirm('是否确认删除课程班级信息编号为"' + _courseIds + '"的数据项？').then(function() {
    return delCourse(_courseIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 排课时间序号 */
function rowScheduleIndex({ row, rowIndex }) {
  row.index = rowIndex + 1
}

/** 排课时间添加按钮操作 */
function handleAddSchedule() {
  let obj = {}
  obj.dayOfWeek = ""
  obj.section = ""
  obj.weekRange = ""
  scheduleList.value.push(obj)
}

/** 排课时间删除按钮操作 */
function handleDeleteSchedule() {
  if (checkedSchedule.value.length == 0) {
    proxy.$modal.msgError("请先选择要删除的排课时间数据")
  } else {
    const schedules = scheduleList.value
    const checkedSchedules = checkedSchedule.value
    scheduleList.value = schedules.filter(function(item) {
      return checkedSchedules.indexOf(item.index) == -1
    })
  }
}

/** 复选框选中数据 */
function handleScheduleSelectionChange(selection) {
  checkedSchedule.value = selection.map(item => item.index)
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('course/course/export', {
    ...queryParams.value
  }, `course_${new Date().getTime()}.xlsx`)
}

getList()
</script>
