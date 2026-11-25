<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="试卷名称" prop="paperName">
        <el-input
          v-model="queryParams.paperName"
          placeholder="请输入试卷名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="岗位" prop="position">
        <el-select v-model="queryParams.position" placeholder="岗位" clearable>
          <el-option label="物流" value="物流" />
          <el-option label="专卖" value="专卖" />
          <el-option label="营销" value="营销" />
        </el-select>
      </el-form-item>
      <el-form-item label="等级" prop="level">
        <el-select v-model="queryParams.level" placeholder="等级" clearable>
          <el-option label="初级" value="初级" />
          <el-option label="中级" value="中级" />
          <el-option label="高级" value="高级" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <div v-loading="loading">
      <el-empty v-if="!loading && paperList.length === 0" description="暂无可参加的考试"></el-empty>
      <el-row :gutter="20" v-else>
        <el-col :span="8" v-for="paper in paperList" :key="paper.paperId" style="margin-bottom: 20px;">
          <el-card class="paper-card" shadow="hover">
            <div slot="header" class="paper-header">
              <h3>{{ paper.paperName }}</h3>
              <el-tag v-if="paper.accessType === '2'" type="warning">需要密码</el-tag>
            </div>
            <div class="paper-info">
              <div class="info-item">
                <span class="label">岗位：</span>
                <span>{{ paper.position || '未设置' }}</span>
              </div>
              <div class="info-item">
                <span class="label">等级：</span>
                <span>{{ paper.level || '未设置' }}</span>
              </div>
              <div class="info-item">
                <span class="label">总分：</span>
                <span>{{ paper.totalScore }}分</span>
              </div>
              <div class="info-item">
                <span class="label">时长：</span>
                <span>{{ paper.duration }}分钟</span>
              </div>
              <div class="info-item">
                <span class="label">题目数：</span>
                <span>{{ paper.questionCount || 0 }}题</span>
              </div>
              <div class="info-item" v-if="paper.startTime">
                <span class="label">开始时间：</span>
                <span>{{ parseTime(paper.startTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </div>
              <div class="info-item" v-if="paper.endTime">
                <span class="label">结束时间：</span>
                <span>{{ parseTime(paper.endTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </div>
            </div>
            <div class="paper-actions">
              <el-tooltip 
                v-if="!isExamStarted(paper)" 
                content="考试尚未开始，请等待开始时间" 
                placement="top">
                <span>
                  <el-button 
                    type="primary" 
                    :disabled="!isExamStarted(paper)" 
                    @click="handleStart(paper)">
                    开始考试
                  </el-button>
                </span>
              </el-tooltip>
              <el-button 
                v-else
                type="primary" 
                @click="handleStart(paper)">
                开始考试
              </el-button>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 密码输入对话框 -->
    <el-dialog title="请输入考试密码" :visible.sync="passwordDialogVisible" width="400px">
      <el-input
        v-model="password"
        type="password"
        placeholder="请输入密码"
        @keyup.enter.native="handlePasswordConfirm"
      />
      <div slot="footer" class="dialog-footer">
        <el-button @click="passwordDialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="handlePasswordConfirm">确 定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getAvailableExams, checkExamRecord } from "@/api/exam/online"

export default {
  name: "AvailableExam",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 试卷列表
      paperList: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 12,
        paperName: null,
        position: null,
        level: null
      },
      // 密码对话框
      passwordDialogVisible: false,
      password: '',
      currentPaper: null
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询可参加考试列表 */
    getList() {
      this.loading = true;
      getAvailableExams(this.queryParams).then(response => {
        console.log('可参加考试列表响应:', response);
        // 处理响应数据
        if (response && response.rows) {
          this.paperList = response.rows;
          this.total = response.total || 0;
        } else if (Array.isArray(response)) {
          // 如果直接返回数组
          this.paperList = response;
          this.total = response.length;
        } else if (response && response.data) {
          // 如果数据在data字段中
          this.paperList = Array.isArray(response.data) ? response.data : [];
          this.total = this.paperList.length;
        } else {
          this.paperList = [];
          this.total = 0;
        }
        console.log('处理后的数据:', this.paperList, '总数:', this.total);
        this.loading = false;
      }).catch(error => {
        console.error('获取可参加考试列表失败:', error);
        this.loading = false;
        this.paperList = [];
        this.total = 0;
        this.$modal.msgError('获取可参加考试列表失败，请稍后重试');
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    /** 开始考试 */
    async handleStart(paper) {
      // 再次检查开始时间
      if (!this.isExamStarted(paper)) {
        this.$modal.msgWarning("考试尚未开始，请等待开始时间");
        return;
      }
      
      // 检查是否已参加考试
      try {
        const checkRes = await checkExamRecord(paper.paperId);
        if (checkRes.code === 200 && checkRes.data) {
          const record = checkRes.data;
          if (record.status === '2' || record.status === '3') {
            // 已提交或已批阅
            this.$modal.msgWarning("您已经参加过该考试，不能重复参加");
            return;
          } else if (record.status === '1') {
            // 答题中，可以继续答题
            this.$modal.confirm("您有未完成的考试记录，是否继续答题？", "提示", {
              confirmButtonText: "继续答题",
              cancelButtonText: "取消",
              type: "info"
            }).then(() => {
              const targetPath = "/exam/online/" + paper.paperId;
              this.$router.push({ path: targetPath }).catch(err => {
                console.error('路由跳转失败:', err);
                this.$modal.msgError("路由跳转失败: " + err.message);
              });
            }).catch(() => {});
            return;
          }
        }
      } catch (error) {
        console.error('检查考试记录失败:', error);
        // 检查失败不影响继续，让后端再次验证
      }
      
      console.log('开始考试，paper:', paper)
      if (paper.accessType === '2') {
        // 需要密码
        this.currentPaper = paper;
        this.password = '';
        this.passwordDialogVisible = true;
      } else {
        // 直接开始
        const targetPath = "/exam/online/" + paper.paperId
        console.log('跳转到路径:', targetPath)
        this.$router.push({ path: targetPath }).catch(err => {
          console.error('路由跳转失败:', err)
          this.$modal.msgError("路由跳转失败: " + err.message)
        })
      }
    },
    /** 确认密码 */
    async handlePasswordConfirm() {
      if (!this.password) {
        this.$modal.msgWarning("请输入密码");
        return;
      }
      if (this.password === this.currentPaper.accessPassword) {
        // 检查是否已参加考试
        try {
          const checkRes = await checkExamRecord(this.currentPaper.paperId);
          if (checkRes.code === 200 && checkRes.data) {
            const record = checkRes.data;
            if (record.status === '2' || record.status === '3') {
              // 已提交或已批阅
              this.passwordDialogVisible = false;
              this.$modal.msgWarning("您已经参加过该考试，不能重复参加");
              return;
            } else if (record.status === '1') {
              // 答题中，可以继续答题
              this.passwordDialogVisible = false;
              this.$modal.confirm("您有未完成的考试记录，是否继续答题？", "提示", {
                confirmButtonText: "继续答题",
                cancelButtonText: "取消",
                type: "info"
              }).then(() => {
                const targetPath = "/exam/online/" + this.currentPaper.paperId;
                this.$router.push({ path: targetPath }).catch(err => {
                  console.error('路由跳转失败:', err);
                  this.$modal.msgError("路由跳转失败: " + err.message);
                });
              }).catch(() => {});
              return;
            }
          }
        } catch (error) {
          console.error('检查考试记录失败:', error);
          // 检查失败不影响继续，让后端再次验证
        }
        
        this.passwordDialogVisible = false;
        const targetPath = "/exam/online/" + this.currentPaper.paperId
        console.log('跳转到路径:', targetPath)
        this.$router.push({ path: targetPath }).catch(err => {
          console.error('路由跳转失败:', err)
          this.$modal.msgError("路由跳转失败: " + err.message)
        })
      } else {
        this.$modal.msgError("密码错误");
      }
    },
    /** 判断考试是否已到开始时间 */
    isExamStarted(paper) {
      if (!paper.startTime) {
        // 如果没有设置开始时间，默认允许开始
        return true;
      }
      const now = new Date();
      const startTime = new Date(paper.startTime);
      return now >= startTime;
    }
  }
};
</script>

<style lang="scss" scoped>
.paper-card {
  height: 100%;
  
  .paper-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    
    h3 {
      margin: 0;
      color: #303133;
    }
  }
  
  .paper-info {
    margin: 20px 0;
    
    .info-item {
      margin-bottom: 10px;
      color: #606266;
      
      .label {
        font-weight: 600;
        color: #303133;
      }
    }
  }
  
  .paper-actions {
    text-align: center;
    margin-top: 20px;
    
    .el-button:disabled {
      opacity: 0.6;
      cursor: not-allowed;
    }
  }
}
</style>


