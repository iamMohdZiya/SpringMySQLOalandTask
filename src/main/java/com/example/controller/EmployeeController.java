package com.example.controller;

import com.example.dao.EmployeeDao;
import com.example.model.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.List;

@Controller
public class EmployeeController {

    @Autowired
    EmployeeDao dao;

    // Hashing Function
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    @RequestMapping("/register-form")
    public String showRegister(Model m) {
        m.addAttribute("command", new Employee());
        return "register";
    }

    @RequestMapping("/login-form")
    public String showLogin() {
        return "login";
    }

    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String save(@ModelAttribute("emp") Employee emp, Model m) {
        if (emp.getName().trim().isEmpty() || emp.getLoginId().trim().isEmpty() || emp.getPassword().trim().isEmpty()) {
            m.addAttribute("error", "Error: Name, Login ID, and Password are required.");
            return "register";
        }

        if (dao.isLoginIdExists(emp.getLoginId())) {
            m.addAttribute("error", "Error: Login ID '" + emp.getLoginId() + "' is already taken.");
            return "register";
        }

        emp.setPassword(hashPassword(emp.getPassword()));
        emp.setActiveStatus("Active");
        dao.saveEmployee(emp);
        return "redirect:/login-form";
    }

    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String login(@RequestParam("loginId") String loginId, @RequestParam("password") String password, Model m) {
        String securePassword = hashPassword(password);
        Employee user = dao.validateUser(loginId, securePassword);

        if (user != null) {
            if ("Inactive".equalsIgnoreCase(user.getActiveStatus())) {
                m.addAttribute("error", "Account is Inactive. Contact Admin.");
                return "login";
            }
            List<Employee> list = dao.getEmployees();
            m.addAttribute("list", list);
            m.addAttribute("name", user.getName());
            return "welcome";
        } else {
            m.addAttribute("error", "Invalid Login ID or Password");
            return "login";
        }
    }
}