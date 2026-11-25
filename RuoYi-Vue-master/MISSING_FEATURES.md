# 缺失功能补充说明

## 一、Excel导入功能（试题管理页面）

### 位置
`src/views/exam/question/index.vue`

### 需要添加的内容

#### 1. 在按钮区域添加导入按钮（第73行后）
```vue
<el-col :span="1.5">
  <el-button
    type="info"
    plain
    icon="el-icon-upload2"
    size="mini"
    @click="handleImport"
    v-hasPermi="['exam:question:import']"
  >导入</el-button>
</el-col>
```

#### 2. 在data中添加upload对象
```javascript
upload: {
  // 是否显示弹出层（用户导入）
  open: false,
  // 弹出层标题（用户导入）
  title: "",
  // 是否禁用上传
  isUploading: false,
  // 是否更新已经存在的用户数据
  updateSupport: 0,
  // 设置上传的请求头部
  headers: { Authorization: "Bearer " + getToken() },
  // 上传的地址
  url: process.env.VUE_APP_BASE_API + "/exam/import/importData"
}
```

#### 3. 在methods中添加导入相关方法
```javascript
/** 导入按钮操作 */
handleImport() {
  this.upload.title = "试题导入"
  this.upload.open = true
},
/** 下载模板操作 */
importTemplate() {
  this.download('exam/import/importTemplate', {
  }, `question_template_${new Date().getTime()}.xlsx`)
},
// 文件上传中处理
handleFileUploadProgress(event, file, fileList) {
  this.upload.isUploading = true
},
// 文件上传成功处理
handleFileSuccess(response, file, fileList) {
  this.upload.open = false
  this.upload.isUploading = false
  this.$refs.upload.clearFiles()
  this.$alert("<div style='overflow: auto;overflow-x: hidden;max-height: 70vh;padding: 10px 20px 0;'>" + response.msg + "</div>", "导入结果", { dangerouslyUseHTMLString: true })
  this.getList()
},
// 提交上传文件
submitFileForm() {
  const file = this.$refs.upload.uploadFiles
  if (!file || file.length === 0 || !file[0].name.toLowerCase().endsWith('.xls') && !file[0].name.toLowerCase().endsWith('.xlsx')) {
    this.$modal.msgError("请选择后缀为 "xls"或"xlsx" 的文件。")
    return
  }
  this.$refs.upload.submit()
}
```

#### 4. 在template末尾添加导入对话框（在最后一个</el-dialog>后）
```vue
<!-- 用户导入对话框 -->
<el-dialog :title="upload.title" :visible.sync="upload.open" width="400px" append-to-body>
  <el-upload 
    ref="upload" 
    :limit="1" 
    accept=".xlsx, .xls" 
    :headers="upload.headers" 
    :action="upload.url + '?updateSupport=' + upload.updateSupport" 
    :disabled="upload.isUploading" 
    :on-progress="handleFileUploadProgress" 
    :on-success="handleFileSuccess" 
    :auto-upload="false" 
    drag
  >
    <i class="el-icon-upload"></i>
    <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
    <div class="el-upload__tip text-center" slot="tip">
      <div class="el-upload__tip" slot="tip">
        <el-checkbox v-model="upload.updateSupport" />是否更新已经存在的试题数据
      </div>
      <span>仅允许导入xls、xlsx格式文件。</span>
      <el-link type="primary" :underline="false" style="font-size: 12px; vertical-align: baseline" @click="importTemplate">下载模板</el-link>
    </div>
  </el-upload>
  <div slot="footer" class="dialog-footer">
    <el-button type="primary" @click="submitFileForm">确 定</el-button>
    <el-button @click="upload.open = false">取 消</el-button>
  </div>
</el-dialog>
```

#### 5. 在imports中添加getToken
```javascript
import { getToken } from "@/utils/auth"
```

---

## 二、试卷题目配置功能（试卷管理页面）

### 位置
`src/views/exam/paper/index.vue`

### 需要添加的内容

#### 1. 在试卷表单中添加题目选择区域（在备注字段后）
```vue
<el-form-item label="题目配置">
  <el-button type="primary" size="small" @click="handleSelectQuestions">选择题目</el-button>
  <span style="margin-left: 10px; color: #909399;" v-if="form.questionList && form.questionList.length > 0">
    已选择 {{ form.questionList.length }} 题，总分：{{ calculateTotalScore() }} 分
  </span>
</el-form-item>

<!-- 已选题目列表 -->
<el-form-item v-if="form.questionList && form.questionList.length > 0" label="已选题目">
  <el-table :data="form.questionList" border max-height="300">
    <el-table-column label="序号" type="index" width="60" />
    <el-table-column label="题目内容" prop="questionTitle" :show-overflow-tooltip="true" />
    <el-table-column label="题型" prop="questionType" width="100">
      <template slot-scope="scope">
        <el-tag v-if="scope.row.questionType === '1'" type="primary" size="mini">单选题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '2'" type="success" size="mini">多选题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '3'" type="warning" size="mini">判断题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '4'" type="info" size="mini">简答题</el-tag>
      </template>
    </el-table-column>
    <el-table-column label="分值" prop="score" width="120">
      <template slot-scope="scope">
        <el-input-number 
          v-model="scope.row.score" 
          :min="0" 
          :precision="1" 
          size="mini"
          @change="updateTotalScore"
        />
      </template>
    </el-table-column>
    <el-table-column label="操作" width="100">
      <template slot-scope="scope">
        <el-button size="mini" type="text" icon="el-icon-delete" @click="removeQuestion(scope.$index)">移除</el-button>
      </template>
    </el-table-column>
  </el-table>
</el-form-item>
```

#### 2. 添加题目选择对话框（在查看试卷对话框后）
```vue
<!-- 题目选择对话框 -->
<el-dialog title="选择题目" :visible.sync="questionSelectOpen" width="1200px" append-to-body>
  <el-form :model="questionQueryParams" ref="questionQueryForm" size="small" :inline="true" label-width="68px">
    <el-form-item label="题目内容" prop="questionTitle">
      <el-input
        v-model="questionQueryParams.questionTitle"
        placeholder="请输入题目内容"
        clearable
        @keyup.enter.native="handleQuestionQuery"
      />
    </el-form-item>
    <el-form-item label="题目类型" prop="questionType">
      <el-select v-model="questionQueryParams.questionType" placeholder="题目类型" clearable>
        <el-option label="单选题" value="1" />
        <el-option label="多选题" value="2" />
        <el-option label="判断题" value="3" />
        <el-option label="简答题" value="4" />
      </el-select>
    </el-form-item>
    <el-form-item label="岗位" prop="position">
      <el-select v-model="questionQueryParams.position" placeholder="岗位" clearable>
        <el-option label="物流" value="物流" />
        <el-option label="专卖" value="专卖" />
        <el-option label="营销" value="营销" />
      </el-select>
    </el-form-item>
    <el-form-item label="等级" prop="level">
      <el-select v-model="questionQueryParams.level" placeholder="等级" clearable>
        <el-option label="初级" value="初级" />
        <el-option label="中级" value="中级" />
        <el-option label="高级" value="高级" />
      </el-select>
    </el-form-item>
    <el-form-item>
      <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuestionQuery">搜索</el-button>
      <el-button icon="el-icon-refresh" size="mini" @click="resetQuestionQuery">重置</el-button>
    </el-form-item>
  </el-form>

  <el-table 
    v-loading="questionLoading" 
    :data="questionSelectList" 
    @selection-change="handleQuestionSelectionChange"
    max-height="400"
  >
    <el-table-column type="selection" width="55" align="center" />
    <el-table-column label="题目ID" align="center" prop="questionId" width="80" />
    <el-table-column label="题目内容" align="center" prop="questionTitle" :show-overflow-tooltip="true" min-width="200" />
    <el-table-column label="题目类型" align="center" prop="questionType" width="100">
      <template slot-scope="scope">
        <el-tag v-if="scope.row.questionType === '1'" type="primary" size="mini">单选题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '2'" type="success" size="mini">多选题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '3'" type="warning" size="mini">判断题</el-tag>
        <el-tag v-else-if="scope.row.questionType === '4'" type="info" size="mini">简答题</el-tag>
      </template>
    </el-table-column>
    <el-table-column label="岗位" align="center" prop="position" width="100" />
    <el-table-column label="等级" align="center" prop="level" width="100" />
    <el-table-column label="分值" align="center" prop="score" width="80" />
  </el-table>
  
  <pagination
    v-show="questionTotal>0"
    :total="questionTotal"
    :page.sync="questionQueryParams.pageNum"
    :limit.sync="questionQueryParams.pageSize"
    @pagination="getQuestionList"
  />

  <div slot="footer" class="dialog-footer">
    <el-button type="primary" @click="confirmSelectQuestions">确 定</el-button>
    <el-button @click="questionSelectOpen = false">取 消</el-button>
  </div>
</el-dialog>
```

#### 3. 在data中添加题目选择相关数据
```javascript
// 题目选择相关
questionSelectOpen: false,
questionLoading: false,
questionSelectList: [],
questionTotal: 0,
selectedQuestions: [],
questionQueryParams: {
  pageNum: 1,
  pageSize: 10,
  questionTitle: null,
  questionType: null,
  position: null,
  level: null
}
```

#### 4. 在methods中添加题目选择相关方法
```javascript
/** 选择题目 */
handleSelectQuestions() {
  // 如果已设置岗位和等级，自动填充到查询条件
  if (this.form.position) {
    this.questionQueryParams.position = this.form.position
  }
  if (this.form.level) {
    this.questionQueryParams.level = this.form.level
  }
  this.questionSelectOpen = true
  this.getQuestionList()
},
/** 查询题目列表 */
getQuestionList() {
  this.questionLoading = true
  listQuestion(this.questionQueryParams).then(response => {
    this.questionSelectList = response.rows
    this.questionTotal = response.total
    this.questionLoading = false
  })
},
/** 题目搜索按钮操作 */
handleQuestionQuery() {
  this.questionQueryParams.pageNum = 1
  this.getQuestionList()
},
/** 题目重置按钮操作 */
resetQuestionQuery() {
  this.resetForm("questionQueryForm")
  this.handleQuestionQuery()
},
// 题目多选框选中数据
handleQuestionSelectionChange(selection) {
  this.selectedQuestions = selection
},
/** 确认选择题目 */
confirmSelectQuestions() {
  if (this.selectedQuestions.length === 0) {
    this.$modal.msgWarning("请至少选择一道题目")
    return
  }
  
  // 合并已选题目（避免重复）
  const existingIds = (this.form.questionList || []).map(q => q.questionId)
  const newQuestions = this.selectedQuestions.filter(q => !existingIds.includes(q.questionId))
  
  if (this.form.questionList) {
    this.form.questionList = this.form.questionList.concat(newQuestions)
  } else {
    this.form.questionList = newQuestions
  }
  
  this.updateTotalScore()
  this.questionSelectOpen = false
  this.selectedQuestions = []
},
/** 移除题目 */
removeQuestion(index) {
  this.form.questionList.splice(index, 1)
  this.updateTotalScore()
},
/** 计算总分 */
calculateTotalScore() {
  if (!this.form.questionList || this.form.questionList.length === 0) {
    return 0
  }
  return this.form.questionList.reduce((sum, q) => sum + (q.score || 0), 0)
},
/** 更新总分 */
updateTotalScore() {
  this.form.totalScore = this.calculateTotalScore()
}
```

#### 5. 在imports中添加listQuestion
```javascript
import { listQuestion } from "@/api/exam/question"
```

#### 6. 在reset方法中初始化questionList
```javascript
reset() {
  this.form = {
    paperId: null,
    paperName: null,
    position: null,
    level: null,
    duration: 60,
    accessType: "1",
    accessPassword: null,
    startTime: null,
    endTime: null,
    status: "0",
    remark: null,
    questionList: [] // 添加这行
  };
  this.resetForm("form");
}
```

---

## 三、按岗位和等级一键导入（可选功能）

### 位置
可以创建一个新的页面或在题库分类管理页面添加

### 功能说明
- 选择岗位和等级
- 上传Excel文件
- 自动将题目关联到对应的岗位和等级分类

### 实现方式
在导入时，如果指定了岗位和等级，可以自动创建或关联到对应的分类。

---

## 四、执行步骤

1. **添加Excel导入功能**
   - 修改 `src/views/exam/question/index.vue`
   - 按照上述说明添加导入按钮、对话框和相关方法

2. **添加试卷题目配置功能**
   - 修改 `src/views/exam/paper/index.vue`
   - 按照上述说明添加题目选择功能

3. **测试功能**
   - 测试Excel导入是否正常工作
   - 测试题目选择是否正常工作
   - 测试试卷创建和修改是否正常

---

## 五、注意事项

1. **权限控制**：确保导入和题目选择功能都有相应的权限控制
2. **数据验证**：在提交试卷时，需要验证是否选择了题目
3. **总分计算**：题目分值修改后，需要自动更新试卷总分
4. **题目去重**：选择题目时，需要避免重复选择同一题目









