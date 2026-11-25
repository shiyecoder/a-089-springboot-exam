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
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-delete"
          size="mini"
          @click="handleClear"
        >清空错题集</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="wrongQuestionList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="题目ID" align="center" prop="questionId" width="80" />
      <el-table-column label="题目内容" align="center" :show-overflow-tooltip="true" min-width="200">
        <template slot-scope="scope">
          <span v-if="scope.row.question">{{ scope.row.question.questionTitle }}</span>
          <span v-else>{{ scope.row.questionTitle }}</span>
        </template>
      </el-table-column>
      <el-table-column label="题目类型" align="center" width="100">
        <template slot-scope="scope">
          <el-tag v-if="getQuestionType(scope.row) === '1'" type="primary">单选题</el-tag>
          <el-tag v-else-if="getQuestionType(scope.row) === '2'" type="success">多选题</el-tag>
          <el-tag v-else-if="getQuestionType(scope.row) === '3'" type="warning">判断题</el-tag>
          <el-tag v-else-if="getQuestionType(scope.row) === '4'" type="info">简答题</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="岗位" align="center" width="100">
        <template slot-scope="scope">
          <span v-if="scope.row.question">{{ scope.row.question.positionName }}</span>
          <span v-else>{{ scope.row.position }}</span>
        </template>
      </el-table-column>
      <el-table-column label="等级" align="center" width="100">
        <template slot-scope="scope">
          <span v-if="scope.row.question">{{ scope.row.question.levelName }}</span>
          <span v-else>{{ scope.row.level }}</span>
        </template>
      </el-table-column>
      <el-table-column label="错误次数" align="center" prop="wrongCount" width="100" />
      <el-table-column label="添加时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="150">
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
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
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

    <!-- 查看错题对话框 -->
    <el-dialog title="查看错题" :visible.sync="viewOpen" width="800px" append-to-body>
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
          <div>{{ viewQuestion.answer }}</div>
        </div>
        <div class="view-item" v-if="viewQuestion.analysis">
          <span class="label">解析：</span>
          <div v-html="viewQuestion.analysis"></div>
        </div>
        <div class="view-item">
          <span class="label">错误次数：</span>
          <span>{{ viewQuestion.wrongCount }}次</span>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listWrongQuestion, listMyWrongQuestion, delWrongQuestion, delMyWrongQuestion, clearWrongQuestion } from "@/api/exam/wrongQuestion"
import { getQuestion } from "@/api/exam/question"

export default {
  name: "WrongQuestion",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 错题集表格数据
      wrongQuestionList: [],
      // 是否显示查看弹出层
      viewOpen: false,
      // 查看的题目
      viewQuestion: null,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        questionTitle: null,
        questionType: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询错题集列表 */
    getList() {
      this.loading = true;
      // 根据角色选择接口：学生使用myList，管理员使用list
      const roles = this.$store.getters.roles || [];
      const isStudent = roles.includes('student');
      const apiCall = isStudent ? listMyWrongQuestion : listWrongQuestion;
      
      apiCall(this.queryParams).then(response => {
        // myList返回的是AjaxResult格式：{code, msg, data: [...]}
        // list返回的是TableDataInfo格式：{code, msg, rows: [...], total: ...}
        if (isStudent) {
          // 学生端：response.data 是数组
          this.wrongQuestionList = response.data || [];
          this.total = (response.data || []).length;
        } else {
          // 管理员端：response.rows 是数组，response.total 是总数
          this.wrongQuestionList = response.rows || [];
          this.total = response.total || 0;
        }
        this.loading = false;
      }).catch(() => {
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
      this.ids = selection.map(item => item.id)
      this.multiple = !selection.length
    },
    /** 获取题目类型 */
    getQuestionType(row) {
      if (row.question) {
        return row.question.questionType;
      }
      return row.questionType;
    },
    /** 查看按钮操作 */
    handleView(row) {
      // 如果已经有question对象，直接使用；否则通过API获取
      if (row.question) {
        this.viewQuestion = {
          ...row.question,
          wrongCount: row.wrongCount
        };
        this.viewOpen = true;
      } else {
        getQuestion(row.questionId).then(response => {
          this.viewQuestion = {
            ...response.data,
            wrongCount: row.wrongCount
          };
          this.viewOpen = true;
        });
      }
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const wrongIds = row ? [row.id] : this.ids;
      this.$modal.confirm('是否确认删除选中的错题？').then(() => {
        // 根据角色选择接口：学生使用delMyWrongQuestion，管理员使用delWrongQuestion
        const roles = this.$store.getters.roles || [];
        const isStudent = roles.includes('student');
        
        if (isStudent) {
          // 学生只能删除自己的错题，逐个删除
          const promises = wrongIds.map(id => delMyWrongQuestion(id));
          return Promise.all(promises);
        } else {
          // 管理员批量删除
          return delWrongQuestion(wrongIds.join(','));
        }
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 清空错题集 */
    handleClear() {
      this.$modal.confirm('确定要清空所有错题吗？此操作不可恢复！').then(() => {
        return clearWrongQuestion();
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("清空成功");
      }).catch(() => {});
    }
  }
};
</script>

<style lang="scss" scoped>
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


