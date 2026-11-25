<template>
  <div class="app-container">
    <el-card class="box-card">
      <div slot="header" class="card-header">
        <span style="font-size: 20px; font-weight: bold;">考生统计看板</span>
      </div>
      
      <!-- 筛选条件 -->
      <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" style="margin-bottom: 20px;">
        <el-form-item label="考生">
          <el-input
            v-model="queryParams.userName"
            placeholder="请输入考生用户名或姓名"
            clearable
            style="width: 200px;"
            @keyup.enter.native="handleQuery"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <div v-loading="loading">
        <!-- 总体统计 -->
        <el-row :gutter="20" style="margin-bottom: 20px;">
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #409EFF;">
                <i class="el-icon-user"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.totalStudents || 0 }}</div>
                <div class="stat-label">总考生数</div>
              </div>
            </div>
          </el-col>
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #67C23A;">
                <i class="el-icon-document"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.totalExams || 0 }}</div>
                <div class="stat-label">总考试次数</div>
              </div>
            </div>
          </el-col>
          <el-col :span="6">
            <div class="stat-card">
              <div class="stat-icon" style="background: #E6A23C;">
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
              <div class="stat-icon" style="background: #F56C6C;">
                <i class="el-icon-star-on"></i>
              </div>
              <div class="stat-content">
                <div class="stat-value">{{ statistics.averageScore || 0 }}分</div>
                <div class="stat-label">平均分</div>
              </div>
            </div>
          </el-col>
        </el-row>

        <el-row :gutter="20" style="margin-bottom: 20px;">
          <el-col :span="12">
            <div class="score-card">
              <h3>整体通过率</h3>
              <div class="score-value">{{ statistics.passRate || 0 }}%</div>
            </div>
          </el-col>
        </el-row>

        <!-- 考生详细统计表格 -->
        <div>
          <h3 style="margin-bottom: 15px;">考生详细统计</h3>
          <el-table :data="statistics.studentStats || []" border v-loading="loading">
            <el-table-column prop="userName" label="用户名" width="120"></el-table-column>
            <el-table-column prop="nickName" label="姓名" width="120"></el-table-column>
            <el-table-column prop="examCount" label="参加考试次数" width="120" align="center"></el-table-column>
            <el-table-column prop="submittedCount" label="已提交次数" width="120" align="center"></el-table-column>
            <el-table-column prop="averageScore" label="平均分" width="100" align="center">
              <template slot-scope="scope">
                <span>{{ scope.row.averageScore || 0 }}分</span>
              </template>
            </el-table-column>
            <el-table-column prop="maxScore" label="最高分" width="100" align="center">
              <template slot-scope="scope">
                <span>{{ scope.row.maxScore || 0 }}分</span>
              </template>
            </el-table-column>
            <el-table-column prop="passedCount" label="通过次数" width="100" align="center"></el-table-column>
            <el-table-column label="通过率" width="100" align="center">
              <template slot-scope="scope">
                <span v-if="scope.row.submittedCount > 0">
                  {{ ((scope.row.passedCount / scope.row.submittedCount) * 100).toFixed(2) }}%
                </span>
                <span v-else>0%</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="120" fixed="right">
              <template slot-scope="scope">
                <el-button type="text" size="small" @click="viewStudentRecords(scope.row.userId)">查看记录</el-button>
              </template>
            </el-table-column>
          </el-table>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script>
import { getAllStudentsStatistics } from "@/api/exam/statistics"
import { listUser } from "@/api/system/user"

export default {
  name: "AdminDashboard",
  data() {
    return {
      loading: true,
      statistics: {},
      queryParams: {
        userName: null,
        userId: null
      },
      userList: []
    }
  },
  created() {
    this.loadStatistics()
    this.loadUserList()
  },
  methods: {
    loadStatistics() {
      this.loading = true
      getAllStudentsStatistics(this.queryParams.userId).then(response => {
        this.statistics = response.data || {}
        // 如果输入了用户名但没找到userId，在前端进行筛选
        if (this.queryParams.userName && !this.queryParams.userId) {
          this.filterByUserName()
        }
        this.loading = false
      }).catch(() => {
        this.loading = false
      })
    },
    loadUserList() {
      listUser({ pageNum: 1, pageSize: 1000 }).then(response => {
        this.userList = response.rows || []
      })
    },
    filterByUserName() {
      if (!this.queryParams.userName || !this.statistics.studentStats) {
        return
      }
      const keyword = this.queryParams.userName.toLowerCase()
      const originalStats = this.statistics.studentStats
      const filtered = originalStats.filter(student => {
        return (student.userName && student.userName.toLowerCase().includes(keyword)) ||
               (student.nickName && student.nickName.toLowerCase().includes(keyword))
      })
      this.statistics.studentStats = filtered
    },
    handleQuery() {
      if (this.queryParams.userName) {
        // 先查找用户ID
        const user = this.userList.find(u => 
          u.userName.toLowerCase().includes(this.queryParams.userName.toLowerCase()) ||
          u.nickName.toLowerCase().includes(this.queryParams.userName.toLowerCase())
        )
        this.queryParams.userId = user ? user.userId : null
      } else {
        this.queryParams.userId = null
      }
      this.loadStatistics()
    },
    resetQuery() {
      this.resetForm("queryForm")
      this.queryParams.userId = null
      this.handleQuery()
    },
    viewStudentRecords(userId) {
      this.$router.push({ 
        path: "/exam/record", 
        query: { userId: userId }
      })
    }
  }
}
</script>

<style lang="scss" scoped>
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

