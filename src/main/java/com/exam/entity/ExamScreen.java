//package com.exam.entity;
//
//import jakarta.persistence.Entity;
//import jakarta.persistence.GeneratedValue;
//import jakarta.persistence.GenerationType;
//import jakarta.persistence.Id;
//import jakarta.persistence.Table;
//
//@Entity
//@Table(name="exam_screen")
//public class ExamScreen {
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//    private String languageName;
//    private String questionId;
//    private String optionName;
//    private Long marks;
//    
//    
//    public Long getMarks() {
//		return marks;
//	}
//
//	public void setMarks(Long marks) {
//		this.marks = marks;
//	}
//
//	public Long getId() {
//		return id;
//	}
//
//	public void setId(Long id) {
//		this.id = id;
//	}
//
//	public String getLanguageName() {
//		return languageName;
//	}
//
//	public void setLanguageName(String languageName) {
//		this.languageName = languageName;
//	}
//
//	public String getQuestionId() {
//		return questionId;
//	}
//
//	public void setQuestionId(String questionId) {
//		this.questionId = questionId;
//	}
//
//	public String getOptionName() {
//		return optionName;
//	}
//
//	public void setOptionName(String optionName) {
//		this.optionName = optionName;
//	}
//
//	public ExamScreen() {
//        super();
//    }
//}


package com.exam.entity;

import jakarta.persistence.*;

@Entity
@Table(name="exam_screen")
public class ExamScreen {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String languageName;

    private String email;

    @Column(length = 5000)
    private String answers;

    private Integer marks;
    
    private String Status;

    // getters and setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getLanguageName() { return languageName; }
    public void setLanguageName(String languageName) { this.languageName = languageName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAnswers() { return answers; }
    public void setAnswers(String answers) { this.answers = answers; }

    public Integer getMarks() { return marks; }
    public void setMarks(Integer marks) { this.marks = marks; }
    
    
    

    public String getStatus() {
		return Status;
	}
	public void setStatus(String status) {
		Status = status;
	}
	public ExamScreen() { super(); }
}
