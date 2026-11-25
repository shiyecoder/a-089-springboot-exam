<template>
  <div class="app-container online-exam">
    <!-- 考试信息栏 -->
    <div class="exam-header" v-if="examRecord">
      <div class="exam-info">
        <h2>{{ examRecord.paper ? examRecord.paper.paperName : '在线考试' }}</h2>
        <div class="exam-meta">
          <span>考试时长：{{ examRecord.paper ? examRecord.paper.duration : 0 }}分钟</span>
          <span class="timer" :class="{ 'warning': remainingTime < 300 }">
            剩余时间：{{ formatTime(remainingTime) }}
          </span>
        </div>
      </div>
      <el-button type="primary" @click="handleSubmit" :disabled="submitting">
        {{ submitting ? '提交中...' : '提交试卷' }}
      </el-button>
    </div>

    <!-- 题目列表导航 -->
    <div class="question-nav" v-if="questionList && questionList.length > 0">
      <div class="nav-title">题目导航</div>
      <div class="nav-items">
        <div
          v-for="(question, index) in questionList"
          :key="question.questionId"
          class="nav-item"
          :class="{
            'active': currentIndex === index,
            'answered': isAnswered(question.questionId),
            'current': currentIndex === index
          }"
          @click="goToQuestion(index)"
        >
          {{ index + 1 }}
        </div>
      </div>
    </div>

    <!-- 题目内容区 -->
    <div class="question-content" v-if="questionList && questionList.length > 0">
      <div class="question-card">
        <!-- 题目标题 -->
        <div class="question-title">
          <span class="question-number">第 {{ currentIndex + 1 }} 题 / 共 {{ questionList ? questionList.length : 0 }} 题</span>
          <span class="question-type">{{ getQuestionTypeName(currentQuestion.questionType) }}</span>
          <span class="question-score">（{{ currentQuestion.score }}分）</span>
        </div>

        <!-- 题目内容 -->
        <div class="question-body">
          <div class="question-text" v-html="currentQuestion.questionTitle"></div>

          <!-- 题目配图 -->
          <div class="question-images" v-if="currentQuestion.questionImageList && currentQuestion.questionImageList.length > 0">
            <el-image
              v-for="(img, idx) in currentQuestion.questionImageList"
              :key="idx"
              :src="img"
              :preview-src-list="currentQuestion.questionImageList"
              fit="contain"
              class="question-image"
            />
          </div>

          <!-- 单选题 -->
          <div v-if="currentQuestion.questionType === '1'" class="options">
            <el-radio-group v-model="answers[currentQuestion.questionId]" @change="handleAnswerChange">
              <el-radio
                v-for="option in currentQuestion.optionList"
                :key="option.optionId"
                :label="option.optionId.toString()"
                class="option-item"
              >
                <span class="option-label">{{ option.optionLabel }}.</span>
                <span class="option-content">{{ option.optionContent }}</span>
                <el-image
                  v-if="option.optionImage"
                  :src="option.optionImage"
                  fit="contain"
                  style="max-width: 200px; margin-left: 10px;"
                />
              </el-radio>
            </el-radio-group>
          </div>

          <!-- 多选题 -->
          <div v-if="currentQuestion.questionType === '2'" class="options">
            <div v-if="!currentQuestion.optionList || currentQuestion.optionList.length === 0" class="no-options">
              <el-alert type="warning" :closable="false">
                该题目暂无选项，请联系管理员
              </el-alert>
            </div>
            <el-checkbox-group v-else :value="getMultiChoiceAnswer(currentQuestion.questionId)" @input="setMultiChoiceAnswer(currentQuestion.questionId, $event)" @change="handleAnswerChange">
              <el-checkbox
                v-for="option in currentQuestion.optionList"
                :key="option.optionId"
                :label="option.optionId.toString()"
                class="option-item"
              >
                <span class="option-label">{{ option.optionLabel }}.</span>
                <span class="option-content">{{ option.optionContent }}</span>
                <el-image
                  v-if="option.optionImage"
                  :src="option.optionImage"
                  fit="contain"
                  style="max-width: 200px; margin-left: 10px;"
                />
              </el-checkbox>
            </el-checkbox-group>
          </div>

          <!-- 判断题 -->
          <div v-if="currentQuestion.questionType === '3'" class="options">
            <el-radio-group v-model="answers[currentQuestion.questionId]" @change="handleAnswerChange">
              <el-radio label="1" class="option-item">正确</el-radio>
              <el-radio label="0" class="option-item">错误</el-radio>
            </el-radio-group>
          </div>

          <!-- 简答题 -->
          <div v-if="currentQuestion.questionType === '4'" class="options">
            <el-input
              v-model="answers[currentQuestion.questionId]"
              type="textarea"
              :rows="8"
              placeholder="请输入您的答案"
              @input="handleAnswerChange"
            />
          </div>
        </div>

        <!-- 操作按钮 -->
        <div class="question-actions">
          <el-button @click="prevQuestion" :disabled="currentIndex === 0">上一题</el-button>
          <el-button type="primary" @click="nextQuestion" :disabled="!questionList || currentIndex === questionList.length - 1">
            {{ !questionList || currentIndex === questionList.length - 1 ? '最后一题' : '下一题' }}
          </el-button>
        </div>
      </div>
    </div>

    <!-- 加载中 -->
    <div v-else class="loading-container">
      <el-loading :active="loading" text="加载中..."></el-loading>
    </div>
  </div>
</template>

<script>
import { startExam, getQuestions, saveAnswer, batchSaveAnswer, submitExam } from "@/api/exam/online"

export default {
  name: "OnlineExam",
  beforeCreate() {
    console.log('OnlineExam组件beforeCreate执行')
  },
  data() {
    return {
      loading: false,
      submitting: false,
      paperId: null,
      recordId: null,
      examRecord: null,
      questionList: [],
      currentIndex: 0,
      answers: {}, // 答案存储 { questionId: answer }
      timer: null,
      remainingTime: 0, // 剩余时间（秒）
      autoSaveTimer: null // 自动保存定时器
    }
  },
  computed: {
    currentQuestion() {
      if (this.questionList && this.questionList.length > 0 && this.currentIndex >= 0 && this.currentIndex < this.questionList.length) {
        const question = this.questionList[this.currentIndex]
        // 确保 optionList 和 questionImageList 存在
        if (!question.optionList) {
          question.optionList = []
        }
        if (!question.questionImageList) {
          question.questionImageList = []
        }
        
        // 确保多选题的答案是数组
        if (question.questionType === '2') {
          const questionId = question.questionId
          if (!this.answers[questionId] || !Array.isArray(this.answers[questionId])) {
            this.$set(this.answers, questionId, [])
          }
        }
        
        return question
      }
      return {
        optionList: [],
        questionImageList: []
      }
    }
  },
  created() {

    this.paperId = this.$route.params.paperId || this.$route.query.paperId
    if (!this.paperId) {
      this.$modal.msgError("缺少考试ID参数")
      this.$router.push({ path: "/exam/available" })
      return
    }
    // 确保paperId是数字类型
    this.paperId = parseInt(this.paperId)
    if (isNaN(this.paperId)) {
      this.$modal.msgError("考试ID参数无效")
      this.$router.push({ path: "/exam/available" })
      return
    }
    this.initExam()
  },
  beforeDestroy() {
    this.clearTimers()
  },
  methods: {
    // 初始化考试
    async initExam() {
      this.loading = true
      try {
        // 开始考试
        console.log('开始考试，paperId:', this.paperId, '类型:', typeof this.paperId)
        if (!this.paperId) {
          this.$modal.msgError("考试ID不能为空")
          this.$router.push({ path: "/exam/available" })
          return
        }
        const res = await startExam(this.paperId)
        console.log('开始考试响应:', res)
        if (res && res.code === 200) {
          this.examRecord = res.data
          this.recordId = res.data.recordId

          // 计算剩余时间
          if (this.examRecord.paper && this.examRecord.paper.duration) {
            const duration = this.examRecord.paper.duration * 60 // 转换为秒
            const elapsed = this.examRecord.startTime ?
              Math.floor((new Date() - new Date(this.examRecord.startTime)) / 1000) : 0
            this.remainingTime = Math.max(0, duration - elapsed)
          }

          // 启动倒计时
          this.startTimer()

          // 获取题目
          await this.loadQuestions()

          // 启动自动保存
          this.startAutoSave()
        } else {
          this.$modal.msgError(res.msg || "开始考试失败")
          this.$router.push({ path: "/exam/available" })
        }
      } catch (error) {
        this.$modal.msgError(error.message || "开始考试失败")
        this.$router.push({ path: "/exam/available" })
      } finally {
        this.loading = false
      }
    },

    // 加载题目
    async loadQuestions() {
      try {
        const res = await getQuestions(this.recordId)
        if (res.code === 200) {
          this.questionList = res.data || []

          // 解析题目配图和选项，初始化答案
          this.questionList.forEach(question => {
            // 解析题目配图
            if (question.questionImages) {
              try {
                question.questionImageList = JSON.parse(question.questionImages)
              } catch (e) {
                question.questionImageList = []
              }
            } else {
              question.questionImageList = []
            }
            
            // 确保选项列表存在
            if (!question.optionList) {
              question.optionList = []
            }
            
            // 为多选题初始化答案为空数组
            if (question.questionType === '2') {
              // 多选题：确保答案是数组
              if (!this.answers[question.questionId] || !Array.isArray(this.answers[question.questionId])) {
                this.$set(this.answers, question.questionId, [])
              }
            }
            
            // 调试信息
            console.log('题目ID:', question.questionId, '题型:', question.questionType, '选项数量:', question.optionList ? question.optionList.length : 0)
            if (question.questionType === '2' && (!question.optionList || question.optionList.length === 0)) {
              console.warn('多选题缺少选项:', question)
            }
          })
        }
      } catch (error) {
        console.error('加载题目失败:', error)
        this.$modal.msgError("加载题目失败")
      }
    },

    // 启动倒计时
    startTimer() {
      this.timer = setInterval(() => {
        if (this.remainingTime > 0) {
          this.remainingTime--
        } else {
          // 时间到，自动提交
          this.clearTimers()
          this.$modal.msgWarning("考试时间已到，系统将自动提交试卷")
          this.handleSubmit()
        }
      }, 1000)
    },

    // 启动自动保存
    startAutoSave() {
      // 每30秒自动保存一次
      this.autoSaveTimer = setInterval(() => {
        this.saveAnswers()
      }, 30000)
    },

    // 清除定时器
    clearTimers() {
      if (this.timer) {
        clearInterval(this.timer)
        this.timer = null
      }
      if (this.autoSaveTimer) {
        clearInterval(this.autoSaveTimer)
        this.autoSaveTimer = null
      }
    },

    // 格式化时间
    formatTime(seconds) {
      const hours = Math.floor(seconds / 3600)
      const minutes = Math.floor((seconds % 3600) / 60)
      const secs = seconds % 60
      if (hours > 0) {
        return `${hours}:${String(minutes).padStart(2, '0')}:${String(secs).padStart(2, '0')}`
      }
      return `${minutes}:${String(secs).padStart(2, '0')}`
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

    // 判断是否已回答
    isAnswered(questionId) {
      const answer = this.answers[questionId]
      if (answer === undefined || answer === null) {
        return false
      }
      // 多选题：检查数组是否为空
      if (Array.isArray(answer)) {
        return answer.length > 0
      }
      // 其他题型：检查字符串是否为空
      return answer !== ''
    },
    
    // 获取多选题答案（确保返回数组）
    getMultiChoiceAnswer(questionId) {
      const answer = this.answers[questionId]
      if (!answer || !Array.isArray(answer)) {
        return []
      }
      return answer
    },
    
    // 设置多选题答案
    setMultiChoiceAnswer(questionId, value) {
      this.$set(this.answers, questionId, Array.isArray(value) ? value : [])
    },

    // 跳转到指定题目
    goToQuestion(index) {
      this.currentIndex = index
    },

    // 上一题
    prevQuestion() {
      if (this.currentIndex > 0) {
        this.currentIndex--
      }
    },

    // 下一题
    nextQuestion() {
      if (this.currentIndex < this.questionList.length - 1) {
        this.currentIndex++
      }
    },

    // 答案改变
    handleAnswerChange() {
      // 实时保存答案
      this.saveCurrentAnswer()
    },

    // 保存当前答案
    async saveCurrentAnswer() {
      if (!this.currentQuestion || !this.recordId) {
        return
      }

      const answer = this.answers[this.currentQuestion.questionId]
      if (answer === undefined || answer === null || answer === '') {
        return
      }

      // 格式化答案
      let answerContent = answer
      if (Array.isArray(answer)) {
        // 多选题：转换为JSON数组
        answerContent = JSON.stringify(answer)
      } else if (typeof answer === 'string' || typeof answer === 'number') {
        answerContent = answer.toString()
      }

      try {
        await saveAnswer({
          recordId: this.recordId,
          questionId: this.currentQuestion.questionId,
          answerContent: answerContent
        })
      } catch (error) {
        // 静默失败，不影响用户操作
        console.error("保存答案失败:", error)
      }
    },

    // 批量保存答案
    async saveAnswers() {
      if (!this.recordId || Object.keys(this.answers).length === 0) {
        return
      }

      const answerList = []
      for (const questionId in this.answers) {
        const answer = this.answers[questionId]
        if (answer !== undefined && answer !== null && answer !== '') {
          let answerContent = answer
          if (Array.isArray(answer)) {
            answerContent = JSON.stringify(answer)
          } else {
            answerContent = answer.toString()
          }

          answerList.push({
            recordId: this.recordId,
            questionId: parseInt(questionId),
            answerContent: answerContent
          })
        }
      }

      if (answerList.length > 0) {
        try {
          await batchSaveAnswer(answerList)
        } catch (error) {
          console.error("批量保存答案失败:", error)
        }
      }
    },

    // 提交试卷
    handleSubmit() {
      this.$modal.confirm('确定要提交试卷吗？提交后将无法修改答案。').then(() => {
        this.doSubmit()
      }).catch(() => {})
    },

    // 执行提交
    async doSubmit() {
      this.submitting = true

      // 先保存所有答案
      await this.saveAnswers()

      // 清除定时器
      this.clearTimers()

      try {
        const res = await submitExam(this.recordId)
        if (res.code === 200) {
          this.$modal.msgSuccess("试卷提交成功，请等待判题结果")
          // 跳转到我的考试记录列表页面
          // 使用setTimeout确保消息提示显示后再跳转
          setTimeout(() => {
            this.$router.push({ path: "/exam/record/index" }).catch(() => {
              // 如果路由不存在，使用window.location强制跳转
              window.location.href = '/exam/record/index'
            })
          }, 500)
        } else {
          this.$modal.msgError(res.msg || "提交失败")
          this.submitting = false
        }
      } catch (error) {
        this.$modal.msgError(error.message || "提交失败")
        this.submitting = false
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.online-exam {
  padding: 20px;
  background: #f5f7fa;
  min-height: calc(100vh - 84px);
}

.exam-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #fff;
  padding: 20px 30px;
  border-radius: 8px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);

  .exam-info {
    h2 {
      margin: 0 0 10px 0;
      color: #303133;
      font-size: 24px;
    }

    .exam-meta {
      display: flex;
      gap: 30px;
      color: #606266;
      font-size: 14px;

      .timer {
        font-weight: 600;
        color: #409EFF;

        &.warning {
          color: #F56C6C;
          animation: blink 1s infinite;
        }
      }
    }
  }
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

.question-nav {
  background: #fff;
  padding: 20px;
  border-radius: 8px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);

  .nav-title {
    font-size: 16px;
    font-weight: 600;
    margin-bottom: 15px;
    color: #303133;
  }

  .nav-items {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;

    .nav-item {
      width: 40px;
      height: 40px;
      line-height: 40px;
      text-align: center;
      border: 2px solid #dcdfe6;
      border-radius: 4px;
      cursor: pointer;
      transition: all 0.3s;
      font-weight: 500;

      &:hover {
        border-color: #409EFF;
        color: #409EFF;
      }

      &.active {
        background: #409EFF;
        border-color: #409EFF;
        color: #fff;
      }

      &.answered {
        background: #67C23A;
        border-color: #67C23A;
        color: #fff;
      }
    }
  }
}

.question-content {
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);

  .question-card {
    padding: 30px;
  }

  .question-title {
    display: flex;
    align-items: center;
    gap: 15px;
    padding-bottom: 20px;
    border-bottom: 2px solid #f0f0f0;
    margin-bottom: 25px;

    .question-number {
      font-size: 16px;
      font-weight: 600;
      color: #303133;
    }

    .question-type {
      padding: 4px 12px;
      background: #409EFF;
      color: #fff;
      border-radius: 4px;
      font-size: 14px;
    }

    .question-score {
      color: #909399;
      font-size: 14px;
    }
  }

  .question-body {
    .question-text {
      font-size: 16px;
      line-height: 1.8;
      color: #303133;
      margin-bottom: 25px;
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
      margin-top: 20px;

      .option-item {
        display: block;
        padding: 12px 15px;
        margin-bottom: 12px;
        border: 1px solid #dcdfe6;
        border-radius: 6px;
        cursor: pointer;
        transition: all 0.3s;

        &:hover {
          border-color: #409EFF;
          background: #f0f9ff;
        }

        .option-label {
          font-weight: 600;
          margin-right: 8px;
        }
      }
    }
  }

  .question-actions {
    display: flex;
    justify-content: space-between;
    margin-top: 40px;
    padding-top: 20px;
    border-top: 1px solid #f0f0f0;
  }
}

.loading-container {
  min-height: 400px;
  display: flex;
  align-items: center;
  justify-content: center;
}
</style>






