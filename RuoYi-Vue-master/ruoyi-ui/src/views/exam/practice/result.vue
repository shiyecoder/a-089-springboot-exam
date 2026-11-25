<template>
  <div class="app-container practice-result">
    <el-card v-if="practiceResult" class="result-card">
      <div slot="header" class="result-header">
        <h2>练习结果</h2>
      </div>

      <!-- 成绩总览 -->
      <div class="score-overview">
        <div class="score-item">
          <div class="score-label">总题数</div>
          <div class="score-value total">{{ practiceResult.totalCount || 0 }}</div>
        </div>
        <div class="score-item">
          <div class="score-label">正确数</div>
          <div class="score-value correct">{{ practiceResult.correctCount || 0 }}</div>
        </div>
        <div class="score-item">
          <div class="score-label">错误数</div>
          <div class="score-value wrong">{{ practiceResult.wrongCount || 0 }}</div>
        </div>
        <div class="score-item">
          <div class="score-label">正确率</div>
          <div class="score-value final" :class="{ 'passed': accuracy >= 60, 'failed': accuracy < 60 }">
            {{ accuracy }}%
          </div>
        </div>
      </div>

      <!-- 题目详情 -->
      <div class="question-details">
        <h3>题目详情</h3>
        <div 
          v-for="(answer, index) in answerList" 
          :key="answer.answerId"
          class="question-item"
          :class="{ 'wrong': !answer.isCorrect, 'correct': answer.isCorrect }"
        >
          <div class="question-header">
            <span class="question-num">第 {{ index + 1 }} 题</span>
            <span class="question-type">{{ getQuestionTypeName(answer.question ? answer.question.questionType : '') }}</span>
            <el-tag 
              v-if="answer.isCorrect !== null" 
              :type="answer.isCorrect ? 'success' : 'danger'"
              size="small"
              style="margin-left: 10px;"
            >
              {{ answer.isCorrect ? '正确' : '错误' }}
            </el-tag>
          </div>

          <div class="question-content">
            <div class="question-text" v-html="answer.question ? answer.question.questionTitle : ''"></div>
            
            <!-- 题目配图 -->
            <div class="question-images" v-if="answer.question && answer.question.questionImageList && answer.question.questionImageList.length > 0">
              <el-image
                v-for="(img, idx) in answer.question.questionImageList"
                :key="idx"
                :src="img"
                :preview-src-list="answer.question.questionImageList"
                fit="contain"
                class="question-image"
              />
            </div>

            <!-- 选项（理论题） -->
            <div v-if="answer.question && ['1', '2', '3'].includes(answer.question.questionType)" class="options">
              <div 
                v-for="option in (answer.question.optionList || [])" 
                :key="option.optionId"
                class="option-item"
                :class="{ 
                  'correct-option': option.isCorrect === '1',
                  'user-answer': isUserAnswer(answer, option.optionId)
                }"
              >
                <span class="option-label">{{ option.optionLabel }}.</span>
                <span class="option-content">{{ option.optionContent }}</span>
                <el-image
                  v-if="option.optionImage"
                  :src="option.optionImage"
                  fit="contain"
                  class="option-image"
                />
                <el-tag v-if="option.isCorrect === '1'" type="success" size="mini" style="margin-left: 10px;">正确答案</el-tag>
                <el-tag v-if="isUserAnswer(answer, option.optionId) && option.isCorrect !== '1'" type="danger" size="mini" style="margin-left: 10px;">您的答案</el-tag>
              </div>
            </div>

            <!-- 简答题 -->
            <div v-if="answer.question && answer.question.questionType === '4'" class="essay-answer">
              <div class="user-answer-box">
                <div class="answer-label">您的答案：</div>
                <div class="answer-content">{{ answer.answerContent || '未作答' }}</div>
              </div>
              <div v-if="answer.question.answer" class="correct-answer-box">
                <div class="answer-label">参考答案：</div>
                <div class="answer-content">{{ answer.question.answer }}</div>
              </div>
            </div>

            <!-- 解析 -->
            <div v-if="answer.question && answer.question.analysis" class="analysis">
              <div class="analysis-label">解析：</div>
              <div class="analysis-content" v-html="answer.question.analysis"></div>
            </div>
          </div>
        </div>
      </div>

      <!-- 操作按钮 -->
      <div class="result-actions">
        <el-button @click="goBack">返回练习</el-button>
        <el-button type="primary" @click="viewWrongQuestions">查看错题</el-button>
      </div>
    </el-card>

    <el-loading v-else :active="loading" text="加载中..."></el-loading>
  </div>
</template>

<script>
import { getPracticeResult } from "@/api/exam/practice"

export default {
  name: "PracticeResult",
  data() {
    return {
      loading: false,
      practiceId: null,
      practiceResult: null,
      answerList: []
    }
  },
  computed: {
    accuracy() {
      if (!this.practiceResult || !this.practiceResult.totalCount || this.practiceResult.totalCount === 0) {
        return 0
      }
      return Math.round((this.practiceResult.correctCount / this.practiceResult.totalCount) * 100)
    }
  },
  created() {
    this.practiceId = this.$route.params.practiceId
    if (!this.practiceId) {
      this.$modal.msgError("缺少练习ID参数")
      this.$router.push({ path: "/exam/practice" })
      return
    }
    this.loadResult()
  },
  methods: {
    // 加载练习结果
    async loadResult() {
      this.loading = true
      try {
        // 从sessionStorage读取练习结果
        const savedData = sessionStorage.getItem('practiceResult_' + this.practiceId)
        if (savedData) {
          const practiceResult = JSON.parse(savedData)
          this.practiceResult = practiceResult
          this.answerList = practiceResult.answerList || []
          
          // 解析题目配图
          this.answerList.forEach(answer => {
            if (answer.question) {
              // 如果题目已经有questionImageList，直接使用
              if (!answer.question.questionImageList && answer.question.questionImages) {
                try {
                  answer.question.questionImageList = JSON.parse(answer.question.questionImages)
                } catch (e) {
                  answer.question.questionImageList = []
                }
              } else if (!answer.question.questionImageList) {
                answer.question.questionImageList = []
              }
              
              // 确保选项列表存在
              if (!answer.question.optionList) {
                answer.question.optionList = []
              }
            }
          })
        } else {
          // 如果没有保存的数据，尝试从接口获取（虽然接口可能不支持）
          try {
            const res = await getPracticeResult(this.practiceId)
            if (res.code === 200) {
              this.practiceResult = res.data
              this.answerList = res.data.answerList || []
            } else {
              this.$modal.msgError("未找到练习结果数据，请重新开始练习")
              this.$router.push({ path: "/exam/practice" })
            }
          } catch (error) {
            this.$modal.msgError("未找到练习结果数据，请重新开始练习")
            this.$router.push({ path: "/exam/practice" })
          }
        }
      } catch (error) {
        console.error("加载练习结果失败:", error)
        this.$modal.msgError("加载失败")
      } finally {
        this.loading = false
      }
    },
    
    // 获取题型名称
    getQuestionTypeName(type) {
      const typeMap = {
        '1': '单选题',
        '2': '多选题',
        '3': '判断题',
        '4': '简答题'
      }
      return typeMap[type] || '未知题型'
    },
    
    // 判断是否为用户答案
    isUserAnswer(answer, optionId) {
      if (!answer.answerContent) {
        return false
      }
      
      try {
        // 多选题：JSON数组
        if (answer.question && answer.question.questionType === '2') {
          const userAnswers = JSON.parse(answer.answerContent)
          return userAnswers.includes(optionId.toString())
        } else {
          // 单选题、判断题
          return answer.answerContent === optionId.toString()
        }
      } catch (e) {
        return answer.answerContent === optionId.toString()
      }
    },
    
    // 返回
    goBack() {
      this.$router.push({ path: "/exam/practice" })
    },
    
    // 查看错题
    viewWrongQuestions() {
      const wrongQuestions = this.answerList.filter(a => !a.isCorrect)
      if (wrongQuestions.length === 0) {
        this.$modal.msgSuccess("恭喜！您没有错题")
        return
      }
      this.$router.push({ path: "/exam/wrongQuestion" })
    }
  }
}
</script>

<style lang="scss" scoped>
.practice-result {
  padding: 20px;
}

.result-card {
  .result-header {
    h2 {
      margin: 0;
      color: #303133;
      font-size: 24px;
    }
  }
}

.score-overview {
  display: flex;
  justify-content: space-around;
  padding: 30px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 8px;
  margin-bottom: 30px;
  
  .score-item {
    text-align: center;
    color: #fff;
    
    .score-label {
      font-size: 14px;
      opacity: 0.9;
      margin-bottom: 10px;
    }
    
    .score-value {
      font-size: 32px;
      font-weight: 600;
      
      &.total {
        font-size: 36px;
      }
      
      &.correct {
        color: #67C23A;
      }
      
      &.wrong {
        color: #F56C6C;
      }
      
      &.final {
        font-size: 40px;
        
        &.passed {
          color: #67C23A;
        }
        
        &.failed {
          color: #F56C6C;
        }
      }
    }
  }
}

.question-details {
  margin-top: 30px;
  
  h3 {
    margin-bottom: 20px;
    color: #303133;
    font-size: 18px;
  }
  
  .question-item {
    padding: 25px;
    margin-bottom: 20px;
    border: 2px solid #dcdfe6;
    border-radius: 8px;
    background: #fff;
    
    &.wrong {
      border-color: #F56C6C;
      background: #fef0f0;
    }
    
    &.correct {
      border-color: #67C23A;
    }
    
    .question-header {
      display: flex;
      align-items: center;
      gap: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #f0f0f0;
      margin-bottom: 15px;
      
      .question-num {
        font-weight: 600;
        color: #303133;
      }
      
      .question-type {
        padding: 2px 10px;
        background: #409EFF;
        color: #fff;
        border-radius: 4px;
        font-size: 12px;
      }
    }
    
    .question-content {
      .question-text {
        font-size: 16px;
        line-height: 1.8;
        color: #303133;
        margin-bottom: 20px;
      }
      
      .question-images {
        margin: 20px 0;
        display: flex;
        flex-direction: column;
        gap: 15px;
        
        .question-image {
          max-width: 600px;
          max-height: 400px;
          width: auto;
          height: auto;
          margin: 0 auto;
          cursor: pointer;
          border-radius: 4px;
          box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
          transition: transform 0.3s;
          
          &:hover {
            transform: scale(1.02);
          }
        }
      }
      
      .options {
        .option-item {
          padding: 12px 15px;
          margin-bottom: 10px;
          border: 1px solid #dcdfe6;
          border-radius: 6px;
          
          &.correct-option {
            background: #f0f9ff;
            border-color: #67C23A;
          }
          
          &.user-answer {
            background: #fef0f0;
            border-color: #F56C6C;
          }
          
          .option-label {
            font-weight: 600;
            margin-right: 8px;
          }
          
          .option-image {
            max-width: 200px;
            max-height: 150px;
            width: auto;
            height: auto;
            margin-left: 10px;
            border-radius: 4px;
            cursor: pointer;
          }
        }
      }
      
      .essay-answer {
        .user-answer-box,
        .correct-answer-box {
          padding: 15px;
          margin-bottom: 15px;
          border-radius: 6px;
          background: #f5f7fa;
          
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
      }
      
      .analysis {
        margin-top: 20px;
        padding: 15px;
        background: #f5f7fa;
        border-radius: 6px;
        border-left: 4px solid #409EFF;
        
        .analysis-label {
          font-weight: 600;
          margin-bottom: 10px;
          color: #303133;
        }
        
        .analysis-content {
          line-height: 1.8;
          color: #606266;
        }
      }
    }
  }
}

.result-actions {
  text-align: center;
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid #f0f0f0;
}
</style>








