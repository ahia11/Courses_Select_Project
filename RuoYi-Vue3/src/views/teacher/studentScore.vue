<template>
  <div class="app-container">
    <!-- 课程选择 -->
    <el-card class="box-card" style="margin-bottom: 20px;">
      <template #header>
        <div class="card-header">
          <span>选择课程</span>
        </div>
      </template>
      <el-form :model="courseForm" :inline="true">
        <el-form-item label="课程">
          <el-select
            v-model="selectedCourseId"
            placeholder="请选择课程"
            style="width: 300px"
            @change="handleCourseChange"
          >
            <el-option
              v-for="course in courseList"
              :key="course.courseId"
              :label="`${course.courseName} (${course.classNo || '默认班级'})`"
              :value="course.courseId"
            />
          </el-select>
        </el-form-item>
        <el-form-item v-if="selectedCourseId">
          <el-button type="primary" @click="showWeightDialog = true">设置成绩比例</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 成绩录入表格 -->
    <el-card v-if="selectedCourseId" class="box-card">
      <template #header>
        <div class="card-header">
          <span>学生成绩录入</span>
          <div>
            <el-button type="primary" @click="handleBatchSave" :loading="saving">批量保存</el-button>
            <el-button type="success" @click="handleCalculateAll">重新计算总成绩</el-button>
          </div>
        </div>
      </template>

      <el-table
        v-loading="loading"
        :data="scoreList"
        border
        style="width: 100%"
      >
        <el-table-column label="序号" type="index" width="60" align="center" />
        <el-table-column label="学号" align="center" prop="studentNo" width="120" />
        <el-table-column label="姓名" align="center" prop="studentName" width="120" />
        <el-table-column label="平时分" align="center" width="150">
          <template #default="scope">
            <el-input-number
              v-model="scope.row.usualScore"
              :min="0"
              :max="100"
              :precision="1"
              :step="0.5"
              size="small"
              style="width: 100%"
              @change="handleScoreChange(scope.row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="期末成绩" align="center" width="150">
          <template #default="scope">
            <el-input-number
              v-model="scope.row.finalScore"
              :min="0"
              :max="100"
              :precision="1"
              :step="0.5"
              size="small"
              style="width: 100%"
              @change="handleScoreChange(scope.row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="平时分比例" align="center" width="120">
          <template #default="scope">
            <span>{{ scope.row.usualWeight || currentUsualWeight }}%</span>
          </template>
        </el-table-column>
        <el-table-column label="期末比例" align="center" width="120">
          <template #default="scope">
            <span>{{ scope.row.finalWeight || currentFinalWeight }}%</span>
          </template>
        </el-table-column>
        <el-table-column label="总成绩" align="center" prop="totalScore" width="120">
          <template #default="scope">
            <span :style="{ color: getScoreColor(scope.row.totalScore), fontWeight: 'bold' }">
              {{ scope.row.totalScore || '-' }}
            </span>
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="150" fixed="right">
          <template #default="scope">
            <el-button
              link
              type="primary"
              size="small"
              @click="handleSaveSingle(scope.row)"
              :loading="scope.row.saving"
            >
              保存
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <pagination
        v-show="total > 0"
        :total="total"
        v-model:page="queryParams.pageNum"
        v-model:limit="queryParams.pageSize"
        @pagination="getScoreList"
      />
    </el-card>

    <!-- 成绩比例设置对话框 -->
    <el-dialog
      v-model="showWeightDialog"
      title="设置成绩比例"
      width="500px"
      @close="handleWeightDialogClose"
    >
      <el-form :model="weightForm" label-width="150px">
        <el-form-item label="平时分比例 (%)">
          <el-input-number
            v-model="weightForm.usualWeight"
            :min="0"
            :max="100"
            :precision="1"
            :step="1"
            style="width: 100%"
            @change="handleWeightChange"
          />
        </el-form-item>
        <el-form-item label="期末成绩比例 (%)">
          <el-input-number
            v-model="weightForm.finalWeight"
            :min="0"
            :max="100"
            :precision="1"
            :step="1"
            style="width: 100%"
            @change="handleWeightChange"
          />
        </el-form-item>
        <el-form-item>
          <el-alert
            :title="`总比例: ${(weightForm.usualWeight || 0) + (weightForm.finalWeight || 0)}%`"
            :type="(weightForm.usualWeight || 0) + (weightForm.finalWeight || 0) === 100 ? 'success' : 'warning'"
            :closable="false"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showWeightDialog = false">取消</el-button>
          <el-button type="primary" @click="handleSaveWeight" :disabled="(weightForm.usualWeight || 0) + (weightForm.finalWeight || 0) !== 100">
            保存比例
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="StudentScore">
import { listMyCourses } from "@/api/teacher/teacher"
import { getScoreListByCourseId, addScore, updateScore, calculateScore, batchSaveScores } from "@/api/score/score"

const { proxy } = getCurrentInstance()

const courseList = ref([])
const selectedCourseId = ref(null)
const scoreList = ref([])
const loading = ref(false)
const saving = ref(false)
const total = ref(0)
const showWeightDialog = ref(false)
const currentUsualWeight = ref(30) // 默认平时分比例
const currentFinalWeight = ref(70) // 默认期末比例

const weightForm = reactive({
  usualWeight: 30,
  finalWeight: 70
})

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10
  }
})

const { queryParams } = toRefs(data)

/** 获取课程列表 */
function getCourseList() {
  listMyCourses({ pageNum: 1, pageSize: 1000 }).then(response => {
    if (response.code === 200) {
      courseList.value = response.rows || []
    }
  }).catch(error => {
    proxy.$modal.msgError("获取课程列表失败")
  })
}

/** 课程选择变化 */
function handleCourseChange(courseId) {
  if (courseId) {
    // 获取该课程的默认比例（可以从课程信息中获取，或使用默认值）
    const course = courseList.value.find(c => c.courseId === courseId)
    if (course) {
      // 如果有课程的比例设置，使用课程的比例
      // 否则使用默认值
      currentUsualWeight.value = course.usualWeight || 30
      currentFinalWeight.value = course.finalWeight || 70
      weightForm.usualWeight = currentUsualWeight.value
      weightForm.finalWeight = currentFinalWeight.value
    }
    getScoreList()
  } else {
    scoreList.value = []
  }
}

/** 获取成绩列表 */
function getScoreList() {
  if (!selectedCourseId.value) return
  
  loading.value = true
  getScoreListByCourseId(selectedCourseId.value).then(response => {
    if (response.code === 200) {
      // 将数据转换为表格需要的格式
      scoreList.value = (response.data || []).map(item => ({
        ...item,
        saving: false,
        usualScore: item.usualScore != null ? Number(item.usualScore) : null,
        finalScore: item.finalScore != null ? Number(item.finalScore) : null,
        totalScore: item.totalScore != null ? Number(item.totalScore) : null,
        usualWeight: item.usualWeight != null ? Number(item.usualWeight) : currentUsualWeight.value,
        finalWeight: item.finalWeight != null ? Number(item.finalWeight) : currentFinalWeight.value
      }))
      total.value = scoreList.value.length
    }
    loading.value = false
  }).catch(error => {
    loading.value = false
    proxy.$modal.msgError("获取成绩列表失败")
  })
}

/** 成绩变化时重新计算 */
function handleScoreChange(row) {
  if (row.usualScore !== null && row.finalScore !== null) {
    const scoreData = {
      usualScore: row.usualScore,
      finalScore: row.finalScore,
      usualWeight: row.usualWeight || currentUsualWeight.value,
      finalWeight: row.finalWeight || currentFinalWeight.value
    }
    calculateScore(scoreData).then(response => {
      if (response.code === 200) {
        row.totalScore = response.data.totalScore
      }
    })
  }
}

/** 保存单个成绩 */
function handleSaveSingle(row) {
  if (row.usualScore === null && row.finalScore === null) {
    proxy.$modal.msgWarning("请至少录入一项成绩")
    return
  }
  
  row.saving = true
  const scoreData = {
    enrollmentId: row.enrollmentId,
    studentId: row.studentId,
    courseId: selectedCourseId.value,
    usualScore: row.usualScore,
    finalScore: row.finalScore,
    usualWeight: row.usualWeight || currentUsualWeight.value,
    finalWeight: row.finalWeight || currentFinalWeight.value
  }

  // 如果有scoreId，说明是更新；否则是新增
  if (row.scoreId) {
    scoreData.scoreId = row.scoreId
    updateScore(scoreData).then(response => {
      if (response.code === 200) {
        proxy.$modal.msgSuccess("保存成功")
        getScoreList()
      }
      row.saving = false
    }).catch(error => {
      row.saving = false
      proxy.$modal.msgError("保存失败")
    })
  } else {
    addScore(scoreData).then(response => {
      if (response.code === 200) {
        proxy.$modal.msgSuccess("保存成功")
        getScoreList()
      }
      row.saving = false
    }).catch(error => {
      row.saving = false
      proxy.$modal.msgError("保存失败")
    })
  }
}

/** 批量保存 */
function handleBatchSave() {
  if (scoreList.value.length === 0) {
    proxy.$modal.msgWarning("没有可保存的成绩")
    return
  }

  saving.value = true
  const scoreDataList = scoreList.value
    .filter(row => row.usualScore !== null || row.finalScore !== null)
    .map(row => ({
      enrollmentId: row.enrollmentId,
      studentId: row.studentId,
      courseId: selectedCourseId.value,
      usualScore: row.usualScore,
      finalScore: row.finalScore,
      usualWeight: row.usualWeight || currentUsualWeight.value,
      finalWeight: row.finalWeight || currentFinalWeight.value
      // 注意：不传scoreId，后端会根据enrollmentId判断是新增还是更新
    }))

  if (scoreDataList.length === 0) {
    proxy.$modal.msgWarning("请至少录入一条成绩")
    saving.value = false
    return
  }

  batchSaveScores(scoreDataList).then(response => {
    if (response.code === 200) {
      proxy.$modal.msgSuccess(`成功保存 ${scoreDataList.length} 条成绩`)
      getScoreList()
    }
    saving.value = false
  }).catch(error => {
    saving.value = false
    proxy.$modal.msgError("批量保存失败")
  })
}

/** 重新计算所有总成绩 */
function handleCalculateAll() {
  scoreList.value.forEach(row => {
    if (row.usualScore !== null && row.finalScore !== null) {
      handleScoreChange(row)
    }
  })
  proxy.$modal.msgSuccess("已重新计算所有总成绩")
}

/** 比例变化 */
function handleWeightChange() {
  // 实时更新当前比例
  if (weightForm.usualWeight + weightForm.finalWeight === 100) {
    currentUsualWeight.value = weightForm.usualWeight
    currentFinalWeight.value = weightForm.finalWeight
    // 更新所有行的比例
    scoreList.value.forEach(row => {
      row.usualWeight = weightForm.usualWeight
      row.finalWeight = weightForm.finalWeight
      if (row.usualScore !== null && row.finalScore !== null) {
        handleScoreChange(row)
      }
    })
  }
}

/** 保存比例 */
function handleSaveWeight() {
  if (weightForm.usualWeight + weightForm.finalWeight !== 100) {
    proxy.$modal.msgWarning("平时分比例和期末比例之和必须等于100%")
    return
  }
  currentUsualWeight.value = weightForm.usualWeight
  currentFinalWeight.value = weightForm.finalWeight
  showWeightDialog.value = false
  proxy.$modal.msgSuccess("比例设置成功")
  // 重新计算所有成绩
  handleCalculateAll()
}

/** 关闭比例对话框 */
function handleWeightDialogClose() {
  weightForm.usualWeight = currentUsualWeight.value
  weightForm.finalWeight = currentFinalWeight.value
}

/** 获取成绩颜色 */
function getScoreColor(score) {
  if (!score) return ''
  if (score >= 90) return '#67C23A'
  if (score >= 80) return '#409EFF'
  if (score >= 70) return '#E6A23C'
  if (score >= 60) return '#F56C6C'
  return '#909399'
}


getCourseList()
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>

