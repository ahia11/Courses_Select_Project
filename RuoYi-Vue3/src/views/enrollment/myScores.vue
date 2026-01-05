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
      <el-form-item label="任课教师" prop="teacherName">
        <el-input
          v-model="queryParams.teacherName"
          placeholder="请输入任课教师"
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

    <el-table v-loading="loading" :data="scoreList" border>
      <el-table-column label="序号" type="index" width="50" align="center" />
      <el-table-column label="课程名称" align="center" prop="courseName" min-width="150" />
      <el-table-column label="任课教师" align="center" prop="teacherName" width="120" />
      <el-table-column label="平时分" align="center" prop="usualScore" width="100">
        <template #default="scope">
          <span>{{ scope.row.usualScore != null ? scope.row.usualScore.toFixed(1) : '-' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="期末成绩" align="center" prop="finalScore" width="100">
        <template #default="scope">
          <span>{{ scope.row.finalScore != null ? scope.row.finalScore.toFixed(1) : '-' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="总成绩" align="center" prop="totalScore" width="100">
        <template #default="scope">
          <span :style="{ color: getScoreColor(scope.row.totalScore), fontWeight: 'bold' }">
            {{ scope.row.totalScore != null ? scope.row.totalScore.toFixed(1) : '-' }}
          </span>
        </template>
      </el-table-column>
      <el-table-column label="成绩比例" align="center" width="150">
        <template #default="scope">
          <span v-if="scope.row.usualWeight && scope.row.finalWeight">
            平时{{ scope.row.usualWeight }}% + 期末{{ scope.row.finalWeight }}%
          </span>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="录入时间" align="center" prop="recordTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.recordTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
    </el-table>

    <div v-if="!loading && scoreList.length === 0" style="text-align: center; padding: 40px; color: #909399;">
      <el-empty description="暂无成绩记录" />
    </div>

    <!-- 成绩统计卡片 -->
    <el-row :gutter="20" style="margin-top: 20px;" v-if="scoreList.length > 0">
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">已录入成绩科目数</div>
            <div class="stat-value">{{ scoreList.length }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">平均分</div>
            <div class="stat-value" :style="{ color: getScoreColor(averageScore) }">
              {{ averageScore.toFixed(1) }}
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">最高分</div>
            <div class="stat-value" style="color: #67C23A">
              {{ maxScore.toFixed(1) }}
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="stat-item">
            <div class="stat-label">最低分</div>
            <div class="stat-value" style="color: #F56C6C">
              {{ minScore.toFixed(1) }}
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="MyScores">
import { getMyScores } from "@/api/score/score";

const { proxy } = getCurrentInstance();

const scoreList = ref([]);
const loading = ref(true);
const showSearch = ref(true);

const data = reactive({
  queryParams: {
    courseName: null,
    teacherName: null
  }
});

const { queryParams } = toRefs(data);

// 计算属性：平均分
const averageScore = computed(() => {
  const scores = scoreList.value
    .filter(item => item.totalScore != null)
    .map(item => item.totalScore);
  if (scores.length === 0) return 0;
  const sum = scores.reduce((acc, val) => acc + val, 0);
  return sum / scores.length;
});

// 计算属性：最高分
const maxScore = computed(() => {
  const scores = scoreList.value
    .filter(item => item.totalScore != null)
    .map(item => item.totalScore);
  return scores.length > 0 ? Math.max(...scores) : 0;
});

// 计算属性：最低分
const minScore = computed(() => {
  const scores = scoreList.value
    .filter(item => item.totalScore != null)
    .map(item => item.totalScore);
  return scores.length > 0 ? Math.min(...scores) : 0;
});

/** 查询成绩列表 */
function getList() {
  loading.value = true;
  getMyScores().then(response => {
    if (response.code === 200) {
      let list = response.data || [];
      
      // 前端过滤
      if (queryParams.value.courseName) {
        list = list.filter(item => 
          item.courseName && item.courseName.includes(queryParams.value.courseName)
        );
      }
      if (queryParams.value.teacherName) {
        list = list.filter(item => 
          item.teacherName && item.teacherName.includes(queryParams.value.teacherName)
        );
      }
      
      scoreList.value = list;
    }
    loading.value = false;
  }).catch(() => {
    loading.value = false;
    proxy.$modal.msgError("获取成绩列表失败");
  });
}

/** 搜索按钮操作 */
function handleQuery() {
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}

/** 获取成绩颜色 */
function getScoreColor(score) {
  if (!score) return '';
  if (score >= 90) return '#67C23A'; // 绿色
  if (score >= 80) return '#409EFF'; // 蓝色
  if (score >= 70) return '#E6A23C'; // 橙色
  if (score >= 60) return '#F56C6C'; // 红色
  return '#909399'; // 灰色
}

/** 获取等级标签类型 */
function getGradeTagType(grade) {
  if (!grade) return 'info';
  if (grade === 'A' || grade === 'A+') return 'success';
  if (grade === 'B' || grade === 'B+') return 'primary';
  if (grade === 'C' || grade === 'C+') return 'warning';
  if (grade === 'D' || grade === 'D+') return 'danger';
  return 'info';
}

getList();
</script>

<style scoped>
.stat-item {
  text-align: center;
}

.stat-label {
  font-size: 14px;
  color: #909399;
  margin-bottom: 10px;
}

.stat-value {
  font-size: 32px;
  font-weight: bold;
  color: #303133;
}

:deep(.el-card__body) {
  padding: 20px;
}
</style>
