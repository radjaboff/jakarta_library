package jakarta.lesson_4_jakarta.entity;

import lombok.*;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
@ToString
@Builder
public class Book {
    int id;
    private String title;
    private String author;
    private int pages;
}
