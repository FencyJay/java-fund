package com.fency.javafundament;

public class UserRepository {
      // TODO: 写一个 findByUsername 方法，接收 String username，返回 String
      // 暂时直接返回 "admin"，模拟从数据库查到了用户

      public String findByUsername(String username){
        return "admin";
      }

  }