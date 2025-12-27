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
      <el-form-item label="教师姓名" prop="teacherName">
        <el-input
          v-model="queryParams.teacherName"
          placeholder="请输入教师姓名"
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

    <el-table v-loading="loading" :data="courseList" border>
      <el-table-column label="序号" type="index" width="50" align="center" />
      
      <el-table-column label="课程名称" align="center" prop="courseName" />
      <el-table-column label="任课教师" align="center" prop="teacherName" />
      <el-table-column label="学分" align="center" prop="credit" width="80" />
      
      <el-table-column label="选课情况 (已选/容量)" align="center" width="180">
         <template #default="scope">
            <el-progress 
              :percentage="calculatePercentage(scope.row.enrolledNum, scope.row.capacity)" 
              :format="() => scope.row.enrolledNum + ' / ' + scope.row.capacity"
              :status="scope.row.enrolledNum >= scope.row.capacity ? 'exception' : 'success'"
            ></el-progress>
         </template>
      </el-table-column>

      <el-table-column label="状态" align="center" prop="status" width="100">
        <template #default="scope">
           <el-tag v-if="scope.row.status == '0'" type="success">可选</el-tag>
           <el-tag v-else-if="scope.row.status == '1'" type="danger">已满</el-tag>
           <el-tag v-else type="info">未开启</el-tag>
        </template>
      </el-table-column>

      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button
            v-if="scope.row.status == '0'"
            size="mini"
            type="primary" 
            icon="el-icon-plus"
            :disabled="scope.row.enrolledNum >= scope.row.capacity"
            @click="handleSelect(scope.row)"
          >
            {{ scope.row.enrolledNum >= scope.row.capacity ? '已满' : '选课' }}
          </el-button>
          <span v-else style="color: #999; font-size: 12px;">不可选</span>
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

<script setup name="Market">
import { listCourseMarket } from "@/api/course/course";
import { selectCourse } from "@/api/system/enrollment";

const { proxy } = getCurrentInstance();

const courseList = ref([]);
const loading = ref(true);
const showSearch = ref(true);
const total = ref(0);

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    courseName: null,
    teacherName: null,
    status: '0' // 默认只查可选状态的课程
  }
});

const { queryParams } = toRefs(data);

/** 查询课程列表 */
function getList() {
  loading.value = true;
  listCourseMarket(queryParams.value).then(response => {
    courseList.value = response.rows || [];
    total.value = response.total || 0;
    loading.value = false;
  }).catch(err => {
    console.error("加载失败", err);
    proxy.$modal.msgError("加载课程列表失败，请稍后重试");
    courseList.value = [];
    total.value = 0;
    loading.value = false;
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
    getList(); // 刷新列表，更新剩余名额
  }).catch((error) => {
    // 显示错误信息
    const errorMsg = error?.response?.data?.msg || error?.message || "选课失败，请稍后重试";
    proxy.$modal.msgError(errorMsg);
  });
}

getList();
</script>