<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="shiro" uri="http://shiro.apache.org/tags" %>
<c:set var="contextPath" value="<%=request.getContextPath()%>"></c:set>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="utf-8" />
		<title>大河兼职系统首页</title>
	    <link rel="stylesheet" href="${contextPath}/static/css/index.css" />
	    <link rel="stylesheet" href="${contextPath}/static/css/www/footer.css" />
		<link rel="stylesheet" href="${contextPath}/static/css/bootstrap.css">
		<link rel="icon" href="${contextPath}/static/img/icon.ico" type="image/x-icon"/>
		<script type="text/javascript" src="${contextPath}/static/js/jquery-1.11.3.js" ></script>
		<script type="text/javascript" src="${contextPath}/static/js/bootstrap.min.js" ></script>
		<script type="text/javascript" src="${contextPath}/static/js/sweerAlert2.79.js" ></script>
	</head>
	<body style="text-align:center;background: radial-gradient(white,rgb(173, 216, 250));">
		<!--头部导航条-->
		<nav class="navbar navbar-default">
		  <div class="container-fluid">
		    <div class="navbar-header">
		     <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1" aria-expanded="false">
		        <span class="sr-only">Toggle navigation</span>
		        <span class="icon-bar"></span>
		        <span class="icon-bar"></span>
		        <span class="icon-bar"></span>
		      </button>
		    <img src="${contextPath}/static/img/logo.png" width="100" height="50"/>
		    </div>
		
		    <div class="collapse navbar-collapse" id="bs-example-navbar-collapse-1">
		      <ul class="nav navbar-nav">
		        <li class="active"><a href="/index1">首页<span class="sr-only">(current)</span></a></li>
				  <li class="dropdown">
					  <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">兼职选择<span class="caret"></span></a>
					  <ul class="dropdown-menu">
						  <li><a href="/school/">校园兼职</a></li>
						  <li><a href="/position">社会兼职</a></li>
					  </ul>
				  </li>
		         <li><a href="/question">问答管理</a></li>
		        <li class="dropdown">
		          <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">个人中心<span class="caret"></span></a>
		          <ul class="dropdown-menu">
					  <li><a href="/resume">简历管理</a></li>
					  <li><a href="/collection">兼职收藏</a></li>
					  <li><a href="/apply">兼职申请进度</a></li></li>
		          </ul>
		        </li>
		      </ul>



				<shiro:notAuthenticated>
					<ul class="nav navbar-nav navbar-right">
						<li><a href="/login1">登录</a></li>
						<li><a href="/register">注册</a></li>
					</ul>
				</shiro:notAuthenticated>

				<shiro:authenticated>
					<ul class="nav navbar-nav navbar-right">
						<shiro:hasRole name="admin">
							<li><a href="/admin/">后台管理</a></li>
						</shiro:hasRole>
						<li><a href="javascript:void(0);">${username}</a></li>
						<li><a href="/logout">退出</a></li>
					</ul>
				</shiro:authenticated>
		    </div>
		  </div>
        </nav>
        
        <!--广告图和搜索框-->
        <div id="ad">
        	<div class="text">大河招聘<br>实现你的高薪梦想</div>

            <!--搜索框-->
            <div class="search">
                <div class="image-container-2">
                   <img src="../../../static/img/small_logo.png" alt="logo" style="height: 200px;">
                </div>
                <div class="input-group">
                    <input type="text" id="keyWord" class="form-control" placeholder="请选择相应的类型再输入关键词" style="width:
                    300px;height: 50px;"/>
                    <span class="input-group-btn">
                      <button  class="btn btn-danger glyphicon glyphicon-search" type="button" style="width: 50px;height: 50px;"></button>
                    </span>
                </div>
                <div class="choose">
                    <ul>
                        <li><input type="radio" name="r1" value="2" checked>&nbsp;校园兼职</li>
                        <li><input type="radio" name="r1" value="1">&nbsp;社会兼职</li>
                    </ul>
                </div>
           </div>
        </div>

        <!--中心内容-->
        <div id="container">
        	<div class="imgBox">
                <img class="img-slide" src="../../../static/img/slide1.png" alt="1">
                <img class="img-slide" src="../../../static/img/slide2.png" alt="2">
                <img class="img-slide" src="../../../static/img/slide3.png" alt="3">
                <button id="prevBtn">←</button>
                <button id="nextBtn">→</button>
            </div>

            <c:if test="${not empty username}">
                <div class="login-success">
                    <div class="top-section">
                        <img class="profile-image" src="../../../static/img/1.jpg" alt="head">
                        <div class="greeting">Hi，${username}！</div>
                    </div>
                    <div class="bottom-section">
                        <a id="a1" href="/collection">兼职收藏</a>
                        <a id="a2" href="/resume">简历管理</a>
                    </div>
                </div>
                <script>
                    $(document).ready(function() {
                        // 隐藏登录表单
                        $(".login-text").hide();
                        $(".login-form").hide();
                        $(".register-link").hide();
                    });
                </script>
            </c:if>
            <div class="login ${not empty username ? 'hidden' : ''}">
            <form method="post" action="/loginCheck" class="login-form">
                <div class="login-text">登录/注册</div>
                <div class="login-form">
                    <div class="form-group">
                        <label for="username">账号：</label>
                        <input type="text" id="username" name="username" placeholder="请输入账号" required="required">
                    </div>
                    <div class="form-group">
                        <label for="password">密码：</label>
                        <input type="password" id="password" name="password" placeholder="请输入密码" required="required">
                    </div>
                    <!-- Error Message -->
                    <c:if test="${flag eq'failed'}">
                        <p style="color: red"><c:out value="用户名或密码错误"></c:out></p>
                    </c:if>
                    <!-- Verification Code -->
                    <div class="row">
                        <div class="col-xs-6 pull_left">
                            <div class="form-group">
                                <input style="width:120px;height:40px" type="tel" id="verify_input" name="verifyInput" placeholder="请输入验证码" maxlength="4">
                            </div>
                        </div>
                        <div class="col-xs-6 pull_left">
                            <a href="javascript:void(0);" title="点击更换验证码">
                                <img id="imgVerify" src="login/getVerify" alt="更换验证码" height="36" width="140" onclick="getVerify(this);">
                            </a>
                        </div>
                    </div>
                    <!-- Verification Error Message -->
                    <c:if test="${verifyCode eq'false'}">
                        <p style="color: red"><c:out value="验证码错误"></c:out></p>
                        <script>
                            getVerify();
                        </script>
                    </c:if>
                    <button id="loginBtn">登录</button>
                </div>
            </form>
                <div class="register-link">
                    <a href="./register">没有账号，注册一个</a>
                </div>
            </div>
        </div>

        <div id="category">
            <div class="title">热门企业</div>
            <div class="grid">
                <a href="https://job.10086.cn/personal/society/society_job_list.html?cId=23">
                    <img src="../../../static/img/p1.jpg" alt="企业1">
                    <span>中国移动通信集团浙江有限公司</span>
                </a>
                <a href="https://wecruit.hotjob.cn/SU63eed9fd2f9d246c468eb43d/pb/school.html">
                    <img src="../../../static/img/p2.jpg" alt="企业2">
                    <span>北方集成电路技术创新中心</span>
                </a>
                <a href="https://shangraoyinhang.zhiye.com/Campus">
                    <img src="../../../static/img/p3.jpg" alt="企业3">
                    <span>上饶银行股份有限公司</span>
                </a>
                <a href="https://zxyx2024.zhaopin.com/cl/index.html">
                    <img src="../../../static/img/p4.jpg" alt="企业4">
                    <span>中国移动通信有限公司在线营销服务中心</span>
                </a>
                <a href="https://nsbdxny2023.zhaopin.com/zk/#/pages/article-detail/index?id=7f24e2fcf5867252deab5dd297f98ed7&detailId=7f24e2fcf5867252deab5dd297f98ed7&prantMenuid=17abbabf8b697d8152dd431a79ec316a">
                    <img src="../../../static/img/p5.jpg" alt="企业5">
                    <span>中国南水北调集团新能源投资有限公司</span>
                </a>
                <a href="https://zjzy2024.zhaopin.com/">
                    <img src="../../../static/img/p6.jpg" alt="企业6">
                    <span>浙江中烟工业有限公司</span>
                </a>
            </div>
        </div>
       

        <!--尾部-->
       <footer>
       		<div class="left_1">
	       	  	<ul>
	       	  		<li><a href="http://www.baidu.com/" target="_blank">百度一下</a></li>
	       	  	</ul>
       	    </div>

            <div id="desc">
                <p>© 2024 大河招聘. All Rights Reserved. </p>
            </div>
       </footer>

	<script src="${contextPath}/static/js/index.js"></script>
	<script type="text/javascript">
        $('#myTabs a').click(function (e) {
          e.preventDefault();
          $(this).tab('show')
        })
        function getVerify() {
            $("#imgVerify").attr("src", 'login/getVerify?' + Math.random());//jquery方式
        }

        function aVerify(){
            var value =$("#verify_input").val();
            // alert(value);
            $.ajax({
                async: false,
                type: 'post',
                url: 'login/checkVerify',
                dataType: "json",
                data: {
                    verifyInput: value
                },
                success: function (result) {
                    if (result) {
                        alert("success!");
                    } else {
                        alert("failed!");
                    }
                    getVerify();
                }
            });
        }
        $(document).ready(function() {
            // 在登录按钮点击事件中发送 AJAX 请求
            $("#loginBtn").click(function(event) {
                // 阻止默认的表单提交行为
                event.preventDefault();

                // 获取表单数据
                var formData = {
                    username: $("#username").val(),
                    password: $("#password").val(),
                    verifyInput: $("#verify_input").val()
                };

                // 发送 AJAX 请求
                $.ajax({
                    type: "POST",
                    url: "/loginCheck", // 修改为你的登录处理 URL
                    data: formData,
                    success: function(data) {
                        // 登录成功后执行的操作
                        // 这里可以根据后端返回的数据进行相应的处理，例如刷新页面、跳转到其他页面等
                        // 也可以调用之前提到的在页面中展示登录成功的界面的函数
                        // 示例：刷新页面
                        location.reload();
                    },
                    error: function(jqXHR, textStatus, errorThrown) {
                        // 登录失败时执行的操作
                        // 这里可以提示用户登录失败的信息等
                        alert("登录失败，请检查用户名和密码是否正确！");
                    }
                });
            });
        });
    </script>
	</body>
</html>
