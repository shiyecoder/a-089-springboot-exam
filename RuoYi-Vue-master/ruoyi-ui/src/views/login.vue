<template>
  <div class="login-container">
    <!-- 左侧展示区域 -->
    <div class="login-left">
      <div class="left-content">
        <div class="logo-section">
          <img src="@/assets/logo/logo.png" alt="系统Logo" class="system-logo" />
          <h1 class="system-title">KS烟草在线考试系统</h1>
          <p class="system-subtitle">Tobacco Bureau Online Examination System</p>
        </div>
        <div class="feature-list">
          <div class="feature-item">
            <i class="el-icon-document-checked"></i>
            <span>专业考试管理</span>
          </div>
          <div class="feature-item">
            <i class="el-icon-user-solid"></i>
            <span>安全可靠认证</span>
          </div>
          <div class="feature-item">
            <i class="el-icon-data-analysis"></i>
            <span>智能数据分析</span>
          </div>
        </div>
      </div>
      <div class="left-decoration">
        <div class="decoration-circle circle-1"></div>
        <div class="decoration-circle circle-2"></div>
        <div class="decoration-circle circle-3"></div>
      </div>
    </div>

    <!-- 右侧登录表单区域 -->
    <div class="login-right">
      <div class="login-form-wrapper">
        <div class="form-header">
          <h2 class="welcome-title">欢迎登录</h2>
          <p class="welcome-subtitle">请输入您的账号信息以继续</p>
        </div>
        
        <el-form 
          ref="loginForm" 
          :model="loginForm" 
          :rules="loginRules" 
          class="login-form"
          label-position="top"
        >
          <el-form-item prop="username" label="账号">
            <el-input
              v-model="loginForm.username"
              type="text"
              auto-complete="off"
              placeholder="请输入账号"
              size="large"
              prefix-icon="el-icon-user"
              class="custom-input"
            />
          </el-form-item>
          
          <el-form-item prop="password" label="密码">
            <el-input
              v-model="loginForm.password"
              type="password"
              auto-complete="off"
              placeholder="请输入密码"
              size="large"
              prefix-icon="el-icon-lock"
              show-password
              class="custom-input"
              @keyup.enter.native="handleLogin"
            />
          </el-form-item>
          
          <el-form-item prop="code" v-if="captchaEnabled" label="验证码">
            <div class="code-wrapper">
              <el-input
                v-model="loginForm.code"
                auto-complete="off"
                placeholder="请输入验证码"
                size="large"
                prefix-icon="el-icon-picture"
                class="custom-input code-input"
                @keyup.enter.native="handleLogin"
              />
              <div class="login-code" @click="getCode">
                <img :src="codeUrl" class="login-code-img" alt="验证码"/>
                <span class="code-refresh">点击刷新</span>
              </div>
            </div>
          </el-form-item>
          
          <div class="form-options">
            <el-checkbox v-model="loginForm.rememberMe" class="remember-me">
              记住密码
            </el-checkbox>
            <a href="#" class="forgot-password" v-if="false">忘记密码？</a>
          </div>
          
          <el-form-item class="login-button-wrapper">
            <el-button
              :loading="loading"
              type="primary"
              size="large"
              class="login-button"
              @click.native.prevent="handleLogin"
            >
              <span v-if="!loading">登 录</span>
              <span v-else>登 录 中...</span>
            </el-button>
          </el-form-item>
        </el-form>
        
        <div class="form-footer" v-if="register">
          <span>还没有账号？</span>
          <router-link class="register-link" :to="'/register'">立即注册</router-link>
        </div>
      </div>
    </div>

    <!-- 底部版权信息 -->
    <div class="el-login-footer">
      <span>{{ footerContent }}</span>
    </div>
  </div>
</template>

<script>
import { getCodeImg } from "@/api/login"
import Cookies from "js-cookie"
import { encrypt, decrypt } from '@/utils/jsencrypt'
import defaultSettings from '@/settings'

export default {
  name: "Login",
  data() {
    return {
      title: process.env.VUE_APP_TITLE,
      footerContent: defaultSettings.footerContent,
      codeUrl: "",
      loginForm: {
        username: "admin",
        password: "admin123",
        rememberMe: false,
        code: "",
        uuid: ""
      },
      loginRules: {
        username: [
          { required: true, trigger: "blur", message: "请输入您的账号" }
        ],
        password: [
          { required: true, trigger: "blur", message: "请输入您的密码" }
        ],
        code: [{ required: true, trigger: "change", message: "请输入验证码" }]
      },
      loading: false,
      // 验证码开关
      captchaEnabled: true,
      // 注册开关
      register: false,
      redirect: undefined
    }
  },
  watch: {
    $route: {
      handler: function(route) {
        this.redirect = route.query && route.query.redirect
      },
      immediate: true
    }
  },
  created() {
    this.getCode()
    this.getCookie()
  },
  methods: {
    getCode() {
      getCodeImg().then(res => {
        this.captchaEnabled = res.captchaEnabled === undefined ? true : res.captchaEnabled
        if (this.captchaEnabled) {
          this.codeUrl = "data:image/gif;base64," + res.img
          this.loginForm.uuid = res.uuid
        }
      })
    },
    getCookie() {
      const username = Cookies.get("username")
      const password = Cookies.get("password")
      const rememberMe = Cookies.get('rememberMe')
      this.loginForm = {
        username: username === undefined ? this.loginForm.username : username,
        password: password === undefined ? this.loginForm.password : decrypt(password),
        rememberMe: rememberMe === undefined ? false : Boolean(rememberMe)
      }
    },
    handleLogin() {
      this.$refs.loginForm.validate(valid => {
        if (valid) {
          this.loading = true
          if (this.loginForm.rememberMe) {
            Cookies.set("username", this.loginForm.username, { expires: 30 })
            Cookies.set("password", encrypt(this.loginForm.password), { expires: 30 })
            Cookies.set('rememberMe', this.loginForm.rememberMe, { expires: 30 })
          } else {
            Cookies.remove("username")
            Cookies.remove("password")
            Cookies.remove('rememberMe')
          }
          this.$store.dispatch("Login", this.loginForm).then(() => {
            this.$router.push({ path: this.redirect || "/" }).catch(()=>{})
          }).catch(() => {
            this.loading = false
            if (this.captchaEnabled) {
              this.getCode()
            }
          })
        }
      })
    }
  }
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
.login-container {
  display: flex;
  height: 100vh;
  width: 100%;
  overflow: hidden;
  position: relative;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

/* 左侧展示区域 */
.login-left {
  flex: 1;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #1e3c72 100%);
  overflow: hidden;
  min-width: 500px;
  
  .left-content {
    position: relative;
    z-index: 2;
    text-align: center;
    padding: 40px;
    color: #ffffff;
    
    .logo-section {
      margin-bottom: 60px;
      
      .system-logo {
        width: 120px;
        height: 120px;
        margin-bottom: 30px;
        filter: drop-shadow(0 4px 12px rgba(0, 0, 0, 0.2));
        animation: logoFloat 3s ease-in-out infinite;
      }
      
      .system-title {
        font-size: 36px;
        font-weight: 600;
        margin: 0 0 15px 0;
        letter-spacing: 2px;
        text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        color: #ffffff;
      }
      
      .system-subtitle {
        font-size: 16px;
        opacity: 0.9;
        letter-spacing: 1px;
        font-weight: 300;
        margin: 0;
      }
    }
    
    .feature-list {
      .feature-item {
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 25px 0;
        font-size: 18px;
        opacity: 0.95;
        
        i {
          font-size: 24px;
          margin-right: 15px;
          color: #ffd700;
        }
        
        span {
          font-weight: 400;
        }
      }
    }
  }
  
  .left-decoration {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    z-index: 1;
    overflow: hidden;
    
    .decoration-circle {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.1);
      animation: float 20s infinite ease-in-out;
      
      &.circle-1 {
        width: 300px;
        height: 300px;
        top: -100px;
        left: -100px;
        animation-delay: 0s;
      }
      
      &.circle-2 {
        width: 200px;
        height: 200px;
        bottom: -50px;
        right: -50px;
        animation-delay: 5s;
      }
      
      &.circle-3 {
        width: 150px;
        height: 150px;
        top: 50%;
        right: 10%;
        animation-delay: 10s;
      }
    }
  }
}

/* 右侧登录表单区域 */
.login-right {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f5f7fa;
  position: relative;
  min-width: 500px;
  
  .login-form-wrapper {
    width: 100%;
    max-width: 480px;
    padding: 50px 60px;
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
    margin: 0 40px;
    
    .form-header {
      text-align: center;
      margin-bottom: 40px;
      
      .welcome-title {
        font-size: 28px;
        font-weight: 600;
        color: #1e3c72;
        margin: 0 0 10px 0;
        letter-spacing: 1px;
      }
      
      .welcome-subtitle {
        font-size: 14px;
        color: #909399;
        margin: 0;
      }
    }
    
    .login-form {
      .el-form-item {
        margin-bottom: 24px;
        
        ::v-deep .el-form-item__label {
          color: #303133;
          font-weight: 500;
          font-size: 14px;
          padding-bottom: 8px;
        }
        
        .custom-input {
          ::v-deep .el-input__inner {
            height: 48px;
            line-height: 48px;
            border-radius: 6px;
            border: 1px solid #dcdfe6;
            transition: all 0.3s;
            padding-left: 45px;
            
            &:focus {
              border-color: #1e3c72;
              box-shadow: 0 0 0 2px rgba(30, 60, 114, 0.1);
            }
          }
          
          ::v-deep .el-input__prefix {
            left: 15px;
            .el-input__icon {
              color: #909399;
              font-size: 18px;
              line-height: 48px;
            }
          }
        }
        
        .code-wrapper {
          display: flex;
          gap: 12px;
          align-items: flex-start;
          
          .code-input {
            flex: 1;
          }
          
          .login-code {
            width: 140px;
            height: 48px;
            border: 1px solid #dcdfe6;
            border-radius: 6px;
            overflow: hidden;
            cursor: pointer;
            position: relative;
            transition: all 0.3s;
            background: #f5f7fa;
            
            &:hover {
              border-color: #1e3c72;
              box-shadow: 0 0 0 2px rgba(30, 60, 114, 0.1);
              
              .code-refresh {
                opacity: 1;
              }
            }
            
            .login-code-img {
              width: 100%;
              height: 100%;
              object-fit: cover;
              display: block;
            }
            
            .code-refresh {
              position: absolute;
              bottom: 0;
              left: 0;
              right: 0;
              background: rgba(0, 0, 0, 0.6);
              color: #fff;
              font-size: 11px;
              text-align: center;
              padding: 2px 0;
              opacity: 0;
              transition: opacity 0.3s;
            }
          }
        }
      }
      
      .form-options {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        
        .remember-me {
          ::v-deep .el-checkbox__label {
            color: #606266;
            font-size: 14px;
          }
          
          ::v-deep .el-checkbox__input.is-checked .el-checkbox__inner {
            background-color: #1e3c72;
            border-color: #1e3c72;
          }
        }
        
        .forgot-password {
          color: #1e3c72;
          font-size: 14px;
          text-decoration: none;
          transition: color 0.3s;
          
          &:hover {
            color: #2a5298;
          }
        }
      }
      
      .login-button-wrapper {
        margin-bottom: 0;
        margin-top: 10px;
        
        .login-button {
          width: 100%;
          height: 48px;
          font-size: 16px;
          font-weight: 500;
          letter-spacing: 2px;
          background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
          border: none;
          border-radius: 6px;
          transition: all 0.3s;
          box-shadow: 0 4px 12px rgba(30, 60, 114, 0.3);
          
          &:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(30, 60, 114, 0.4);
          }
          
          &:active {
            transform: translateY(0);
          }
          
          ::v-deep span {
            color: #ffffff;
          }
        }
      }
    }
    
    .form-footer {
      text-align: center;
      margin-top: 30px;
      font-size: 14px;
      color: #909399;
      
      .register-link {
        color: #1e3c72;
        text-decoration: none;
        font-weight: 500;
        margin-left: 5px;
        transition: color 0.3s;
        
        &:hover {
          color: #2a5298;
        }
      }
    }
  }
}

/* 底部版权信息 */
.el-login-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 50px;
  line-height: 50px;
  text-align: center;
  background: rgba(0, 0, 0, 0.3);
  color: #ffffff;
  font-size: 13px;
  letter-spacing: 1px;
  z-index: 100;
  backdrop-filter: blur(10px);
}

/* 动画效果 */
@keyframes logoFloat {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-10px);
  }
}

@keyframes float {
  0%, 100% {
    transform: translate(0, 0) rotate(0deg);
  }
  33% {
    transform: translate(30px, -30px) rotate(120deg);
  }
  66% {
    transform: translate(-20px, 20px) rotate(240deg);
  }
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .login-container {
    flex-direction: column;
  }
  
  .login-left {
    min-width: 100%;
    min-height: 300px;
    
    .left-content {
      padding: 20px;
      
      .logo-section {
        margin-bottom: 30px;
        
        .system-title {
          font-size: 28px;
        }
        
        .system-subtitle {
          font-size: 14px;
        }
      }
      
      .feature-list {
        display: none;
      }
    }
  }
  
  .login-right {
    min-width: 100%;
    flex: 1;
    
    .login-form-wrapper {
      margin: 20px;
      padding: 40px 30px;
    }
  }
}

@media (max-width: 768px) {
  .login-right {
    .login-form-wrapper {
      padding: 30px 20px;
      
      .form-header {
        .welcome-title {
          font-size: 24px;
        }
      }
    }
  }
}
</style>
