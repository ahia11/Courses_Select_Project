<template>
  <div class="app-container">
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
      <el-form-item label="课程名称" prop="courseName">
        <el-input
          v-model="queryParams.courseName"
          placeholder="请输入课程名称"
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
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="enrollmentList" border>
      <el-table-column label="序号" type="index" width="50" align="center" />
      <el-table-column label="学号" align="center" prop="studentNo" />
      <el-table-column label="学生姓名" align="center" prop="studentName" />
      <el-table-column label="课程名称" align="center" prop="courseName" min-width="150" />
      <el-table-column label="选课时间" align="center" prop="enrollTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.enrollTime, '{y}-{m}-{d}') }}</span>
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
  </div>
</template>

<script setup name="MyStudents">
import { listMyStudents } from "@/api/teacher/teacher"

const { proxy } = getCurrentInstance()

const enrollmentList = ref([])
const loading = ref(true)
const showSearch = ref(true)
const total = ref(0)

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    studentNo: null,
    studentName: null,
    courseName: null
  }
})

const { queryParams } = toRefs(data)

/** 查询我的学生列表 */
function getList() {
  loading.value = true
  listMyStudents(queryParams.value).then(response => {
    // 前端过滤
    let list = response.rows || []
    if (queryParams.value.studentNo) {
      list = list.filter(item => 
        item.studentNo && item.studentNo.includes(queryParams.value.studentNo)
      )
    }
    if (queryParams.value.studentName) {
      list = list.filter(item => 
        item.studentName && item.studentName.includes(queryParams.value.studentName)
      )
    }
    if (queryParams.value.courseName) {
      list = list.filter(item => 
        item.courseName && item.courseName.includes(queryParams.value.courseName)
      )
    }
    enrollmentList.value = list
    total.value = response.total || list.length
    loading.value = false
  }).catch((error) => {
    loading.value = false
    const errorMsg = error?.response?.data?.msg || error?.message || "获取学生列表失败，请稍后重试"
    proxy.$modal.msgError(errorMsg)
  })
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

getList()
</script>

