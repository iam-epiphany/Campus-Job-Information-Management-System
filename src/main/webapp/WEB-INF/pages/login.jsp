<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="contextPath" value="<%=request.getContextPath()%>"></c:set>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="utf-8" />
		<title>大河兼职-登录界面</title>
		<link rel="stylesheet" href="${contextPath}/static/css/login.css" />
		<link rel="stylesheet" href="${contextPath}/static/css/bootstrap.css">
		<script type="text/javascript" src="${contextPath}/static/js/jquery-1.11.3.js" ></script>
		<script type="text/javascript" src="${contextPath}/static/js/bootstrap.min.js" ></script>
	    <script type="text/javascript" src="${contextPath}/static/js/jquery.validate.js"></script>
		<script type="text/javascript" src="${contextPath}/static/js/localization/messages_zh.js"></script>
		<script type="text/javascript" src="${contextPath}/static/js/sweetAlert.js"></script>
		<script type="text/javascript" src="${contextPath}/static/js/main.js"></script>
	</head>

<body>
	<div class="container">
	    <div class="row">
            <!-- Left Column for Logo -->
            <div class="col-md-4" style="margin-left:-200px">
                <img src="../../../static/img/small_logo.png" alt="Logo" style="height: 150px; width: auto;">
                <span style="font-size:30px;font-weight: bold;">|  求职者端</span>
            </div>
        </div>
        <div class="row">
            <!-- right Column for Login -->
            <div class="col-md-6 col-md-push-6 login-section" style="width:500px;height:600px;">
                <!-- Login Title -->
                <div id="login">
                    <p>登录</p>
                </div>
                <!-- Tab Content -->
                <div id="container">
                    <!-- Nav tabs -->
                    <ul class="nav nav-tabs" role="tablist">
                        <li role="presentation" class="active"><a href="#home" aria-controls="home" role="tab" data-toggle="tab">登录</a></li>
                        <li role="presentation"><a href="#profile" aria-controls="profile" role="tab" data-toggle="tab">验证密保</a></li>
                        <li role="presentation"><a href="#messages" aria-controls="messages" role="tab" data-toggle="tab">重置密码</a></li>
                    </ul>

                    <!-- Tab panes -->
                    <div class="tab-content">
                        <!-- Login Tab Content -->
                        <div role="tabpanel" class="tab-pane active" id="home">
                            <form method="post" action="/loginCheck" class="login-form">
                                <div class="form-group" style="margin:20px 0 20px 0;">
                                    <label for="username" style="font-size: 24px;">用户名：</label>
                                    <input type="text" class="form-control" name="username" placeholder="输入你的帐号" required="required">
                                </div>
                                <div class="form-group" style="margin:20px 0 20px 0;">
                                    <label for="exampleInputPassword1" style="font-size: 24px;">密码：</label>
                                    <input type="password" class="form-control" name="password"  placeholder="输入密码" required="required">
                                </div>
                                <!-- Error Message -->
                                <c:if test="${flag eq'failed'}">
                                    <p style="color: red"><c:out value="用户名或密码错误"></c:out></p>
                                </c:if>
                                <!-- Verification Code -->
                                <div class="row">
                                    <div class="col-xs-6 pull_left">
                                        <div class="form-group">
                                            <input class="form-control" type="tel" id="verify_input" name="verifyInput" placeholder="请输入验证码" maxlength="4">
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
                                <!-- Remember Me Checkbox -->
                                <div class="checkbox" style="margin:10px 0 10px 0;">
                                    <label style="font-size: 18px;">
                                        <input type="checkbox" name="rememberMe"> 记住我
                                    </label>
                                </div>
                                <!-- Submit Button -->
                                <button type="submit" class="btn btn-primary" style="width: 120px;height:50px;display: block; margin: auto;">登录</button>
                            </form>
                        </div>
                        <!-- Verification Tab Content -->
                        <div role="tabpanel" class="tab-pane" id="profile">
                            <p>请输入帐号和回答两个密保问题：</p>
                            <form id="profile1">
                                <div class="form-group">
                                    <label for="username">请输入你的帐号：</label>
                                    <input type="text" class="form-control" id="username" name="username" placeholder="张三" required="required">
                                </div>
                                <div class="form-group">
                                    <label for="answer1">你的母亲的名字是?</label>
                                    <input type="text" class="form-control" id="answer1"  placeholder="张三" required="required">
                                </div>
                                <div class="form-group">
                                    <label for="exampleInputPassword1">你的电话号码是?</label>
                                    <input type="text" class="form-control" id="answer2" placeholder="1234567" required="required">
                                </div>

                                <input type="submit" class="btn btn-primary" value="提交" style="width: 170px;"/>
                            </form>
                        </div>
                        <!-- Reset Password Tab Content -->
                        <div role="tabpanel" class="tab-pane" id="messages">
                            <form id="messages1">
                                <div class="form-group">
                                    <label for="password1">新密码</label>
                                    <input type="password" class="form-control" id="password1" name="password1" placeholder="输入你的密码" required="required">
                                </div>
                                <div class="form-group">
                                    <label for="Password2">再输入一次密码：</label>
                                    <input type="password" class="form-control" id="password2"  name="password2" placeholder="再输入一次密码" required="required">
                                </div>
                                <button type="submit" class="btn btn-primary" style="width: 170px;">提交</button>
                            </form>
                        </div>
                    </div>
                </div>
                <!-- Register Link -->
                <div class="register-link">
                    <p>没有账号，<a href="/register">注册一个</a></p>
                </div>
            </div>
            <!-- Left Column for Background Image -->
            <div class="col-md-6 col-md-pull-6 bg-section"></div>
        </div>
    </div>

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
		</script>
	</body>
</html>
