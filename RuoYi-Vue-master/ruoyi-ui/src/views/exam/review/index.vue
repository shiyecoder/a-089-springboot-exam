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
      <el-form-item label="考生姓名" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入考生姓名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="reviewList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="记录ID" align="center" prop="recordId" width="120" />
      <el-table-column label="试卷名称" align="center" prop="paperName" :show-overflow-tooltip="true" min-width="200" />
      <el-table-column label="考生姓名" align="center" prop="userName" width="120" />
      <el-table-column label="待批阅数量" align="center" prop="pendingCount" width="120">
        <template slot-scope="scope">
          <el-tag type="warning">{{ scope.row.pendingCount || 0 }}题</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="提交时间" align="center" prop="submitTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="150">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="primary"
            @click="handleReview(scope.row)"
          >批阅</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 批阅对话框 -->
    <el-dialog title="批阅简答题" :visible.sync="reviewOpen" width="1000px" append-to-body>
      <div v-if="currentRecord">
        <div class="review-header">
          <h3>{{ currentRecord.paperName }}</h3>
          <div class="review-info">
            <span>考生：{{ currentRecord.userName }}</span>
            <span>待批阅：{{ pendingAnswers.length }}题</span>
          </div>
        </div>

        <!-- 无待批阅题目提示 -->
        <div v-if="pendingAnswers.length === 0" class="no-pending-tip">
          <el-empty description="暂无待批阅的简答题"></el-empty>
        </div>

        <!-- 批阅表单 -->
        <el-form v-else ref="reviewForm" :model="reviewFormData" label-width="80px">
          <div v-for="(answer, index) in pendingAnswers" :key="answer.answerId" class="review-item">
            <div class="question-header">
              <span class="question-num">第 {{ index + 1 }} 题</span>
              <span class="question-score">（满分：{{ answer.question ? answer.question.score : 0 }}分）</span>
            </div>

            <div class="question-content">
              <div class="question-text" v-html="answer.question ? answer.question.questionTitle : ''"></div>
              
              <div class="user-answer-box">
                <div class="answer-label">考生答案：</div>
                <div class="answer-content">{{ answer.answerContent || '未作答' }}</div>
              </div>

              <div v-if="answer.question && answer.question.answer" class="correct-answer-box">
                <div class="answer-label">参考答案：</div>
                <div class="answer-content">{{ answer.question.answer }}</div>
              </div>

              <div class="score-input-box">
                <span class="score-label">评分：</span>
                <el-input-number
                  v-model="answer.score"
                  :min="0"
                  :max="answer.question ? answer.question.score : 100"
                  :precision="1"
                  :step="1"
                  size="medium"
                  style="width: 150px;"
                />
                <span class="score-max">/ {{ answer.question ? answer.question.score : 0 }}分</span>
                <el-button 
                  type="text" 
                  size="mini" 
                  @click="answer.score = answer.question ? answer.question.score : 0"
                  style="margin-left: 15px;"
                >满分</el-button>
                <el-button 
                  type="text" 
                  size="mini" 
                  @click="answer.score = 0"
                >零分</el-button>
              </div>

              <div class="review-comment-box">
                <span class="comment-label">评语：</span>
                <el-input
                  v-model="answer.comment"
                  type="textarea"
                  :rows="2"
                  placeholder="请输入评语（可选）"
                  style="margin-top: 10px;"
                />
              </div>
            </div>
          </div>
        </el-form>

        <div class="review-actions" v-if="pendingAnswers.length > 0">
          <el-button @click="reviewOpen = false">取消</el-button>
          <el-button type="primary" @click="handleSubmitReview">提交批阅</el-button>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listPendingReview, getAnswerList, batchReview } from "@/api/exam/review"

export default {
  name: "ExamReview",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 待批阅列表
      reviewList: [],
      // 是否显示批阅弹出层
      reviewOpen: false,
      // 当前批阅的记录
      currentRecord: null,
      // 待批阅答案列表
      pendingAnswers: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        paperName: null,
        userName: null
      },
      // 分数校验规则
      scoreRules: [
        { required: true, message: "请输入得分", trigger: "blur" }
      ],
      // 批阅表单数据
      reviewFormData: {}
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询待批阅列表 */
    getList() {
      this.loading = true;
      listPendingReview(this.queryParams).then(response => {
        this.reviewList = response.rows;
        this.total = response.total;
        this.loading = false;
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
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.recordId)
    },
    /** 批阅按钮操作 */
    handleReview(row) {
      this.currentRecord = row;
      this.loading = true;
      // 调用接口获取该记录的简答题答案
      getAnswerList(row.recordId).then(response => {
        this.pendingAnswers = (response.data || []).map(answer => ({
          ...answer,
          score: answer.score || null,
          comment: answer.reviewRemark || ''
        }));
        this.reviewOpen = true;
        this.loading = false;
      }).catch(error => {
        this.$modal.msgError("获取待批阅答案失败");
        this.loading = false;
      });
    },
    /** 提交批阅 */
    handleSubmitReview() {
      // 验证所有答案都已评分
      const unScored = this.pendingAnswers.filter(a => a.score === null || a.score === undefined)
      if (unScored.length > 0) {
        this.$modal.msgWarning("请为所有题目评分")
        return
      }

      // 构建批阅数据，后端期望的是 ExamAnswer 对象列表
      const reviewData = this.pendingAnswers.map(answer => ({
        answerId: answer.answerId,
        score: answer.score,
        reviewRemark: answer.comment || ''
      }))

      // 批量提交批阅，直接传递答案列表
      batchReview(reviewData).then(response => {
        if (response.code === 200) {
          this.$modal.msgSuccess(response.msg || "批阅成功")
          this.reviewOpen = false
          this.getList()
        } else {
          this.$modal.msgError(response.msg || "批阅失败")
        }
      }).catch(error => {
        this.$modal.msgError("批阅失败")
      })
    }
  }
};
</script>

<style lang="scss" scoped>
.review-header {
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 2px solid #f0f0f0;
  
  h3 {
    margin: 0 0 10px 0;
    color: #303133;
  }
  
  .review-info {
    display: flex;
    gap: 20px;
    color: #606266;
  }
}

.review-item {
  margin-bottom: 30px;
  padding: 20px;
  background: #f5f7fa;
  border-radius: 8px;
  
  .question-header {
    display: flex;
    align-items: center;
    gap: 15px;
    margin-bottom: 15px;
    
    .question-num {
      font-weight: 600;
      color: #303133;
    }
    
    .question-score {
      color: #909399;
    }
  }
  
  .question-content {
    .question-text {
      font-size: 16px;
      line-height: 1.8;
      color: #303133;
      margin-bottom: 20px;
    }
    
    .user-answer-box,
    .correct-answer-box {
      padding: 15px;
      margin-bottom: 15px;
      border-radius: 6px;
      background: #fff;
      
      .answer-label {
        font-weight: 600;
        margin-bottom: 10px;
        color: #303133;
      }
      
      .answer-content {
        line-height: 1.8;
        color: #606266;
        white-space: pre-wrap;
      }
    }
    
    .correct-answer-box {
      background: #f0f9ff;
    }
    
    .score-input-box {
      margin: 20px 0;
      padding: 15px;
      background: #fff;
      border-radius: 6px;
      border: 1px solid #e4e7ed;
      display: flex;
      align-items: center;
      flex-wrap: wrap;
      
      .score-label {
        font-weight: 600;
        color: #303133;
        margin-right: 15px;
        font-size: 14px;
      }
      
      .score-max {
        margin-left: 10px;
        color: #909399;
        font-size: 14px;
      }
    }
    
    .review-comment-box {
      margin-top: 15px;
      
      .comment-label {
        font-weight: 600;
        color: #303133;
        font-size: 14px;
      }
    }
  }
}

.no-pending-tip {
  padding: 40px 0;
  text-align: center;
}

.review-actions {
  text-align: center;
  margin-top: 30px;
  padding-top: 20px;
  border-top: 2px solid #f0f0f0;
}
</style>


