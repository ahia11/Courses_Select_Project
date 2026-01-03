<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="冗余学号" prop="studentNo">
        <el-input
          v-model="queryParams.studentNo"
          placeholder="请输入冗余学号"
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
      <el-form-item label="课程名称" prop="courseName">
        <el-input
          v-model="queryParams.courseName"
          placeholder="请输入课程名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="任课教师" prop="teacherName">
        <el-input
          v-model="queryParams.teacherName"
          placeholder="请输入任课教师"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="选课时间" style="width: 308px">
        <el-date-picker
          v-model="daterangeEnrollTime"
          value-format="YYYY-MM-DD"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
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
          v-hasPermi="['enrollment:enrollment:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['enrollment:enrollment:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['enrollment:enrollment:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['enrollment:enrollment:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="enrollmentList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="选课记录ID" align="center" prop="enrollmentId" />
      <el-table-column label="学号" align="center" prop="studentNo" />
      <el-table-column label="学生姓名" align="center" prop="studentName" />
      <el-table-column label="课程名称" align="center" prop="courseName" />
      <el-table-column label="任课教师" align="center" prop="teacherName" />
      <el-table-column label="选课时间" align="center" prop="enrollTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.enrollTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['enrollment:enrollment:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['enrollment:enrollment:remove']">删除</el-button>
          <el-button link type="danger" icon="Delete" @click="handleDrop(scope.row)" v-if="hasStudentRole">退课</el-button>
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

    <!-- 添加或修改学生选课记录对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="enrollmentRef" :model="form" :rules="rules" label-width="80px">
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

<script setup name="Enrollment">
import { listEnrollment, getEnrollment, delEnrollment, addEnrollment, updateEnrollment } from "@/api/enrollment/enrollment"
import { listMyCourses, dropCourse } from "@/api/system/enrollment"

const { proxy } = getCurrentInstance()

// 判断是否是学生角色（用于显示退课按钮）
const hasStudentRole = ref(false)

const enrollmentList = ref([])
const open = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")
const daterangeEnrollTime = ref([])

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    studentNo: null,
    studentName: null,
    courseName: null,
    teacherName: null,
    enrollTime: null
  },
  rules: {
  }
})

const { queryParams, form, rules } = toRefs(data)

/** 查询学生选课记录列表 */
function getList() {
  loading.value = true
  queryParams.value.params = {}
  if (null != daterangeEnrollTime.value && '' != daterangeEnrollTime.value) {
    queryParams.value.params["beginEnrollTime"] = daterangeEnrollTime.value[0]
    queryParams.value.params["endEnrollTime"] = daterangeEnrollTime.value[1]
  }
  listEnrollment(queryParams.value).then(response => {
    enrollmentList.value = response.rows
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
    enrollmentId: null,
    studentId: null,
    courseId: null,
    studentNo: null,
    studentName: null,
    courseName: null,
    enrollTime: null
  }
  proxy.resetForm("enrollmentRef")
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  daterangeEnrollTime.value = []
  proxy.resetForm("queryRef")
  handleQuery()
}

// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.enrollmentId)
  single.value = selection.length != 1
  multiple.value = !selection.length
}

/** 新增按钮操作 */
function handleAdd() {
  reset()
  open.value = true
  title.value = "添加学生选课记录"
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset()
  const _enrollmentId = row.enrollmentId || ids.value
  getEnrollment(_enrollmentId).then(response => {
    form.value = response.data
    open.value = true
    title.value = "修改学生选课记录"
  })
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["enrollmentRef"].validate(valid => {
    if (valid) {
      if (form.value.enrollmentId != null) {
        updateEnrollment(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        })
      } else {
        addEnrollment(form.value).then(response => {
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
  const _enrollmentIds = row.enrollmentId || ids.value
  proxy.$modal.confirm('是否确认删除学生选课记录编号为"' + _enrollmentIds + '"的数据项？').then(function() {
    return delEnrollment(_enrollmentIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download('enrollment/enrollment/export', {
    ...queryParams.value
  }, `enrollment_${new Date().getTime()}.xlsx`)
}

/** 退课操作 */
function handleDrop(row) {
  const courseName = row.courseName
  proxy.$modal.confirm('确认要退选课程 "' + courseName + '" 吗？').then(function() {
    return dropCourse(row.enrollmentId)
  }).then(() => {
    proxy.$modal.msgSuccess("退课成功")
    getList()
  }).catch((error) => {
    const errorMsg = error?.response?.data?.msg || error?.message || "退课失败，请稍后重试"
    proxy.$modal.msgError(errorMsg)
  })
}

// 检查用户角色
onMounted(() => {
  // 这里可以根据实际需求判断用户角色
  // 暂时默认显示退课按钮，实际应该根据用户权限判断
  hasStudentRole.value = true
})

getList()
</script>
