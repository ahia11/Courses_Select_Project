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
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="courseList" border>
      <el-table-column label="序号" type="index" width="50" align="center" />
      <el-table-column label="课程代码" align="center" prop="courseCode" />
      <el-table-column label="课程名称" align="center" prop="courseName" min-width="150" />
      <el-table-column label="班级编号" align="center" prop="classNo" />
      <el-table-column label="课程容量" align="center" prop="capacity" />
      <el-table-column label="已选人数" align="center" prop="enrolledNum" />
      <el-table-column label="学分" align="center" prop="credits" />
      <el-table-column label="课程状态" align="center" prop="status">
        <template #default="scope">
          <dict-tag :options="biz_course_status" :value="scope.row.status"/>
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

<script setup name="MyCourses">
import { listMyCourses } from "@/api/teacher/teacher"

const { proxy } = getCurrentInstance()
const { biz_course_status } = proxy.useDict('biz_course_status')

const courseList = ref([])
const loading = ref(true)
const showSearch = ref(true)
const total = ref(0)

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    courseCode: null,
    courseName: null,
    classNo: null
  }
})

const { queryParams } = toRefs(data)

/** 查询我的课程列表 */
function getList() {
  loading.value = true
  listMyCourses(queryParams.value).then(response => {
    // 前端过滤
    let list = response.rows || []
    if (queryParams.value.courseCode) {
      list = list.filter(item => 
        item.courseCode && item.courseCode.includes(queryParams.value.courseCode)
      )
    }
    if (queryParams.value.courseName) {
      list = list.filter(item => 
        item.courseName && item.courseName.includes(queryParams.value.courseName)
      )
    }
    if (queryParams.value.classNo) {
      list = list.filter(item => 
        item.classNo && item.classNo.includes(queryParams.value.classNo)
      )
    }
    courseList.value = list
    total.value = response.total || list.length
    loading.value = false
  }).catch((error) => {
    loading.value = false
    const errorMsg = error?.response?.data?.msg || error?.message || "获取课程列表失败，请稍后重试"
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

