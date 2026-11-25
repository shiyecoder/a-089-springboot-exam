<template>
  <div class="app-container practice-container">
    <!-- 练习模式选择 -->
    <el-card v-if="!practiceStarted" class="mode-select-card">
      <div slot="header">
        <h2>选择练习模式</h2>
      </div>
      <el-form :model="practiceForm" label-width="120px">
        <el-form-item label="练习类型">
          <el-radio-group v-model="practiceForm.practiceType">
            <el-radio label="theory">理论练习</el-radio>
            <el-radio label="skill">技能训练</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="岗位" prop="positionId">
          <el-select v-model="practiceForm.positionId" placeholder="请选择岗位" clearable @change="handlePositionChange">
            <el-option
              v-for="position in positionList"
              :key="position.positionId"
              :label="position.positionName"
              :value="position.positionId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="等级" prop="levelId">
          <el-select v-model="practiceForm.levelId" placeholder="请选择等级" clearable @change="handleLevelChange">
            <el-option
              v-for="level in levelList"
              :key="level.levelId"
              :label="level.levelName"
              :value="level.levelId"
            />
          </el-select>
        </el-form-item>
        <el-form-item v-if="practiceForm.practiceType === 'theory'" label="练习方式">
          <el-radio-group v-model="practiceForm.mode">
            <el-radio label="sequential">顺序练习</el-radio>
            <el-radio label="random">随机练习</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="章节" prop="chapterId">
          <el-select v-model="practiceForm.chapterId" placeholder="请选择章节（可选）" clearable filterable>
            <el-option
              v-for="chapter in chapterList"
              :key="chapter.chapterId"
              :label="chapter.chapterName"
              :value="chapter.chapterId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="题目数量">
          <el-input-number v-model="practiceForm.questionCount" :min="1" :max="100" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleStartPractice">开始练习</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 练习题目 -->
    <div v-else class="practice-content">
      <div class="practice-header">
        <div class="practice-info">
          <h3>练习模式</h3>
          <span>第 {{ currentIndex + 1 }} 题 / 共 {{ questionList.length }} 题</span>
        </div>
        <el-button @click="handleSubmitPractice">提交练习</el-button>
      </div>

      <div class="question-card" v-if="currentQuestion">
        <div class="question-title">
          <span class="question-type">{{ getQuestionTypeName(currentQuestion.questionType) }}</span>
          <span class="question-score">（{{ currentQuestion.score }}分）</span>
        </div>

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
                  class="option-image"
                />
              </el-radio>
            </el-radio-group>
          </div>

          <!-- 多选题 -->
          <div v-if="currentQuestion.questionType === '2'" class="options">
            <el-checkbox-group v-model="answers[currentQuestion.questionId]" @change="handleAnswerChange">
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
                  class="option-image"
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

          <!-- 显示答案和解析（练习模式） -->
          <div v-if="showAnswer" class="answer-section">
            <div class="answer-result" :class="{ 'correct': isCorrect, 'wrong': !isCorrect }">
              <el-tag :type="isCorrect ? 'success' : 'danger'" size="medium">
                {{ isCorrect ? '回答正确' : '回答错误' }}
              </el-tag>
            </div>
            <div v-if="currentQuestion.answer" class="correct-answer">
              <div class="answer-label">正确答案：</div>
              <div class="answer-content">{{ currentQuestion.answer }}</div>
            </div>
            <div v-if="currentQuestion.analysis" class="analysis">
              <div class="analysis-label">解析：</div>
              <div class="analysis-content" v-html="currentQuestion.analysis"></div>
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="question-actions">
            <el-button @click="handleCheckAnswer" v-if="!showAnswer">查看答案</el-button>
            <el-button @click="prevQuestion" :disabled="currentIndex === 0">上一题</el-button>
            <el-button type="primary" @click="nextQuestion" :disabled="currentIndex === questionList.length - 1">
              {{ currentIndex === questionList.length - 1 ? '最后一题' : '下一题' }}
            </el-button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { startPractice, getPracticeQuestions, submitPracticeAnswer } from "@/api/exam/practice"
import { listAllChapter } from "@/api/exam/chapter"
import { listPositionAll } from "@/api/exam/position"
import { listLevelByPosition } from "@/api/exam/level"
import { addWrongQuestion } from "@/api/exam/wrongQuestion"

export default {
  name: "ExamPractice",
  data() {
    return {
      practiceStarted: false,
      practiceId: null,
      practiceForm: {
        practiceType: 'theory',
        positionId: null,
        levelId: null,
        mode: 'sequential',
        chapterId: null,
        questionCount: 20
      },
      positionList: [],
      levelList: [],
      chapterList: [],
      questionList: [],
      currentIndex: 0,
      answers: {},
      showAnswer: false
    }
  },
  computed: {
    currentQuestion() {
      if (this.questionList.length > 0 && this.currentIndex >= 0 && this.currentIndex < this.questionList.length) {
        return this.questionList[this.currentIndex]
      }
      return null
    },
    isCorrect() {
      if (!this.currentQuestion || !this.showAnswer) {
        return false
      }
      const userAnswer = this.answers[this.currentQuestion.questionId]
      if (userAnswer === undefined || userAnswer === null || userAnswer === '') {
        return false
      }
      // 简答题不自动判断
      if (this.currentQuestion.questionType === '4') {
        return null
      }
      // 理论题判断逻辑
      const correctAnswer = this.getCorrectAnswer(this.currentQuestion)
      return this.compareAnswer(userAnswer, correctAnswer)
    }
  },
  created() {
    this.loadPositions()
  },
  methods: {
    /** 加载岗位列表 */
    loadPositions() {
      listPositionAll().then(response => {
        if (response.code === 200) {
          this.positionList = response.data || [];
        } else {
          this.positionList = [];
        }
      }).catch(() => {
        this.positionList = [];
      });
    },
    /** 岗位改变时加载等级列表 */
    handlePositionChange(positionId) {
      this.practiceForm.levelId = null;
      this.levelList = [];
      this.chapterList = [];
      
      if (positionId) {
        listLevelByPosition(positionId).then(response => {
          if (response.code === 200) {
            this.levelList = response.data || [];
          } else {
            this.levelList = [];
          }
        }).catch(() => {
          this.levelList = [];
        });
      }
    },
    /** 等级改变时加载章节列表 */
    handleLevelChange(levelId) {
      this.practiceForm.chapterId = null;
      this.chapterList = [];
      
      if (levelId && this.practiceForm.positionId) {
        listAllChapter({
          positionId: this.practiceForm.positionId,
          levelId: levelId,
          status: '0'
        }).then(response => {
          if (response.code === 200) {
            // response.data 是数组
            this.chapterList = Array.isArray(response.data) ? response.data : [];
          } else {
            this.chapterList = [];
          }
        }).catch((error) => {
          console.error('加载章节列表失败:', error);
          this.chapterList = [];
        });
      }
    },
    /** 开始练习 */
    async handleStartPractice() {
      if (!this.practiceForm.positionId || !this.practiceForm.levelId) {
        this.$modal.msgWarning("请选择岗位和等级")
        return
      }
      
      try {
        const res = await startPractice(this.practiceForm)
        if (res.code === 200) {
          this.practiceId = res.data.practiceId
          // 直接使用返回的题目列表
          this.questionList = res.data.questionList || []
          // 解析题目配图
          this.questionList.forEach(question => {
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
          })
          
          if (this.questionList.length === 0) {
            this.$modal.msgWarning("没有找到符合条件的题目")
            return
          }
          
          this.practiceStarted = true
          this.currentIndex = 0
          this.answers = {}
          this.showAnswer = false
        } else {
          this.$modal.msgError(res.msg || "开始练习失败")
        }
      } catch (error) {
        console.error("开始练习失败:", error)
        this.$modal.msgError("开始练习失败")
      }
    },
    /** 获取题型名称 */
    getQuestionTypeName(type) {
      const typeMap = {
        '1': '单选题',
        '2': '多选题',
        '3': '判断题',
        '4': '简答题'
      }
      return typeMap[type] || '未知题型'
    },
    /** 获取正确答案 */
    getCorrectAnswer(question) {
      if (question.questionType === '4') {
        return question.answer
      }
      // 理论题：从选项中找出正确答案
      const correctOptions = question.optionList.filter(opt => opt.isCorrect === '1')
      if (question.questionType === '2') {
        // 多选题：返回选项ID数组
        return correctOptions.map(opt => opt.optionId.toString())
      } else {
        // 单选题、判断题：返回选项ID
        return correctOptions.length > 0 ? correctOptions[0].optionId.toString() : null
      }
    },
    /** 比较答案 */
    compareAnswer(userAnswer, correctAnswer) {
      if (Array.isArray(userAnswer) && Array.isArray(correctAnswer)) {
        // 多选题：比较数组
        return JSON.stringify(userAnswer.sort()) === JSON.stringify(correctAnswer.sort())
      } else {
        return userAnswer === correctAnswer
      }
    },
    /** 查看答案 */
    handleCheckAnswer() {
      this.showAnswer = true
      // 提交答案
      this.submitAnswer()
    },
    /** 提交答案 */
    async submitAnswer() {
      if (!this.currentQuestion) {
        return
      }
      
      const answer = this.answers[this.currentQuestion.questionId]
      if (answer === undefined || answer === null || answer === '') {
        return
      }
      
      let answerContent = answer
      if (Array.isArray(answer)) {
        answerContent = JSON.stringify(answer)
      } else {
        answerContent = answer.toString()
      }
      
      try {
        await submitPracticeAnswer({
          practiceId: this.practiceId,
          questionId: this.currentQuestion.questionId,
          answerContent: answerContent
        })
      } catch (error) {
        console.error("提交答案失败:", error)
      }
    },
    /** 答案改变 */
    handleAnswerChange() {
      if (this.showAnswer) {
        // 如果已经显示答案，重新判断
        this.$forceUpdate()
      }
    },
    /** 上一题 */
    prevQuestion() {
      if (this.currentIndex > 0) {
        this.currentIndex--
        this.showAnswer = false
      }
    },
    /** 下一题 */
    nextQuestion() {
      if (this.currentIndex < this.questionList.length - 1) {
        this.currentIndex++
        this.showAnswer = false
      }
    },
    /** 提交练习 */
    handleSubmitPractice() {
      this.$modal.confirm('确定要提交练习吗？').then(() => {
        // 计算练习结果
        const totalCount = this.questionList.length
        let correctCount = 0
        const answerList = []
        const wrongQuestions = [] // 收集错题
        
        this.questionList.forEach((question, index) => {
          const userAnswer = this.answers[question.questionId]
          let isCorrect = null
          
          if (question.questionType === '4') {
            // 简答题不判断对错
            isCorrect = null
          } else {
            // 理论题判断对错
            const correctAnswer = this.getCorrectAnswer(question)
            isCorrect = this.compareAnswer(userAnswer, correctAnswer)
            if (isCorrect) {
              correctCount++
            } else {
              // 收集错题
              wrongQuestions.push({
                questionId: question.questionId,
                wrongAnswer: userAnswer ? (Array.isArray(userAnswer) ? JSON.stringify(userAnswer) : userAnswer.toString()) : ''
              })
            }
          }
          
          answerList.push({
            answerId: index + 1,
            questionId: question.questionId,
            question: question,
            answerContent: userAnswer ? (Array.isArray(userAnswer) ? JSON.stringify(userAnswer) : userAnswer.toString()) : null,
            isCorrect: isCorrect
          })
        })
        
        const practiceResult = {
          practiceId: this.practiceId,
          totalCount: totalCount,
          correctCount: correctCount,
          wrongCount: totalCount - correctCount,
          answerList: answerList
        }
        
        // 保存到sessionStorage
        sessionStorage.setItem('practiceResult_' + this.practiceId, JSON.stringify(practiceResult))
        
        // 如果有错题，询问是否添加到错题集
        if (wrongQuestions.length > 0) {
          this.$modal.confirm(
            `本次练习共有 ${wrongQuestions.length} 道错题，是否添加到错题集？`,
            '提示',
            {
              confirmButtonText: '是',
              cancelButtonText: '否',
              type: 'info'
            }
          ).then(() => {
            // 用户选择"是"，批量添加错题到错题集
            this.addWrongQuestionsToCollection(wrongQuestions).then(() => {
              // 跳转到结果页面
              this.$router.push({ path: "/exam/practice/result/" + this.practiceId })
            }).catch(() => {
              // 即使添加失败也跳转到结果页面
              this.$router.push({ path: "/exam/practice/result/" + this.practiceId })
            })
          }).catch(() => {
            // 用户选择"否"，直接跳转到结果页面
            this.$router.push({ path: "/exam/practice/result/" + this.practiceId })
          })
        } else {
          // 没有错题，直接跳转到结果页面
          this.$router.push({ path: "/exam/practice/result/" + this.practiceId })
        }
      }).catch(() => {})
    },
    /** 批量添加错题到错题集 */
    async addWrongQuestionsToCollection(wrongQuestions) {
      const promises = wrongQuestions.map(wq => {
        return addWrongQuestion({
          questionId: wq.questionId,
          wrongAnswer: wq.wrongAnswer
        }).catch(error => {
          console.error('添加错题失败:', error)
          // 单个失败不影响其他
          return null
        })
      })
      
      try {
        await Promise.all(promises)
        this.$modal.msgSuccess(`成功添加 ${wrongQuestions.length} 道错题到错题集`)
      } catch (error) {
        console.error('批量添加错题失败:', error)
        this.$modal.msgWarning('部分错题添加失败，请稍后重试')
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.practice-container {
  padding: 20px;
}

.mode-select-card {
  max-width: 800px;
  margin: 0 auto;
}

.practice-content {
  .practice-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
    padding: 20px;
    background: #fff;
    border-radius: 8px;
    
    .practice-info {
      h3 {
        margin: 0 0 10px 0;
      }
    }
  }
  
  .question-card {
    background: #fff;
    padding: 30px;
    border-radius: 8px;
    
    .question-title {
      display: flex;
      align-items: center;
      gap: 15px;
      padding-bottom: 20px;
      border-bottom: 2px solid #f0f0f0;
      margin-bottom: 25px;
      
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
      
      .answer-section {
        margin-top: 30px;
        padding: 20px;
        background: #f5f7fa;
        border-radius: 8px;
        
        .answer-result {
          margin-bottom: 15px;
          
          &.correct {
            color: #67C23A;
          }
          
          &.wrong {
            color: #F56C6C;
          }
        }
        
        .correct-answer,
        .analysis {
          margin-top: 15px;
          
          .answer-label,
          .analysis-label {
            font-weight: 600;
            margin-bottom: 10px;
            color: #303133;
          }
          
          .answer-content,
          .analysis-content {
            line-height: 1.8;
            color: #606266;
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
  }
}
</style>


