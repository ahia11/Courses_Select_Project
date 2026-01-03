<template>
  <div class="app-container">
    <el-card class="box-card">
      <template #header>
        <div class="card-header">
          <span>我的课表</span>
          <el-button type="primary" icon="Refresh" @click="getSchedule">刷新</el-button>
        </div>
      </template>
      
      <div v-loading="loading" class="schedule-container">
        <el-table 
          :data="scheduleTable" 
          border 
          style="width: 100%"
          :show-header="true"
          :cell-style="getCellStyle"
        >
          <el-table-column prop="section" label="节次" width="100" align="center" fixed="left">
            <template #default="scope">
              <div class="section-cell">{{ scope.row.section }}</div>
            </template>
          </el-table-column>
          <el-table-column prop="monday" label="星期一" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.monday" class="course-cell">
                <div class="course-name">{{ scope.row.monday.courseName }}</div>
                <div class="course-class">{{ scope.row.monday.classNo || '' }}</div>
                <div class="course-time">{{ scope.row.monday.weekRange }}</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="tuesday" label="星期二" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.tuesday" class="course-cell">
                <div class="course-name">{{ scope.row.tuesday.courseName }}</div>
                <div class="course-class">{{ scope.row.tuesday.classNo || '' }}</div>
                <div class="course-time">{{ scope.row.tuesday.weekRange }}</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="wednesday" label="星期三" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.wednesday" class="course-cell">
                <div class="course-name">{{ scope.row.wednesday.courseName }}</div>
                <div class="course-class">{{ scope.row.wednesday.classNo || '' }}</div>
                <div class="course-time">{{ scope.row.wednesday.weekRange }}</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="thursday" label="星期四" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.thursday" class="course-cell">
                <div class="course-name">{{ scope.row.thursday.courseName }}</div>
                <div class="course-class">{{ scope.row.thursday.classNo || '' }}</div>
                <div class="course-time">{{ scope.row.thursday.weekRange }}</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="friday" label="星期五" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.friday" class="course-cell">
                <div class="course-name">{{ scope.row.friday.courseName }}</div>
                <div class="course-class">{{ scope.row.friday.classNo || '' }}</div>
                <div class="course-time">{{ scope.row.friday.weekRange }}</div>
              </div>
            </template>
          </el-table-column>
        </el-table>
        
        <div v-if="!loading && scheduleTable.length === 0" class="empty-tip">
          <el-empty description="暂无课程安排" />
        </div>
      </div>
    </el-card>
  </div>
</template>

<script setup name="MySchedule">
import { getMySchedule } from "@/api/teacher/teacher"

const { proxy } = getCurrentInstance()

const loading = ref(true)
const scheduleData = ref([])
const scheduleTable = ref([])

// 定义节次列表（根据实际情况调整）
const sections = [
  '1-2节',
  '3-4节',
  '5-6节',
  '7-8节',
  '9-10节',
  '11-12节'
]

// 星期映射
const dayMap = {
  '星期一': 'monday',
  '星期二': 'tuesday',
  '星期三': 'wednesday',
  '星期四': 'thursday',
  '星期五': 'friday',
  '星期六': 'saturday',
  '星期日': 'sunday'
}

/** 查询课表 */
function getSchedule() {
  loading.value = true
  getMySchedule().then(response => {
    try {
      // 处理响应数据，兼容不同的响应格式
      let data = []
      if (response && response.code === 200) {
        data = response.data || []
      } else if (Array.isArray(response)) {
        data = response
      } else if (response && response.data && Array.isArray(response.data)) {
        data = response.data
      }
      
      scheduleData.value = data
      buildScheduleTable()
    } catch (error) {
      console.error("处理课表数据失败:", error)
      scheduleData.value = []
      buildScheduleTable()
    } finally {
      loading.value = false
    }
  }).catch((error) => {
    loading.value = false
    console.error("获取课表失败:", error)
    scheduleData.value = []
    buildScheduleTable()
    if (proxy && proxy.$modal) {
      const errorMsg = error?.response?.data?.msg || error?.message || "获取课表失败，请稍后重试"
      proxy.$modal.msgError(errorMsg)
    }
  })
}

/** 构建课表表格数据 */
function buildScheduleTable() {
  // 初始化表格数据
  scheduleTable.value = sections.map(section => ({
    section: section,
    monday: null,
    tuesday: null,
    wednesday: null,
    thursday: null,
    friday: null
  }))

  // 填充课程数据
  scheduleData.value.forEach(item => {
    if (!item.dayOfWeek || !item.section) return
    
    const dayKey = dayMap[item.dayOfWeek]
    if (!dayKey) return

    // 找到对应的节次行
    const row = scheduleTable.value.find(r => r.section === item.section)
    if (row && ['monday','tuesday','wednesday','thursday','friday'].includes(dayKey)) {
      // 如果该时间段已有课程，合并显示（处理同一时间段多门课的情况）
      if (row[dayKey]) {
        row[dayKey] = {
          courseName: row[dayKey].courseName + ' / ' + item.courseName,
          classNo: row[dayKey].classNo + ' / ' + (item.classNo || ''),
          weekRange: row[dayKey].weekRange + ' / ' + (item.weekRange || '')
        }
      } else {
        row[dayKey] = {
          courseName: item.courseName || '未知课程',
          classNo: item.classNo || '',
          weekRange: item.weekRange || ''
        }
      }
    }
  })
}

/** 获取单元格样式 */
function getCellStyle({ row, column, rowIndex, columnIndex }) {
  if (columnIndex === 0) {
    return { 
      backgroundColor: '#f5f7fa',
      fontWeight: 'bold',
      textAlign: 'center'
    }
  }
  return { 
    minHeight: '80px',
    padding: '8px'
  }
}

// 组件挂载时加载数据
onMounted(() => {
  getSchedule()
})
</script>

<style scoped lang="scss">
.app-container {
  padding: 20px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 18px;
  font-weight: bold;
}

.schedule-container {
  margin-top: 20px;
}

.section-cell {
  font-weight: bold;
  color: #606266;
}

.course-cell {
  background: #e6f7ff;
  padding: 8px;
  border-radius: 4px;
  min-height: 60px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  box-shadow: none;
  cursor: pointer;
  transition: all 0.3s;
  border: 1px solid #d3e6f6;

  .course-name {
    font-weight: bold;
    font-size: 14px;
    margin-bottom: 4px;
    color: #222;
    word-break: break-all;
    text-align: center;
  }

  .course-class {
    font-size: 12px;
    color: #1890ff;
    margin-bottom: 2px;
    text-align: center;
  }

  .course-time {
    font-size: 12px;
    color: #555;
    text-align: center;
  }
}

.empty-tip {
  margin-top: 40px;
  text-align: center;
}

:deep(.el-table) {
  .el-table__cell {
    padding: 0;
  }
  
  .el-table__header {
    th {
      background-color: #f5f7fa;
      font-weight: bold;
      text-align: center;
    }
  }
}
</style>

