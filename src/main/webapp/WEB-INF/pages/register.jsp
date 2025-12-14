<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="contextPath" value="<%=request.getContextPath()%>"></c:set>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>大河兼职-注册界面</title>
    <link rel="stylesheet" href="${contextPath}/static/css/register.css"/>
    <link rel="stylesheet" href="${contextPath}/static/css/bootstrap.css">
    <script type="text/javascript" src="${contextPath}/static/js/jquery-1.11.3.js"></script>
    <script type="text/javascript" src="${contextPath}/static/js/bootstrap.min.js"></script>
    <script type="text/javascript" src="${contextPath}/static/js/sweetAlert.js"></script>
    <script type="text/javascript" src="${contextPath}/static/js/jquery.validate.js"></script>
    <script type="text/javascript" src="${contextPath}/static/js/localization/messages_zh.js"></script>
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
        <!-- right Column for Registration -->
        <div class="col-md-6 col-md-push-6 login-section" style="width:500px;height:600px;">
            <!-- Registration Title -->
            <div id="title">
                <div id="login">
                    注册
                </div>
            </div>
            <!-- Registration Form -->
            <div id="container">
                <form id="registerForm" action="/registerCheck" method="post">
                    <div class="form-group" style="margin-top: 20px;">
                        <label for="username">用户名：</label>
                        <input type="text" class="form-control" id="username" name="username" placeholder="输入你的帐号">
                    </div>
                    <div class="form-group">
                        <label for="exampleInputPassword1">密码：</label>
                        <input type="password" class="form-control" id="password" name="password" placeholder="输入密码">
                    </div>
                    <div class="form-group">
                        <label for="exampleInputPassword2">再次输入密码：</label>
                        <input type="password" class="form-control" id="password1" name="password1" placeholder="输入密码">
                    </div>
                    <p>下面填写你的密保答案(不要外漏),找回密码时必用</p>
                    <div class="form-group">
                        <label for="motherName">你的母亲的名字是?</label>
                        <input type="text" class="form-control" id="answer1" name="answer1" placeholder="张三">
                    </div>
                    <div class="form-group">
                        <label for="phoneNum">你的电话号码是?</label>
                        <input type="text" class="form-control" id="answer2" name="answer2" placeholder="1111">
                    </div>
                    <input type="submit" class="btn btn-primary" id="register1" style="width: 170px;" value="注册"></input>
                </form>
                <p><a href="/login1">去登录</a></p>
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
