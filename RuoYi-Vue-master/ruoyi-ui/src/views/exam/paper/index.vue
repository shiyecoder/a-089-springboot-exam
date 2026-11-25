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
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="状态" clearable>
          <el-option label="草稿" value="0" />
          <el-option label="已发布" value="1" />
          <el-option label="已结束" value="2" />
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
          v-hasPermi="['exam:paper:add']"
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
          v-hasPermi="['exam:paper:edit']"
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
          v-hasPermi="['exam:paper:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="paperList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="试卷ID" align="center" prop="paperId" width="80" />
      <el-table-column label="试卷名称" align="center" prop="paperName" :show-overflow-tooltip="true" min-width="200" />
      <el-table-column label="岗位" align="center" prop="position" width="100" />
      <el-table-column label="等级" align="center" prop="level" width="100" />
      <el-table-column label="总分" align="center" prop="totalScore" width="80" />
      <el-table-column label="时长(分钟)" align="center" prop="duration" width="100" />
      <el-table-column label="题目数量" align="center" prop="questionCount" width="100" />
      <el-table-column label="访问权限" align="center" prop="accessType" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.accessType === '1'" type="success">公开</el-tag>
          <el-tag v-else-if="scope.row.accessType === '2'" type="warning">密码</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === '0'" type="info">草稿</el-tag>
          <el-tag v-else-if="scope.row.status === '1'" type="success">已发布</el-tag>
          <el-tag v-else-if="scope.row.status === '2'" type="danger">已结束</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="250">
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
            v-hasPermi="['exam:paper:edit']"
          >修改</el-button>
          <el-button
            v-if="scope.row.status === '0'"
            size="mini"
            type="text"
            icon="el-icon-check"
            @click="handlePublish(scope.row)"
            v-hasPermi="['exam:paper:edit']"
          >发布</el-button>
          <el-button
            v-if="scope.row.status === '1'"
            size="mini"
            type="text"
            icon="el-icon-close"
            @click="handleUnpublish(scope.row)"
            v-hasPermi="['exam:paper:edit']"
          >取消发布</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['exam:paper:remove']"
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

    <!-- 添加或修改试卷对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="试卷名称" prop="paperName">
          <el-input v-model="form.paperName" placeholder="请输入试卷名称" />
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
        <el-form-item label="考试时长(分钟)" prop="duration">
          <el-input-number v-model="form.duration" :min="1" />
        </el-form-item>
        <el-form-item label="访问权限" prop="accessType">
          <el-radio-group v-model="form.accessType" @change="handleAccessTypeChange">
            <el-radio label="1">公开</el-radio>
            <el-radio label="2">密码</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item v-if="form.accessType === '2'" label="访问密码" prop="accessPassword">
          <el-input v-model="form.accessPassword" placeholder="请输入访问密码" />
        </el-form-item>
        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker
            v-model="form.startTime"
            type="datetime"
            placeholder="选择开始时间"
            value-format="yyyy-MM-dd HH:mm:ss"
          />
        </el-form-item>
        <el-form-item label="结束时间" prop="endTime">
          <el-date-picker
            v-model="form.endTime"
            type="datetime"
            placeholder="选择结束时间"
            value-format="yyyy-MM-dd HH:mm:ss"
          />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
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
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 查看试卷对话框 -->
    <el-dialog title="查看试卷" :visible.sync="viewOpen" width="900px" append-to-body>
      <div v-if="viewPaper">
        <el-descriptions :column="2" border>
          <el-descriptions-item label="试卷名称">{{ viewPaper.paperName }}</el-descriptions-item>
          <el-descriptions-item label="岗位">{{ viewPaper.position }}</el-descriptions-item>
          <el-descriptions-item label="等级">{{ viewPaper.level }}</el-descriptions-item>
          <el-descriptions-item label="总分">{{ viewPaper.totalScore }}分</el-descriptions-item>
          <el-descriptions-item label="考试时长">{{ viewPaper.duration }}分钟</el-descriptions-item>
          <el-descriptions-item label="题目数量">{{ viewPaper.questionCount }}题</el-descriptions-item>
          <el-descriptions-item label="访问权限">
            <el-tag v-if="viewPaper.accessType === '1'" type="success">公开</el-tag>
            <el-tag v-else-if="viewPaper.accessType === '2'" type="warning">密码</el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="状态">
            <el-tag v-if="viewPaper.status === '0'" type="info">草稿</el-tag>
            <el-tag v-else-if="viewPaper.status === '1'" type="success">已发布</el-tag>
            <el-tag v-else-if="viewPaper.status === '2'" type="danger">已结束</el-tag>
          </el-descriptions-item>
        </el-descriptions>
        
        <div style="margin-top: 20px;">
          <h4>题目列表</h4>
          <el-table :data="viewPaper.questionList" border>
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
            <el-table-column label="分值" prop="score" width="80" />
          </el-table>
        </div>
      </div>
    </el-dialog>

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
  </div>
</template>

<script>
import { listPaper, getPaper, delPaper, addPaper, updatePaper, publishPaper, unpublishPaper } from "@/api/exam/paper"
import { listQuestion } from "@/api/exam/question"
import { listPositionAll } from "@/api/exam/position"
import { listLevelByPosition } from "@/api/exam/level"

export default {
  name: "ExamPaper",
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
      // 试卷表格数据
      paperList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 是否显示查看弹出层
      viewOpen: false,
      // 查看的试卷
      viewPaper: null,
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
      },
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        paperName: null,
        position: null,
        level: null,
        status: null
      },
      // 岗位列表
      positionList: [],
      // 等级列表（表单用）
      formLevelList: [],
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        paperName: [
          { required: true, message: "试卷名称不能为空", trigger: "blur" }
        ],
        positionId: [
          { required: true, message: "岗位不能为空", trigger: "change" }
        ],
        levelId: [
          { required: true, message: "等级不能为空", trigger: "change" }
        ],
        duration: [
          { required: true, message: "考试时长不能为空", trigger: "blur" }
        ],
        accessType: [
          { required: true, message: "访问权限不能为空", trigger: "change" }
        ],
        accessPassword: [
          { required: true, message: "访问密码不能为空", trigger: "blur", validator: (rule, value, callback) => {
            if (this.form.accessType === '2' && !value) {
              callback(new Error('密码访问时，访问密码不能为空'));
            } else {
              callback();
            }
          }}
        ],
        startTime: [
          { required: true, message: "开始时间不能为空", trigger: "change" }
        ],
        endTime: [
          { required: true, message: "结束时间不能为空", trigger: "change" },
          { validator: (rule, value, callback) => {
            if (!value) {
              callback(new Error('结束时间不能为空'));
            } else if (this.form.startTime && value <= this.form.startTime) {
              callback(new Error('结束时间必须晚于开始时间'));
            } else {
              callback();
            }
          }, trigger: "change" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.loadPositions();
  },
  methods: {
    /** 查询试卷列表 */
    getList() {
      this.loading = true;
      listPaper(this.queryParams).then(response => {
        this.paperList = response.rows;
        this.total = response.total;
        this.loading = false;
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
        paperId: null,
        paperName: null,
        positionId: null,
        levelId: null,
        duration: 60,
        accessType: "1",
        accessPassword: null,
        startTime: null,
        endTime: null,
        status: "0",
        remark: null,
        questionList: []
      };
      this.formLevelList = [];
      this.resetForm("form");
    },
    /** 加载岗位列表 */
    loadPositions() {
      listPositionAll().then(response => {
        this.positionList = response.data || [];
      });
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
      this.ids = selection.map(item => item.paperId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加试卷";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const paperId = row.paperId || this.ids[0]
      getPaper(paperId).then(response => {
        this.form = response.data;
        // 加载对应岗位的等级列表，并保留当前的levelId
        if (this.form.positionId) {
          this.handleFormPositionChange(this.form.positionId, true);
        }
        this.open = true;
        this.title = "修改试卷";
      });
    },
    /** 查看按钮操作 */
    handleView(row) {
      getPaper(row.paperId).then(response => {
        this.viewPaper = response.data;
        this.viewOpen = true;
      });
    },
    /** 访问权限改变 */
    handleAccessTypeChange() {
      if (this.form.accessType === '1') {
        this.form.accessPassword = null;
      }
    },
    /** 发布试卷 */
    handlePublish(row) {
      this.$modal.confirm('确定要发布试卷"' + row.paperName + '"吗？').then(() => {
        return publishPaper(row.paperId);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("发布成功");
      }).catch(() => {});
    },
    /** 取消发布试卷 */
    handleUnpublish(row) {
      this.$modal.confirm('确定要取消发布试卷"' + row.paperName + '"吗？').then(() => {
        return unpublishPaper(row.paperId);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("取消发布成功");
      }).catch(() => {});
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          // 验证是否选择了题目
          if (!this.form.questionList || this.form.questionList.length === 0) {
            this.$modal.msgWarning("请至少选择一道题目");
            return;
          }
          
          // 更新总分
          this.updateTotalScore();
          
          if (this.form.paperId != null) {
            updatePaper(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addPaper(this.form).then(response => {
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
      const paperIds = row.paperId || this.ids;
      this.$modal.confirm('是否确认删除试卷编号为"' + paperIds + '"的数据项？').then(function() {
        return delPaper(paperIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 选择题目 */
    handleSelectQuestions() {
      // 如果已设置岗位和等级，自动填充到查询条件
      if (this.form.position) {
        this.questionQueryParams.position = this.form.position;
      }
      if (this.form.level) {
        this.questionQueryParams.level = this.form.level;
      }
      this.questionSelectOpen = true;
      this.getQuestionList();
    },
    /** 查询题目列表 */
    getQuestionList() {
      this.questionLoading = true;
      listQuestion(this.questionQueryParams).then(response => {
        this.questionSelectList = response.rows;
        this.questionTotal = response.total;
        this.questionLoading = false;
      });
    },
    /** 题目搜索按钮操作 */
    handleQuestionQuery() {
      this.questionQueryParams.pageNum = 1;
      this.getQuestionList();
    },
    /** 题目重置按钮操作 */
    resetQuestionQuery() {
      this.resetForm("questionQueryForm");
      this.handleQuestionQuery();
    },
    // 题目多选框选中数据
    handleQuestionSelectionChange(selection) {
      this.selectedQuestions = selection;
    },
    /** 确认选择题目 */
    confirmSelectQuestions() {
      if (this.selectedQuestions.length === 0) {
        this.$modal.msgWarning("请至少选择一道题目");
        return;
      }
      
      // 合并已选题目（避免重复）
      const existingIds = (this.form.questionList || []).map(q => q.questionId);
      const newQuestions = this.selectedQuestions.filter(q => !existingIds.includes(q.questionId));
      
      if (this.form.questionList) {
        this.form.questionList = this.form.questionList.concat(newQuestions);
      } else {
        this.form.questionList = newQuestions;
      }
      
      this.updateTotalScore();
      this.questionSelectOpen = false;
      this.selectedQuestions = [];
    },
    /** 移除题目 */
    removeQuestion(index) {
      this.form.questionList.splice(index, 1);
      this.updateTotalScore();
    },
    /** 计算总分 */
    calculateTotalScore() {
      if (!this.form.questionList || this.form.questionList.length === 0) {
        return 0;
      }
      return this.form.questionList.reduce((sum, q) => sum + (parseFloat(q.score) || 0), 0).toFixed(1);
    },
    /** 更新总分 */
    updateTotalScore() {
      this.form.totalScore = parseFloat(this.calculateTotalScore());
    }
  }
};
</script>

