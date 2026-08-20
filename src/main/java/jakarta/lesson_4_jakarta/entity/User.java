package jakarta.lesson_4_jakarta.entity;

import lombok.*;

@NoArgsConstructor
@AllArgsConstructor
@Setter
@Getter
@ToString
@Builder
public class User {
    private  int id;
    private String fullName;
    private String username;
    private String password;
}
