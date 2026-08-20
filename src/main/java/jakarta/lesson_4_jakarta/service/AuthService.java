package jakarta.lesson_4_jakarta.service;

import jakarta.lesson_4_jakarta.entity.User;

public class AuthService {

    public static AuthService authService;
    private  AuthService(){}
    public static AuthService getInstance(){
        if (authService==null){
            authService=new AuthService();
        }
        return authService;
    }



}
