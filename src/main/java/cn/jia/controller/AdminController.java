package cn.jia.controller;

import org.apache.shiro.authz.annotation.RequiresRoles;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;

/**
 * 管理员控制器
 */
@Controller
@RequestMapping("/admin")
public class AdminController {
    //默认index界面
    @RequiresRoles("admin")
    @GetMapping("/")
    public String index(HttpSession session) {
        return "manage/index";
    }

    //简历管理
    @RequiresRoles("admin")
    @GetMapping("/resume")
    public String resume() {
        return "redirect:/resume/manager";
    }

    //问题管理
    @RequiresRoles("admin")
    @GetMapping("/question")
    public String question() {
        return "redirect:/question/manager";
    }

    //兼职管理
    @RequiresRoles("admin")
    @GetMapping("/position")
    public String position() {
        return "redirect:/position/manager";
    }

    //用户管理
    @RequiresRoles("admin")
    @GetMapping("/user")
    public String user() {
        return "redirect:/user/admin/show";
    }

    //企业管理
    @RequiresRoles("admin")
    @GetMapping("/department")
    public String department(){
        return "redirect:/department/manager";
    }

    //兼职类别管理
    @RequiresRoles("admin")
    @GetMapping("/job")
    public String job(){
        return "redirect:/job/manager";
    }
    //问卷类别管理
    @RequiresRoles("admin")
    @GetMapping("/questionType")
    public String questtype(){
        return "redirect:/questtype/manager";
    }

    //兼职申请进度管理
    @RequiresRoles("admin")
    @GetMapping("/apply")
    public String apply(){
        return "redirect:/apply/manager";
    }
}
