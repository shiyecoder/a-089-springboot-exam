<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="题目内容" prop="questionTitle">
        <el-input
          v-model="queryParams.questionTitle"
          placeholder="请输入题目内容"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="题目类型" prop="questionType">
        <el-select v-model="queryParams.questionType" placeholder="题目类型" clearable>
          <el-option label="单选题" value="1" />
          <el-option label="多选题" value="2" />
          <el-option label="判断题" value="3" />
          <el-option label="简答题" value="4" />
        </el-select>
      </el-form-item>
      <el-form-item label="岗位" prop="positionId">
        <el-select v-model="queryParams.positionId" placeholder="请选择岗位" clearable @change="handleQueryPositionChange">
          <el-option
            v-for="position in positionList"
            :key="position.positionId"
            :label="position.positionName"
            :value="position.positionId"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="等级" prop="levelId">
        <el-select v-model="queryParams.levelId" placeholder="请选择等级" clearable>
          <el-option
            v-for="level in queryLevelList"
            :key="level.levelId"
            :label="level.levelName"
            :value="level.levelId"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['exam:question:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['exam:question:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['exam:question:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['exam:question:export']"
        >导出</el-button>
      </el-col>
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
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="questionList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="题目ID" align="center" prop="questionId" width="80" />
      <el-table-column label="题目内容" align="center" prop="questionTitle" :show-overflow-tooltip="true" min-width="200" />
      <el-table-column label="题目类型" align="center" prop="questionType" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.questionType === '1'" type="primary">单选题</el-tag>
          <el-tag v-else-if="scope.row.questionType === '2'" type="success">多选题</el-tag>
          <el-tag v-else-if="scope.row.questionType === '3'" type="warning">判断题</el-tag>
          <el-tag v-else-if="scope.row.questionType === '4'" type="info">简答题</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="岗位" align="center" prop="positionName" width="100" />
      <el-table-column label="等级" align="center" prop="levelName" width="100" />
      <el-table-column label="分值" align="center" prop="score" width="80" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleView(scope.row)"
          >查看</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['exam:question:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['exam:question:remove']"
          >删除</el-button>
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

    <!-- 添加或修改试题对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="900px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="题目类型" prop="questionType">
          <el-radio-group v-model="form.questionType" @change="handleTypeChange">
            <el-radio label="1">单选题</el-radio>
            <el-radio label="2">多选题</el-radio>
            <el-radio label="3">判断题</el-radio>
            <el-radio label="4">简答题</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="题目内容" prop="questionTitle">
          <el-input v-model="form.questionTitle" type="textarea" :rows="4" placeholder="请输入题目内容" />
        </el-form-item>
        <el-form-item label="题目配图">
          <el-upload
            :action="uploadUrl"
            :headers="uploadHeaders"
            list-type="picture-card"
            :file-list="questionImageList"
            :on-success="handleQuestionImageSuccess"
            :on-remove="handleQuestionImageRemove"
            :limit="5"
          >
            <i class="el-icon-plus"></i>
          </el-upload>
        </el-form-item>
        <el-form-item label="岗位" prop="positionId">
          <el-select v-model="form.positionId" placeholder="请选择岗位" @change="handleFormPositionChange">
            <el-option
              v-for="position in positionList"
              :key="position.positionId"
              :label="position.positionName"
              :value="position.positionId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="等级" prop="levelId">
          <el-select v-model="form.levelId" placeholder="请选择等级">
            <el-option
              v-for="level in formLevelList"
              :key="level.levelId"
              :label="level.levelName"
              :value="level.levelId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="章节" prop="chapterId">
          <el-select v-model="form.chapterId" placeholder="请选择章节" clearable filterable>
            <el-option
              v-for="chapter in chapterList"
              :key="chapter.chapterId"
              :label="chapter.chapterName"
              :value="chapter.chapterId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="分值" prop="score">
          <el-input-number v-model="form.score" :min="0" :precision="1" />
        </el-form-item>
        
        <!-- 选项（单选题、多选题、判断题） -->
        <div v-if="['1', '2', '3'].includes(form.questionType)">
          <el-form-item label="选项">
            <div v-for="(option, index) in form.optionList" :key="index" class="option-item">
              <el-input v-model="option.optionLabel" placeholder="选项标签" style="width: 80px;" />
              <el-input v-model="option.optionContent" placeholder="选项内容" style="width: 300px; margin-left: 10px;" />
              <el-upload
                :action="uploadUrl"
                :headers="uploadHeaders"
                :show-file-list="false"
                :on-success="(res) => handleOptionImageSuccess(res, index)"
                style="display: inline-block; margin-left: 10px;"
              >
                <el-button size="mini" type="text">上传图片</el-button>
              </el-upload>
              <el-checkbox v-model="option.isCorrect" style="margin-left: 10px;">正确答案</el-checkbox>
              <el-button size="mini" type="danger" icon="el-icon-delete" @click="removeOption(index)" style="margin-left: 10px;"></el-button>
            </div>
            <el-button size="mini" type="primary" icon="el-icon-plus" @click="addOption">添加选项</el-button>
          </el-form-item>
        </div>
        
        <!-- 简答题答案 -->
        <el-form-item v-if="form.questionType === '4'" label="参考答案" prop="answer">
          <el-input v-model="form.answer" type="textarea" :rows="4" placeholder="请输入参考答案" />
        </el-form-item>
        
        <el-form-item label="解析" prop="analysis">
          <el-input v-model="form.analysis" type="textarea" :rows="3" placeholder="请输入题目解析" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio label="0">正常</el-radio>
            <el-radio label="1">停用</el-radio>
          </el-radio-group>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 查看试题对话框 -->
    <el-dialog title="查看试题" :visible.sync="viewOpen" width="800px" append-to-body>
      <div v-if="viewQuestion">
        <div class="view-item">
          <span class="label">题目类型：</span>
          <el-tag v-if="viewQuestion.questionType === '1'" type="primary">单选题</el-tag>
          <el-tag v-else-if="viewQuestion.questionType === '2'" type="success">多选题</el-tag>
          <el-tag v-else-if="viewQuestion.questionType === '3'" type="warning">判断题</el-tag>
          <el-tag v-else-if="viewQuestion.questionType === '4'" type="info">简答题</el-tag>
        </div>
        <div class="view-item">
          <span class="label">题目内容：</span>
          <div v-html="viewQuestion.questionTitle"></div>
        </div>
        <div class="view-item" v-if="viewQuestion.optionList && viewQuestion.optionList.length > 0">
          <span class="label">选项：</span>
          <div v-for="option in viewQuestion.optionList" :key="option.optionId" class="option-view">
            <span>{{ option.optionLabel }}. {{ option.optionContent }}</span>
            <el-tag v-if="option.isCorrect === '1'" type="success" size="mini" style="margin-left: 10px;">正确答案</el-tag>
          </div>
        </div>
        <div class="view-item" v-if="viewQuestion.answer">
          <span class="label">参考答案：</span>
          <div v-if="viewQuestion.questionType === '4'">{{ viewQuestion.answer }}</div>
          <div v-else-if="viewQuestion.questionType === '2'">
            <span v-for="(ans, index) in getMultiChoiceAnswer(viewQuestion.answer)" :key="index">
              <el-tag type="success" size="mini" style="margin-right: 5px;">{{ ans }}</el-tag>
            </span>
          </div>
          <div v-else>
            <el-tag type="success" size="mini">{{ getSingleChoiceAnswer(viewQuestion.answer) }}</el-tag>
          </div>
        </div>
        <div class="view-item" v-if="viewQuestion.analysis">
          <span class="label">解析：</span>
          <div v-html="viewQuestion.analysis"></div>
        </div>
      </div>
    </el-dialog>

    <!-- 试题导入对话框 -->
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
  </div>
</template>

<script>
import { listQuestion, getQuestion, delQuestion, addQuestion, updateQuestion } from "@/api/exam/question"
import { listChapter } from "@/api/exam/chapter"
import { listPositionAll } from "@/api/exam/position"
import { listLevelByPosition } from "@/api/exam/level"
import { getToken } from "@/utils/auth"

export default {
  name: "ExamQuestion",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 试题表格数据
      questionList: [],
      // 章节列表
      chapterList: [],
      // 岗位列表
      positionList: [],
      // 等级列表（查询用）
      queryLevelList: [],
      // 等级列表（表单用）
      formLevelList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 是否显示查看弹出层
      viewOpen: false,
      // 查看的题目
      viewQuestion: null,
      // 题目配图列表
      questionImageList: [],
      // 上传地址
      uploadUrl: process.env.VUE_APP_BASE_API + "/common/upload",
      // 上传请求头
      uploadHeaders: {
        Authorization: "Bearer " + getToken()
      },
      // 导入相关
      upload: {
        // 是否显示弹出层（试题导入）
        open: false,
        // 弹出层标题（试题导入）
        title: "",
        // 是否禁用上传
        isUploading: false,
        // 是否更新已经存在的试题数据
        updateSupport: 0,
        // 设置上传的请求头部
        headers: { Authorization: "Bearer " + getToken() },
        // 上传的地址
        url: process.env.VUE_APP_BASE_API + "/exam/import/importData"
      },
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        questionTitle: null,
        questionType: null,
        positionId: null,
        levelId: null
      },
      // 表单参数
      form: {
        questionType: "1",
        optionList: []
      },
      // 表单校验
      rules: {
        questionTitle: [
          { required: true, message: "题目内容不能为空", trigger: "blur" }
        ],
        questionType: [
          { required: true, message: "题目类型不能为空", trigger: "change" }
        ],
        positionId: [
          { required: true, message: "岗位不能为空", trigger: "change" }
        ],
        levelId: [
          { required: true, message: "等级不能为空", trigger: "change" }
        ],
        score: [
          { required: true, message: "分值不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.loadChapters();
    this.loadPositions();
  },
  methods: {
    /** 查询试题列表 */
    getList() {
      this.loading = true;
      listQuestion(this.queryParams).then(response => {
        this.questionList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 加载章节列表 */
    loadChapters() {
      listChapter({ pageNum: 1, pageSize: 1000 }).then(response => {
        this.chapterList = response.rows || [];
      });
    },
    /** 过滤章节列表（根据选择的岗位和等级） */
    get filteredChapterList() {
      const list = Array.isArray(this.chapterList) ? this.chapterList : [];
      if (!this.form || (!this.form.positionId && !this.form.levelId)) {
        return list;
      }
      return list.filter(chapter => {
        if (!chapter) {
          return false;
        }
        if (this.form.positionId && chapter.positionId !== this.form.positionId) {
          return false;
        }
        if (this.form.levelId && chapter.levelId !== this.form.levelId) {
          return false;
        }
        return true;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        questionId: null,
        questionType: "1",
        questionTitle: null,
        questionImages: null,
        positionId: null,
        levelId: null,
        chapterId: null,
        score: null,
        answer: null,
        analysis: null,
        status: "0",
        optionList: []
      };
      this.questionImageList = [];
      this.formLevelList = [];
      this.resetForm("form");
    },
    /** 加载岗位列表 */
    loadPositions() {
      listPositionAll().then(response => {
        this.positionList = response.data || [];
      });
    },
    /** 查询时岗位变化 */
    handleQueryPositionChange(positionId) {
      this.queryParams.levelId = null;
      if (positionId) {
        listLevelByPosition(positionId).then(response => {
          this.queryLevelList = response.data || [];
        });
      } else {
        this.queryLevelList = [];
      }
    },
    /** 表单中岗位变化 */
    handleFormPositionChange(positionId, preserveLevelId) {
      const savedLevelId = preserveLevelId ? this.form.levelId : null;
      this.form.levelId = null;
      if (positionId) {
        listLevelByPosition(positionId).then(response => {
          this.formLevelList = response.data || [];
          // 如果是在修改时加载，且保存的levelId在列表中，则恢复它
          if (preserveLevelId && savedLevelId) {
            const levelExists = this.formLevelList.some(level => level.levelId === savedLevelId);
            if (levelExists) {
              this.form.levelId = savedLevelId;
            }
          }
        });
      } else {
        this.formLevelList = [];
      }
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
      this.ids = selection.map(item => item.questionId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加试题";
      this.addOption(); // 默认添加一个选项
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const questionId = row.questionId || this.ids[0]
      getQuestion(questionId).then(response => {
        this.form = response.data;
        // 加载对应岗位的等级列表，并保留当前的levelId
        if (this.form.positionId) {
          this.handleFormPositionChange(this.form.positionId, true);
        }
        // 处理选项列表
        if (this.form.optionList) {
          this.form.optionList = this.form.optionList.map(opt => ({
            ...opt,
            isCorrect: opt.isCorrect === '1'
          }));
        } else {
          this.form.optionList = [];
        }
        // 处理题目配图
        if (this.form.questionImages) {
          try {
            const images = JSON.parse(this.form.questionImages);
            this.questionImageList = images.map(img => ({ url: img }));
          } catch (e) {
            this.questionImageList = [];
          }
        } else {
          this.questionImageList = [];
        }
        this.open = true;
        this.title = "修改试题";
      });
    },
    /** 查看按钮操作 */
    handleView(row) {
      getQuestion(row.questionId).then(response => {
        this.viewQuestion = response.data;
        this.viewOpen = true;
      });
    },
    /** 获取单选题/判断题答案显示 */
    getSingleChoiceAnswer(answer) {
      if (!answer || !this.viewQuestion || !this.viewQuestion.optionList) {
        return answer || '';
      }
      // 查找匹配的选项
      const option = this.viewQuestion.optionList.find(opt => opt.optionLabel === answer || opt.optionId === answer);
      if (option) {
        return option.optionLabel + '. ' + option.optionContent;
      }
      // 如果找不到，返回原始值
      return answer;
    },
    /** 获取多选题答案显示 */
    getMultiChoiceAnswer(answer) {
      if (!answer || !this.viewQuestion || !this.viewQuestion.optionList) {
        return [];
      }
      try {
        // 解析JSON数组
        const answerArray = JSON.parse(answer);
        if (!Array.isArray(answerArray)) {
          return [answer];
        }
        // 查找匹配的选项
        return answerArray.map(ans => {
          const option = this.viewQuestion.optionList.find(opt => opt.optionLabel === ans || opt.optionId === ans);
          if (option) {
            return option.optionLabel + '. ' + option.optionContent;
          }
          return ans;
        });
      } catch (e) {
        // 如果不是JSON，返回原始值
        return [answer];
      }
    },
    /** 题目类型改变 */
    handleTypeChange() {
      if (this.form.questionType === '3') {
        // 判断题：自动添加正确和错误选项
        this.form.optionList = [
          { optionLabel: 'A', optionContent: '正确', isCorrect: true },
          { optionLabel: 'B', optionContent: '错误', isCorrect: false }
        ];
      } else if (this.form.questionType === '4') {
        // 简答题：清空选项
        this.form.optionList = [];
      } else if (this.form.optionList.length === 0) {
        // 单选题或多选题：添加默认选项
        this.addOption();
      }
    },
    /** 添加选项 */
    addOption() {
      const labels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
      const nextLabel = labels[this.form.optionList.length] || String.fromCharCode(65 + this.form.optionList.length);
      this.form.optionList.push({
        optionLabel: nextLabel,
        optionContent: '',
        optionImage: null,
        isCorrect: false
      });
    },
    /** 删除选项 */
    removeOption(index) {
      this.form.optionList.splice(index, 1);
    },
    /** 题目配图上传成功 */
    handleQuestionImageSuccess(response) {
      if (response.code === 200) {
        const url = response.url;
        this.questionImageList.push({ url: url });
        this.updateQuestionImages();
      }
    },
    /** 题目配图移除 */
    handleQuestionImageRemove(file) {
      const index = this.questionImageList.findIndex(item => item.url === file.url);
      if (index > -1) {
        this.questionImageList.splice(index, 1);
        this.updateQuestionImages();
      }
    },
    /** 更新题目配图JSON */
    updateQuestionImages() {
      const images = this.questionImageList.map(item => item.url);
      this.form.questionImages = images.length > 0 ? JSON.stringify(images) : null;
    },
    /** 选项配图上传成功 */
    handleOptionImageSuccess(response, index) {
      if (response.code === 200) {
        this.form.optionList[index].optionImage = response.url;
      }
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          // 处理选项数据
          if (this.form.optionList && this.form.optionList.length > 0) {
            this.form.optionList = this.form.optionList.map(opt => ({
              ...opt,
              isCorrect: opt.isCorrect ? '1' : '0'
            }));
          }
          
          if (this.form.questionId != null) {
            updateQuestion(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addQuestion(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const questionIds = row.questionId || this.ids;
      this.$modal.confirm('是否确认删除试题编号为"' + questionIds + '"的数据项？').then(function() {
        return delQuestion(questionIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('exam/question/export', {
        ...this.queryParams
      }, `question_${new Date().getTime()}.xlsx`)
    },
    /** 导入按钮操作 */
    handleImport() {
      this.upload.title = "试题导入"
      this.upload.open = true
    },
    /** 下载模板操作 */
    importTemplate() {
      this.download('exam/import/importTemplate', {
        withDict: true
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
      if (!file || file.length === 0 || (!file[0].name.toLowerCase().endsWith('.xls') && !file[0].name.toLowerCase().endsWith('.xlsx'))) {
        this.$modal.msgError('请选择后缀为 "xls"或"xlsx" 的文件。')
        return
      }
      this.$refs.upload.submit()
    }
  }
};
</script>

<style lang="scss" scoped>
.option-item {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.view-item {
  margin-bottom: 20px;
  
  .label {
    font-weight: 600;
    color: #303133;
  }
}

.option-view {
  margin: 10px 0;
  padding: 10px;
  background: #f5f7fa;
  border-radius: 4px;
}
</style>

