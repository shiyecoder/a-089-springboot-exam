<template>
  <div class="app-container">
    <el-row :gutter="20" class="mb20">
      <!-- 统计卡片 -->
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-item">
            <div class="stat-label">总考试数</div>
            <div class="stat-value">{{ statistics.totalExams || 0 }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-item">
            <div class="stat-label">总考生数</div>
            <div class="stat-value">{{ statistics.totalStudents || 0 }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-item">
            <div class="stat-label">平均分</div>
            <div class="stat-value">{{ statistics.avgScore || 0 }}</div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-item">
            <div class="stat-label">及格率</div>
            <div class="stat-value">{{ statistics.passRate || 0 }}%</div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20">
      <!-- 成绩分布图表 -->
      <el-col :span="12">
        <el-card>
          <div slot="header">
            <span>成绩分布</span>
          </div>
          <div ref="scoreChart" style="width: 100%; height: 300px;"></div>
        </el-card>
      </el-col>

      <!-- 题目正确率 -->
      <el-col :span="12">
        <el-card>
          <div slot="header">
            <span>题目正确率（TOP 10）</span>
          </div>
          <el-table :data="questionAccuracyList" border>
            <el-table-column label="题目ID" prop="questionId" width="100" />
            <el-table-column label="题目内容" prop="questionTitle" :show-overflow-tooltip="true" />
            <el-table-column label="正确率" prop="accuracy" width="120">
              <template slot-scope="scope">
                <el-progress :percentage="scope.row.accuracy" :color="getProgressColor(scope.row.accuracy)" />
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" style="margin-top: 20px;">
      <!-- 考试记录列表 -->
      <el-col :span="24">
        <el-card>
          <div slot="header">
            <span>考试记录</span>
            <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" style="float: right;">
              <el-form-item label="试卷名称" prop="paperName">
                <el-input
                  v-model="queryParams.paperName"
                  placeholder="请输入试卷名称"
                  clearable
                  @keyup.enter.native="handleQuery"
                />
              </el-form-item>
              <el-form-item>
                <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
                <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
              </el-form-item>
            </el-form>
          </div>
          <el-table v-loading="loading" :data="recordList" border>
            <el-table-column label="记录ID" align="center" prop="recordId" width="120" />
            <el-table-column label="试卷名称" align="center" prop="paperName" :show-overflow-tooltip="true" min-width="200" />
            <el-table-column label="考生姓名" align="center" prop="userName" width="120" />
            <el-table-column label="总分" align="center" prop="totalScore" width="80" />
            <el-table-column label="得分" align="center" prop="finalScore" width="80">
              <template slot-scope="scope">
                <span :style="{ color: scope.row.finalScore >= (scope.row.totalScore * 0.6) ? '#67C23A' : '#F56C6C' }">
                  {{ scope.row.finalScore || 0 }}
                </span>
              </template>
            </el-table-column>
            <el-table-column label="是否及格" align="center" prop="isPassed" width="100">
              <template slot-scope="scope">
                <el-tag v-if="scope.row.isPassed === '1'" type="success">及格</el-tag>
                <el-tag v-else-if="scope.row.isPassed === '0'" type="danger">不及格</el-tag>
                <span v-else>-</span>
              </template>
            </el-table-column>
            <el-table-column label="提交时间" align="center" prop="submitTime" width="180">
              <template slot-scope="scope">
                <span v-if="scope.row.submitTime">{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
                <span v-else>-</span>
              </template>
            </el-table-column>
          </el-table>
          <pagination
            v-show="total>0"
            :total="total"
            :page.sync="queryParams.pageNum"
            :limit.sync="queryParams.pageSize"
            @pagination="getRecordList"
          />
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import { getExamStatistics, getScoreDistribution, getQuestionAccuracy, getRecordList } from "@/api/exam/statistics"
import * as echarts from 'echarts'

export default {
  name: "ExamStatistics",
  data() {
    return {
      // 遮罩层
      loading: false,
      // 统计数据
      statistics: {},
      // 成绩分布数据
      scoreDistribution: [],
      // 题目正确率列表
      questionAccuracyList: [],
      // 考试记录列表
      recordList: [],
      total: 0,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        paperName: null
      },
      // 图表实例
      scoreChart: null
    };
  },
  created() {
    this.loadStatistics();
    this.loadScoreDistribution();
    this.loadQuestionAccuracy();
    this.getRecordList();
  },
  mounted() {
    this.initChart();
  },
  beforeDestroy() {
    if (this.scoreChart) {
      this.scoreChart.dispose();
    }
  },
  methods: {
    /** 加载统计数据 */
    loadStatistics() {
      getExamStatistics().then(response => {
        if (response.code === 200) {
          const data = response.data || {};
          // 映射后端返回的字段名到前端使用的字段名
          this.statistics = {
            totalExams: data.totalExams || 0,
            totalStudents: data.totalStudents || 0,
            avgScore: data.averageScore || 0,
            passRate: data.passRate || 0
          };
        }
      }).catch(() => {
        this.statistics = {
          totalExams: 0,
          totalStudents: 0,
          avgScore: 0,
          passRate: 0
        };
      });
    },
    /** 加载成绩分布 */
    loadScoreDistribution() {
      getScoreDistribution().then(response => {
        if (response.code === 200) {
          const data = response.data || {};
          // 将后端返回的分布数据转换为图表需要的格式
          this.scoreDistribution = [
            { range: '优秀(90-100)', count: data.excellent || 0 },
            { range: '良好(80-89)', count: data.good || 0 },
            { range: '中等(60-79)', count: data.medium || 0 },
            { range: '不及格(0-59)', count: data.poor || 0 }
          ];
          this.updateChart();
        }
      }).catch(() => {
        this.scoreDistribution = [];
        this.updateChart();
      });
    },
    /** 加载题目正确率 */
    loadQuestionAccuracy() {
      getQuestionAccuracy({ limit: 10 }).then(response => {
        if (response.code === 200) {
          this.questionAccuracyList = response.data || [];
        }
      }).catch(() => {
        this.questionAccuracyList = [];
      });
    },
    /** 查询考试记录列表 */
    getRecordList() {
      this.loading = true;
      getRecordList(this.queryParams).then(response => {
        this.recordList = response.rows;
        this.total = response.total;
        this.loading = false;
      }).catch(() => {
        this.loading = false;
      });
    },
    /** 初始化图表 */
    initChart() {
      this.$nextTick(() => {
        if (this.$refs.scoreChart) {
          this.scoreChart = echarts.init(this.$refs.scoreChart);
          this.updateChart();
        }
      });
    },
    /** 更新图表 */
    updateChart() {
      if (!this.scoreChart) {
        return;
      }

      const option = {
        tooltip: {
          trigger: 'axis',
          axisPointer: {
            type: 'shadow'
          }
        },
        grid: {
          left: '3%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        xAxis: {
          type: 'category',
          data: this.scoreDistribution.map(item => item.range),
          axisLabel: {
            rotate: 45
          }
        },
        yAxis: {
          type: 'value'
        },
        series: [{
          name: '人数',
          type: 'bar',
          data: this.scoreDistribution.map(item => item.count),
          itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#83bff6' },
              { offset: 0.5, color: '#188df0' },
              { offset: 1, color: '#188df0' }
            ])
          }
        }]
      };

      this.scoreChart.setOption(option);
    },
    /** 获取进度条颜色 */
    getProgressColor(percentage) {
      if (percentage >= 80) {
        return '#67C23A';
      } else if (percentage >= 60) {
        return '#E6A23C';
      } else {
        return '#F56C6C';
      }
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getRecordList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    }
  }
};
</script>

<style lang="scss" scoped>
.stat-card {
  .stat-item {
    text-align: center;
    
    .stat-label {
      font-size: 14px;
      color: #909399;
      margin-bottom: 10px;
    }
    
    .stat-value {
      font-size: 32px;
      font-weight: 600;
      color: #303133;
    }
  }
}
</style>

