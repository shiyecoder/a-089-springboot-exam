<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="章节名称" prop="chapterName">
        <el-input
          v-model="queryParams.chapterName"
          placeholder="请输入章节名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="岗位" prop="positionId">
        <el-select v-model="queryParams.positionId" placeholder="请选择岗位" clearable @change="handlePositionChange">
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
            v-for="level in levelList"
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
          v-hasPermi="['exam:chapter:add']"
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
          v-hasPermi="['exam:chapter:edit']"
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
          v-hasPermi="['exam:chapter:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="chapterList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="章节ID" align="center" prop="chapterId" width="80" />
      <el-table-column label="章节名称" align="center" prop="chapterName" :show-overflow-tooltip="true" min-width="200" />
      <el-table-column label="岗位" align="center" prop="positionName" width="100" />
      <el-table-column label="等级" align="center" prop="levelName" width="100" />
      <el-table-column label="显示顺序" align="center" prop="orderNum" width="100" />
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
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['exam:chapter:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['exam:chapter:remove']"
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

    <!-- 添加或修改章节对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="章节名称" prop="chapterName">
          <el-input v-model="form.chapterName" placeholder="请输入章节名称" />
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
        <el-form-item label="显示顺序" prop="orderNum">
          <el-input-number v-model="form.orderNum" :min="0" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listChapter, getChapter, delChapter, addChapter, updateChapter } from "@/api/exam/chapter"
import { listPositionAll } from "@/api/exam/position"
import { listLevelByPosition } from "@/api/exam/level"

export default {
  name: "ExamChapter",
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
      // 章节表格数据
      chapterList: [],
      // 岗位列表
      positionList: [],
      // 等级列表（查询用）
      levelList: [],
      // 等级列表（表单用）
      formLevelList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        chapterName: null,
        positionId: null,
        levelId: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        chapterName: [
          { required: true, message: "章节名称不能为空", trigger: "blur" }
        ],
        positionId: [
          { required: true, message: "岗位不能为空", trigger: "change" }
        ],
        levelId: [
          { required: true, message: "等级不能为空", trigger: "change" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.loadPositions();
  },
  methods: {
    /** 查询章节列表 */
    getList() {
      this.loading = true;
      listChapter(this.queryParams).then(response => {
        this.chapterList = response.rows;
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
        chapterId: null,
        chapterName: null,
        positionId: null,
        levelId: null,
        orderNum: 0,
        remark: null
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
    /** 查询时岗位变化 */
    handlePositionChange(positionId) {
      this.queryParams.levelId = null;
      if (positionId) {
        listLevelByPosition(positionId).then(response => {
          this.levelList = response.data || [];
        });
      } else {
        this.levelList = [];
      }
    },
    /** 表单中岗位变化 */
    handleFormPositionChange(positionId) {
      this.form.levelId = null;
      if (positionId) {
        listLevelByPosition(positionId).then(response => {
          this.formLevelList = response.data || [];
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
      this.ids = selection.map(item => item.chapterId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加章节";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const chapterId = row.chapterId || this.ids[0]
      getChapter(chapterId).then(response => {
        this.form = response.data;
        // 加载对应岗位的等级列表
        if (this.form.positionId) {
          this.handleFormPositionChange(this.form.positionId);
        }
        this.open = true;
        this.title = "修改章节";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.chapterId != null) {
            updateChapter(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addChapter(this.form).then(response => {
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
      const chapterIds = row.chapterId || this.ids;
      this.$modal.confirm('是否确认删除章节编号为"' + chapterIds + '"的数据项？').then(function() {
        return delChapter(chapterIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    }
  }
};
</script>



