<template>
  <div class="app-container">
    <!-- 学分统计卡片 -->
    <el-card class="credit-card" shadow="never">
      <div class="credit-info">
        <div class="credit-item">
          <span class="credit-label">已选学分：</span>
          <span class="credit-value">{{ totalCredits }}</span>
          <span class="credit-unit">分</span>
        </div>
        <div class="credit-item">
          <span class="credit-label">已选课程：</span>
          <span class="credit-value">{{ selectedCourses.length }}</span>
          <span class="credit-unit">门</span>
        </div>
      </div>
    </el-card>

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
              <div v-if="scope.row.monday" class="course-cell" :style="{ backgroundColor: scope.row.monday.color + '20', borderColor: scope.row.monday.color }">
                <div class="course-name">{{ scope.row.monday.courseName }}</div>
                <div class="course-teacher">{{ scope.row.monday.teacherName }}</div>
                <div class="course-time">{{ scope.row.monday.weekRange }}</div>
                <div v-if="scope.row.monday.isConflict" class="conflict-indicator">⚠️</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="tuesday" label="星期二" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.tuesday" class="course-cell" :style="{ backgroundColor: scope.row.tuesday.color + '20', borderColor: scope.row.tuesday.color }">
                <div class="course-name">{{ scope.row.tuesday.courseName }}</div>
                <div class="course-teacher">{{ scope.row.tuesday.teacherName }}</div>
                <div class="course-time">{{ scope.row.tuesday.weekRange }}</div>
                <div v-if="scope.row.tuesday.isConflict" class="conflict-indicator">⚠️</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="wednesday" label="星期三" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.wednesday" class="course-cell" :style="{ backgroundColor: scope.row.wednesday.color + '20', borderColor: scope.row.wednesday.color }">
                <div class="course-name">{{ scope.row.wednesday.courseName }}</div>
                <div class="course-teacher">{{ scope.row.wednesday.teacherName }}</div>
                <div class="course-time">{{ scope.row.wednesday.weekRange }}</div>
                <div v-if="scope.row.wednesday.isConflict" class="conflict-indicator">⚠️</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="thursday" label="星期四" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.thursday" class="course-cell" :style="{ backgroundColor: scope.row.thursday.color + '20', borderColor: scope.row.thursday.color }">
                <div class="course-name">{{ scope.row.thursday.courseName }}</div>
                <div class="course-teacher">{{ scope.row.thursday.teacherName }}</div>
                <div class="course-time">{{ scope.row.thursday.weekRange }}</div>
                <div v-if="scope.row.thursday.isConflict" class="conflict-indicator">⚠️</div>
              </div>
            </template>
          </el-table-column>
          <el-table-column prop="friday" label="星期五" align="center" min-width="140">
            <template #default="scope">
              <div v-if="scope.row.friday" class="course-cell" :style="{ backgroundColor: scope.row.friday.color + '20', borderColor: scope.row.friday.color }">
                <div class="course-name">{{ scope.row.friday.courseName }}</div>
                <div class="course-teacher">{{ scope.row.friday.teacherName }}</div>
                <div class="course-time">{{ scope.row.friday.weekRange }}</div>
                <div v-if="scope.row.friday.isConflict" class="conflict-indicator">⚠️</div>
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
import { getMySchedule, listMyCourses } from "@/api/system/enrollment"

const { proxy } = getCurrentInstance()

const loading = ref(true)
const scheduleData = ref([])
const scheduleTable = ref([])
const selectedCourses = ref([]) // 已选课程列表
const totalCredits = ref(0) // 总学分
const courseColorMap = ref(new Map()) // 课程颜色映射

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

// 课程颜色数组（预定义的颜色，确保视觉效果良好）
const courseColors = [
  '#409EFF', // 蓝色
  '#67C23A', // 绿色
  '#E6A23C', // 黄色
  '#F56C6C', // 红色
  '#909399', // 灰色
  '#F39C12', // 橙色
  '#9B59B6', // 紫色
  '#1ABC9C', // 青色
  '#E74C3C', // 深红
  '#34495E', // 深蓝
  '#16A085', // 深青
  '#27AE60', // 深绿
  '#2980B9', // 深蓝
  '#8E44AD', // 深紫
  '#D35400', // 深橙
  '#C0392B', // 砖红
  '#7F8C8D'  // 深灰
]

/** 查询课表和已选课程 */
function getSchedule() {
  loading.value = true

  // 并行获取课表和已选课程数据
  Promise.all([
    getMySchedule(),
    listMyCourses({ pageNum: 1, pageSize: 1000 }) // 获取所有已选课程
  ]).then(([scheduleResponse, coursesResponse]) => {
    try {
      // 处理课表数据
      let scheduleDataArray = []
      if (scheduleResponse && scheduleResponse.code === 200) {
        scheduleDataArray = scheduleResponse.data || []
      } else if (Array.isArray(scheduleResponse)) {
        scheduleDataArray = scheduleResponse
      } else if (scheduleResponse && scheduleResponse.data && Array.isArray(scheduleResponse.data)) {
        scheduleDataArray = scheduleResponse.data
      }

      scheduleData.value = scheduleDataArray
      buildScheduleTable()

      // 处理已选课程数据
      let coursesData = []
      if (coursesResponse && coursesResponse.code === 200) {
        coursesData = coursesResponse.rows || []
      } else if (Array.isArray(coursesResponse)) {
        coursesData = coursesResponse
      } else if (coursesResponse && coursesResponse.rows && Array.isArray(coursesResponse.rows)) {
        coursesData = coursesResponse.rows
      }

      selectedCourses.value = coursesData
      calculateTotalCredits()

    } catch (error) {
      console.error("处理数据失败:", error)
      scheduleData.value = []
      selectedCourses.value = []
      buildScheduleTable()
      calculateTotalCredits()
    } finally {
      loading.value = false
    }
  }).catch((error) => {
    loading.value = false
    console.error("获取数据失败:", error)
    scheduleData.value = []
    selectedCourses.value = []
    courseColorMap.value.clear() // 清理颜色映射
    buildScheduleTable()
    calculateTotalCredits()
    if (proxy && proxy.$modal) {
      const errorMsg = error?.response?.data?.msg || error?.message || "获取数据失败，请稍后重试"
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
      const courseColor = getCourseColor(item.courseName)

      // 如果该时间段已有课程，合并显示（处理同一时间段多门课的情况）
      if (row[dayKey]) {
        // 如果是同一门课程，使用原有颜色；如果是不同课程，显示为混合状态
        const existingColor = row[dayKey].color
        const newColor = existingColor === courseColor ? courseColor : '#FFA500' // 橙色表示冲突

        row[dayKey] = {
          courseName: row[dayKey].courseName + ' / ' + item.courseName,
          teacherName: row[dayKey].teacherName + ' / ' + (item.teacherName || ''),
          weekRange: row[dayKey].weekRange + ' / ' + (item.weekRange || ''),
          color: newColor,
          isConflict: existingColor !== courseColor
        }
      } else {
        row[dayKey] = {
          courseName: item.courseName || '未知课程',
          teacherName: item.teacherName || '',
          weekRange: item.weekRange || '',
          color: courseColor,
          isConflict: false
        }
      }
    }
  })
}

/** 计算总学分 */
function calculateTotalCredits() {
  let total = 0
  selectedCourses.value.forEach(course => {
    // 从课程数据中获取学分，如果没有则默认为0
    const credits = course.credits || course.courseCredits || 0
    total += credits
  })
  totalCredits.value = total
}

/** 获取课程颜色 */
function getCourseColor(courseName) {
  if (!courseName) return '#f0f0f0'

  if (!courseColorMap.value.has(courseName)) {
    // 为新课程分配颜色
    const colorIndex = courseColorMap.value.size % courseColors.length
    courseColorMap.value.set(courseName, courseColors[colorIndex])
  }

  return courseColorMap.value.get(courseName)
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

.credit-card {
  margin-bottom: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;

  .credit-info {
    display: flex;
    justify-content: space-around;
    align-items: center;
    padding: 20px 0;

    .credit-item {
      display: flex;
      align-items: baseline;
      text-align: center;

      .credit-label {
        font-size: 14px;
        margin-right: 8px;
        opacity: 0.9;
      }

      .credit-value {
        font-size: 32px;
        font-weight: bold;
        margin-right: 4px;
      }

      .credit-unit {
        font-size: 16px;
        opacity: 0.8;
      }
    }
  }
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
  border: 1px solid;
  position: relative;

  .course-name {
    font-weight: bold;
    font-size: 14px;
    margin-bottom: 4px;
    color: #222;
    word-break: break-all;
    text-align: center;
  }

  .course-teacher {
    font-size: 13px;
    color: #1890ff;
    margin-bottom: 2px;
    text-align: center;
  }

  .course-time {
    font-size: 12px;
    color: #555;
    text-align: center;
  }

  .conflict-indicator {
    position: absolute;
    top: 2px;
    right: 2px;
    font-size: 12px;
    animation: blink 1s infinite;
  }
}

@keyframes blink {
  0%, 50% { opacity: 1; }
  51%, 100% { opacity: 0.3; }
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

