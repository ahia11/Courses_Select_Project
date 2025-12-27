<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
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
      <el-table-column label="课程名称" align="center" prop="courseName" />
      <el-table-column label="选课时间" align="center" prop="enrollTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.enrollTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="150">
        <template #default="scope">
          <el-button
            link
            type="danger"
            icon="Delete"
            @click="handleDrop(scope.row)"
          >退课</el-button>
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
import { listMyCourses, dropCourse } from "@/api/system/enrollment"

const { proxy } = getCurrentInstance()

const enrollmentList = ref([])
const loading = ref(true)
const showSearch = ref(true)
const total = ref(0)

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    courseName: null
  }
})

const { queryParams } = toRefs(data)

/** 查询我的已选课程列表 */
function getList() {
  loading.value = true
  listMyCourses(queryParams.value).then(response => {
    // 如果有课程名称筛选，前端过滤
    let list = response.rows || []
    if (queryParams.value.courseName) {
      list = list.filter(item => 
        item.courseName && item.courseName.includes(queryParams.value.courseName)
      )
    }
    enrollmentList.value = list
    total.value = list.length
    loading.value = false
  }).catch(() => {
    loading.value = false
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

getList()
</script>

