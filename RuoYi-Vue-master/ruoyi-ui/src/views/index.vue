<template>
  <div class="app-container">
    <!-- 根据角色动态显示不同的首页内容 -->
    <student-dashboard v-if="isStudent"></student-dashboard>
    <admin-dashboard v-else></admin-dashboard>
  </div>
</template>

<script>
import StudentDashboard from '@/views/dashboard/student'
import AdminDashboard from '@/views/dashboard/admin'

export default {
  name: "Index",
  components: {
    StudentDashboard,
    AdminDashboard
  },
  computed: {
    isStudent() {
      const roles = this.$store.getters.roles || []
      return roles.includes('student')
    }
  }
}
</script>

<style scoped lang="scss">
.app-container {
  padding: 20px;
}
</style>
