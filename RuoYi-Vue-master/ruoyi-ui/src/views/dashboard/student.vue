<template>
  <div class="app-container">
    <!-- 系统介绍 -->
    <el-card class="box-card" style="margin-bottom: 20px;">
      <div slot="header" class="card-header">
        <span style="font-size: 20px; font-weight: bold;">技能鉴定在线考试管理系统</span>
      </div>
      <div class="system-intro">
        <p style="font-size: 16px; line-height: 1.8; color: #606266;">
          欢迎使用技能鉴定在线考试管理系统！本系统为考生提供便捷的在线考试服务，支持多种题型和灵活的考试模式。
        </p>
        <el-row :gutter="20" style="margin-top: 20px;">
          <el-col :span="8">
            <div class="intro-item">
              <i class="el-icon-document" style="font-size: 32px; color: #409EFF;"></i>
              <h3>在线考试</h3>
              <p>支持理论题（单选、多选、判断）和技能题（简答题），自动判分与人工批阅相结合</p>
            </div>
          </el-col>
          <el-col :span="8">
            <div class="intro-item">
              <i class="el-icon-collection" style="font-size: 32px; color: #67C23A;"></i>
              <h3>题库练习</h3>
              <p>提供顺序练习、随机练习、章节练习等多种练习模式，帮助您巩固知识</p>
            </div>
          </el-col>
          <el-col :span="8">
            <div class="intro-item">
              <i class="el-icon-trophy" style="font-size: 32px; color: #E6A23C;"></i>
              <h3>错题集</h3>
              <p>自动收集错题，方便您反复练习，提高学习效率</p>
            </div>
          </el-col>
        </el-row>
      </div>
    </el-card>

    <!-- 个人统计信息 -->
    <el-card class="box-card">
      <div slot="header" class="card-header">
        <span style="font-size: 18px; font-weight: bold;">我的考试统计</span>
      </div>
      <div v-loading="loading">
        <el-row :gutter="20">
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #409EFF;">
                <i class="el-icon-document"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.totalExams || 0 }}</div>
                <div class="stat-label">总参加考试</div>
              </div>
            </div>
          </el-col>
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #67C23A;">
                <i class="el-icon-check"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.submittedExams || 0 }}</div>
                <div class="stat-label">已提交考试</div>
              </div>
            </div>
          </el-col>
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #E6A23C;">
                <i class="el-icon-trophy"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.passedExams || 0 }}</div>
                <div class="stat-label">已通过考试</div>
              </div>
            </div>
          </el-col>
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #F56C6C;">
                <i class="el-icon-time"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.inProgressExams || 0 }}</div>
                <div class="stat-label">进行中</div>
              </div>
            </div>
          </el-col>
        </el-row>

        <el-row :gutter="20" style="margin-top: 20px;">
          <el-col :span="8">
            <div class="score-card">
              <h3>平均分</h3>
              <div class="score-value">{{ statistics.averageScore || 0 }}分</div>
            </div>
          </el-col>
          <el-col :span="8">
            <div class="score-card">
              <h3>最高分</h3>
              <div class="score-value">{{ statistics.maxScore || 0 }}分</div>
            </div>
          </el-col>
          <el-col :span="8">
            <div class="score-card">
              <h3>通过率</h3>
              <div class="score-value">{{ statistics.passRate || 0 }}%</div>
            </div>
          </el-col>
        </el-row>

        <!-- 最近考试记录 -->
        <div style="margin-top: 30px;">
          <h3 style="margin-bottom: 15px;">最近考试记录</h3>
          <el-table :data="statistics.recentExams || []" border>
            <el-table-column prop="paperName" label="考试名称" min-width="200"></el-table-column>
            <el-table-column prop="finalScore" label="得分" width="100">
              <template slot-scope="scope">
                <span v-if="scope.row.finalScore">{{ scope.row.finalScore }}分</span>
                <span v-else style="color: #909399;">未评分</span>
              </template>
            </el-table-column>
            <el-table-column prop="status" label="状态" width="100">
              <template slot-scope="scope">
                <el-tag v-if="scope.row.status === '1'" type="warning">答题中</el-tag>
                <el-tag v-else-if="scope.row.status === '2'" type="info">已提交</el-tag>
                <el-tag v-else-if="scope.row.status === '3'" type="success">已批阅</el-tag>
              </template>
            </el-table-column>
            <el-table-column prop="isPassed" label="是否通过" width="100">
              <template slot-scope="scope">
                <el-tag v-if="scope.row.isPassed === '1'" type="success">通过</el-tag>
                <el-tag v-else-if="scope.row.isPassed === '0'" type="danger">未通过</el-tag>
                <span v-else style="color: #909399;">-</span>
              </template>
            </el-table-column>
            <el-table-column prop="submitTime" label="提交时间" width="180">
              <template slot-scope="scope">
                <span v-if="scope.row.submitTime">{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{i}') }}</span>
                <span v-else style="color: #909399;">-</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="120">
              <template slot-scope="scope">
                <el-button v-if="scope.row.status === '3'" type="text" size="small" @click="viewResult(scope.row.recordId)">查看详情</el-button>
                <el-button v-else-if="scope.row.status === '1'" type="text" size="small" @click="continueExam(scope.row)">继续考试</el-button>
              </template>
            </el-table-column>
          </el-table>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script>
import { getStudentStatistics } from "@/api/exam/statistics"

export default {
  name: "StudentDashboard",
  data() {
    return {
      loading: true,
      statistics: {}
    }
  },
  created() {
    this.loadStatistics()
  },
  methods: {
    loadStatistics() {
      this.loading = true
      getStudentStatistics().then(response => {
        this.statistics = response.data || {}
        this.loading = false
      }).catch(() => {
        this.loading = false
      })
    },
    viewResult(recordId) {
      this.$router.push({ path: "/exam/result/" + recordId })
    },
    continueExam(record) {
      // 根据paperId跳转
      if (record.paperId) {
        this.$router.push({ path: "/exam/online/" + record.paperId })
      } else {
        this.$modal.msgError("无法获取考试信息")
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.system-intro {
  .intro-item {
    text-align: center;
    padding: 20px;
    
    h3 {
      margin: 15px 0 10px;
      color: #303133;
    }
    
    p {
      color: #606266;
      line-height: 1.6;
      font-size: 14px;
    }
  }
}

.stat-card {
  display: flex;
  align-items: center;
  padding: 20px;
  background: #fff;
  border-radius: 4px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  
  .stat-icon {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
    font-size: 28px;
    margin-right: 15px;
  }
  
  .stat-content {
    flex: 1;
    
    .stat-value {
      font-size: 28px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 5px;
    }
    
    .stat-label {
      font-size: 14px;
      color: #909399;
    }
  }
}

.score-card {
  text-align: center;
  padding: 30px;
  background: #fff;
  border-radius: 4px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  
  h3 {
    margin: 0 0 15px;
    color: #606266;
    font-size: 16px;
  }
  
  .score-value {
    font-size: 36px;
    font-weight: bold;
    color: #409EFF;
  }
}
</style>

