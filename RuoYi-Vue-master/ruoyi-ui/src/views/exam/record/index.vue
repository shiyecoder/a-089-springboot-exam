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
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="状态" clearable>
          <el-option label="未开始" value="0" />
          <el-option label="答题中" value="1" />
          <el-option label="已提交" value="2" />
          <el-option label="已批阅" value="3" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="recordList">
      <el-table-column label="考试记录ID" align="center" prop="recordId" width="120" />
      <el-table-column label="试卷名称" align="center" prop="paperName" :show-overflow-tooltip="true" min-width="200" />
      <el-table-column label="岗位" align="center" prop="position" width="100" />
      <el-table-column label="等级" align="center" prop="level" width="100" />
      <el-table-column label="总分" align="center" prop="totalScore" width="80" />
      <el-table-column label="得分" align="center" prop="finalScore" width="80">
        <template slot-scope="scope">
          <span v-if="scope.row.status === '3'">
            <span :style="{ color: scope.row.finalScore >= (scope.row.totalScore * 0.6) ? '#67C23A' : '#F56C6C' }">
              {{ scope.row.finalScore || 0 }}
            </span>
          </span>
          <span v-else-if="scope.row.status === '2'">
            <span style="color: #909399;">
              {{ scope.row.theoryScore || 0 }}（理论题）
            </span>
          </span>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="是否及格" align="center" prop="isPassed" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === '3' && scope.row.isPassed === '1'" type="success">及格</el-tag>
          <el-tag v-else-if="scope.row.status === '3' && scope.row.isPassed === '0'" type="danger">不及格</el-tag>
          <el-tag v-else-if="scope.row.status === '2'" type="info">待批阅</el-tag>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === '0'" type="info">未开始</el-tag>
          <el-tag v-else-if="scope.row.status === '1'" type="warning">答题中</el-tag>
          <el-tag v-else-if="scope.row.status === '2'" type="info">已提交</el-tag>
          <el-tag v-else-if="scope.row.status === '3'" type="success">已批阅</el-tag>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="startTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="提交时间" align="center" prop="submitTime" width="180">
        <template slot-scope="scope">
          <span v-if="scope.row.submitTime">{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{i}:{s}') }}</span>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template slot-scope="scope">
          <el-button
            v-if="scope.row.status === '1'"
            size="mini"
            type="primary"
            @click="handleContinue(scope.row)"
          >继续考试</el-button>
          <el-button
            v-else-if="scope.row.status === '2' || scope.row.status === '3'"
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleView(scope.row)"
          >查看结果</el-button>
          <span v-else>-</span>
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
  </div>
</template>

<script>
import { listRecord } from "@/api/exam/record"

export default {
  name: "ExamRecord",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 考试记录表格数据
      recordList: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        paperName: null,
        status: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询考试记录列表 */
    getList() {
      this.loading = true;
      listRecord(this.queryParams).then(response => {
        this.recordList = response.rows;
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
    /** 继续考试 */
    handleContinue(row) {
      this.$router.push({ path: "/exam/online/" + row.paperId })
    },
    /** 查看结果 */
    handleView(row) {
      this.$router.push({ path: "/exam/result/" + row.recordId })
    }
  }
};
</script>








