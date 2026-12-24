package com.mystie.sbb.answer;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import com.mystie.sbb.question.Question;
import com.mystie.sbb.user.SiteUser;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
public class Answer 
{
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(length = 500)
    private String content;

    private LocalDateTime createDate;
    private LocalDateTime modifyDate;

    @ManyToOne
    private Question question;

    @ManyToOne
    private SiteUser author;

     public String getformattedCreateDate()
    {
        return this.createDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }

    public String getformattedModifyDate()
    {
        return this.modifyDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }

}
