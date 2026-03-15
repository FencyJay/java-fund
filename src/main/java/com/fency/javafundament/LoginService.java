package com.fency.javafundament;


import jakarta.websocket.server.PathParam;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RequestMapping("/api/user")
@RestController
public class LoginService {
    // TODO: 写一个 login 方法，接收 username 和 password，返回 boolean
    // 暂时不用真实验证，直接返回 true 模拟登录成功

    @GetMapping("/login")
    public boolean login(@RequestParam("username") String username, @RequestParam("password") String password) {
        return true;
    }

}
