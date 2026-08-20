package jakarta.lesson_4_jakarta.repository;

import jakarta.lesson_4_jakarta.entity.Book;
import jakarta.lesson_4_jakarta.entity.User;
import org.postgresql.Driver;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserRepository {

    public static UserRepository userRepository;
    private  UserRepository(){}
    public static UserRepository getInstance(){
        if (userRepository==null){
            userRepository=new UserRepository();
        }
        return userRepository;
    }




    public  void  addUser(User user){
        Connection connection = null;
        try {
            DriverManager.registerDriver(new Driver());
            connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/postgres", "postgres", "1111");
            String sql="insert into users(full_name,username,password) values(?,?,?)";
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1,user.getFullName());
            preparedStatement.setString(2,user.getUsername());
            preparedStatement.setString(3,user.getPassword());
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {
                    throw new RuntimeException(e);
                }
            }
        }
    }






    public   User getByUserName(String  userName){
        Connection connection = null;
        try {
            DriverManager.registerDriver(new Driver());
            connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/postgres", "postgres", "1111");
            String sql="select * from users where username=?";
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setString(1,userName);
            ResultSet resultSet = preparedStatement.executeQuery();
            if (resultSet.next()){
               User user=new User();
               user.setId(resultSet.getInt("id"));
               user.setFullName(resultSet.getString("full_name"));
               user.setUsername(resultSet.getString("username"));
               user.setPassword(resultSet.getString("password"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {}
            }
        }
        return null;
    }




}
