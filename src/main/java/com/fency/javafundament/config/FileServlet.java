package com.fency.javafundament.config;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.ResponseEntity;

import java.io.*;
import java.net.URLEncoder;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet("/files/*")
public class FileServlet extends HttpServlet {

    private static final String BASE_DIR = "D:/course/";

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        // 1 获取请求路径
        String requestPath = request.getPathInfo();

        // /a.png

        // 2 拼接真实文件路径
        String filePath = BASE_DIR + requestPath;



        File file = new File(filePath);



        if (!file.exists()) {
            response.setStatus(404);
            return;
        }

        // 3 设置ContentType
        String contentType = getServletContext()
                .getMimeType(file.getName());

        response.setContentType(contentType + ";charset=UTF-8");

        // 4 返回文件流
        try (FileInputStream in = new FileInputStream(file);
             OutputStream out = response.getOutputStream()) {

            byte[] buffer = new byte[8192];
            int len;

            while ((len = in.read(buffer)) != -1) {
                out.write(buffer, 0, len);
            }
        }
    }

    public static void main(String[] args) throws UnsupportedEncodingException {
        String str = "中国";

        byte[] bytes = str.getBytes("UTF-8");
        String str1 = new String(bytes, "UTF-8");
        System.out.println( bytes);
        System.out.println( str1);

        String path = System.getProperty("user.dir");
        System.out.println(path);

        String path1 =
                new File(".").getAbsolutePath();
        System.out.println(path1);
    }
}