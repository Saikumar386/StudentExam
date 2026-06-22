package com.exam.controller;


import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
//import com.fasterxml.jackson.core.type.TypeReference;
//import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.exam.entity.CodingQuestions;
import com.exam.entity.Course;
import com.exam.entity.ExamScreen;
import com.exam.entity.Experience;
import com.exam.entity.JavascriptMcq;
import com.exam.entity.Language;
import com.exam.entity.ManageExam;
import com.exam.entity.Mcq;
import com.exam.entity.PassedOut;
import com.exam.entity.PythonMcq;
import com.exam.entity.RatingEntity;
import com.exam.entity.ReactMcq;
import com.exam.entity.Role;
import com.exam.entity.Specialization;
import com.exam.entity.Student;
import com.exam.repository.CodingRepository;
import com.exam.repository.CourseRepository;
import com.exam.repository.ExamScreenRepository;
import com.exam.repository.ExperienceRepository;
import com.exam.repository.JavascriptMcqRepository;
import com.exam.repository.LanguageRepository;
import com.exam.repository.ManageExamRepository;
import com.exam.repository.McqRepository;
import com.exam.repository.PassedOutRepository;
import com.exam.repository.PythonMcqRepository;
import com.exam.repository.RatingRepository;
import com.exam.repository.ReactMcqRepository;
import com.exam.repository.RoleRepository;
import com.exam.repository.SpecializationRepository;
import com.exam.repository.StudentRepository;
import com.exam.service.StudentService;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpSession;;


@Controller
@RequestMapping("/student")
public class LayersController {

    @Autowired
    private StudentService studentService;
    @Autowired 
    private RoleRepository roleRepo;
    @Autowired
    private CourseRepository courseRepository;
    @Autowired 
    private SpecializationRepository specializationRepo;
    @Autowired 
    private PassedOutRepository passedOutRepo;
    @Autowired
    private ExperienceRepository experienceRepo;
    @Autowired
    private LanguageRepository languageRepo;

    @Autowired
    private StudentRepository studentRepository;
    
    
    @Autowired
    private CodingRepository codingRepository;
    
    
    @Autowired
    private McqRepository mcqRepository;
    
    @Autowired
    private JavascriptMcqRepository javascriptmcqRepository;
    
    @Autowired
    private ReactMcqRepository reactmcqRepository;
    
    @Autowired
    private PythonMcqRepository pythonmcqRepository;
    
    
    @Autowired
    private ManageExamRepository manageexamRepoository;
    
    
    @Autowired
    private RatingRepository ratingrepository;
    
    @Autowired
    private ExamScreenRepository examscreenRepository;
    
    
    @Autowired
    private ObjectMapper objectMapper;
    
    
    
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register"; // register.jsp
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute Student student, Model model) {
    	
    	
    	studentService.registerUser(student);
        model.addAttribute("message", "Registration successful. Please login!");
        return "login"; // login.jsp
    }
    
    @PostMapping("/saveQuestions")
    public String saveQuestion(@ModelAttribute CodingQuestions codingQuestions, Model model) {
    	
    	codingRepository.save(codingQuestions);
    	model.addAttribute("Questions", "Questions Saved Successfully");
    	return "admin5";
    }
    @GetMapping("/getQuestions")
    @ResponseBody
    public List<CodingQuestions> getQuestionsByLanguage(@RequestParam String languageName) {
        return codingRepository.findByLanguageName(languageName);
    }
    
//    @PostMapping("/saveMcq")
//    public String saveMcq(@ModelAttribute Mcq mcq, Map<String, Object> map) {
//    	
//    	mcqRepository.save(mcq);
//    	
//    	map.put("mcq", "Mcq's Sucessfully Saved");
//    	
//    	return "admin6";
//    }
    
    @PostMapping("/manageExam")
    public String saveManageexam(@ModelAttribute ManageExam exam, Model model) {
    	manageexamRepoository.save(exam);
    	model.addAttribute("language", "data post for language successfully");
    	return "admin7";
    }
    
    @GetMapping("/manageExamss")
    @ResponseBody
    public List<ManageExam> getExams1() {
	return manageexamRepoository.findAll();
	}
 // Delete exam by ID
    @DeleteMapping("/manageExams/{id}")
    @ResponseBody
    public String deleteExam(@PathVariable Long id) {
        try {
            if (manageexamRepoository.existsById(id)) {
                manageexamRepoository.deleteById(id);
                return "Exam with ID " + id + " deleted successfully.";
            } else {
                return "Exam with ID " + id + " not found.";
            }
        } catch (Exception e) {
            e.printStackTrace();
            return "Error deleting exam with ID " + id;
        }
    }

    @GetMapping("/ExamList")
    public String ExamList() {
    	return "admin8";
    }
	/*
	 * @GetMapping("/students")
	 * 
	 * @ResponseBody public long getAllStudents() { return
	 * studentRepository.count(); }
	 */
    @GetMapping("/students")
    @ResponseBody 
    public Map<String, Long> getAllStudents() {
        Map<String, Long> response = new HashMap<>();
        response.put("totalRegistered", studentRepository.count());
        return response;
    }
   
    @GetMapping("/getRoles")
    @ResponseBody
    public List<Role> getRoles() {
    	
        return roleRepo.findAll();
    }

    @GetMapping("/getCourses")
    @ResponseBody
    public List<Course> getCourses() {
        return courseRepository.findAll();
    }

    @GetMapping("/getSpecializations")
    @ResponseBody
    public List<Specialization> getSpecializations() {
        return specializationRepo.findAll();
    }

    @GetMapping("/getPassedout")
    @ResponseBody
    public List<PassedOut> getPassedOut() {
        return passedOutRepo.findAll();
    }

    @GetMapping("/getExperience")
    @ResponseBody
    public List<Experience> getExperience() {
        return experienceRepo.findAll();
    }
    
    //language api start
    @GetMapping("/getLanguage")
    @ResponseBody
    public List<Language> getLanguage(){
    	return languageRepo.findAll();
    }
    
    @GetMapping("/languageCount")
    @ResponseBody
    public Map<String,Object> getAllLanguage(){
    	
    	long count=languageRepo.count();
    	Map<String,Object>map=new HashMap<>();
    	map.put("count", count);
    	return map;
    }
    //language api end
   
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam String email,
                            @RequestParam String pwd,
                            Model model,HttpSession session) {
    	Student user = studentService.loginUser(email, pwd);
    	session.setAttribute("userEmail", email);
    	session.setAttribute("userName", user.getName());
    	user.setLoginTime(LocalDateTime.now());
        String emails = (String) session.getAttribute("userEmail");
       System.out.println(emails);
       System.out.println("Name from session: " + session.getAttribute("userName"));
        if (user != null) {
            model.addAttribute("user", user);
            return "welcome"; // profile.jsp
        }
        model.addAttribute("error", "Invalid email or password!");
        return "login";
    }
 // 1. To open the JSP page
    @GetMapping("/forgetPassword")
    public String showForgetPasswordPage() {
        return "forgetPassword";  // forgetPassword.jsp
    }

    // 2. To handle form submission
    @PostMapping("/forget")
    public String forgetPassword(@RequestParam String email,
                                 @RequestParam String password,
                                 Model model) {

        Optional<Student> student = studentRepository.findByEmail(email);

        if (student.isEmpty()) {
            model.addAttribute("error", "No student found with this email");
            return "forgetPassword";
        }

        Student std = student.get();
        std.setPassword(password);
        studentRepository.save(std);

        model.addAttribute("message", "Password updated successfully. Please login!");
        return "login";  // go to login.jsp
    }
    
    
    @GetMapping("/profile")
    public String showProfile(@RequestParam("email") String email, Model model) {

        Optional<Student> optionalStudent = studentRepository.findByEmail(email);

        if (optionalStudent.isPresent()) {
            Student student = optionalStudent.get();
            model.addAttribute("student", student);
            return "profile";  // profile.jsp
        } else {
            model.addAttribute("error", "No student found with this email");
            return "welcome";
        }
    }
    @GetMapping("/update")
    public String showUpdateProfile() {
    	return "updateProfile";
    }
    @GetMapping("/home")
    public String showBack() {
    	return "welcome";
    }
//    @PostMapping("/editProfile")
//    public String updateProfileByemail(@RequestParam String email,@ModelAttribute Student std,HttpServletRequest request, HttpServletResponse respons){
//    	
//    	Optional<Student>student=studentRepository.findByEmail(email);
//    	if(student.isEmpty()) {
//    		request.setAttribute("msg", "Update Failed");
//    		return "profile";
//    	}
//    	studentService.registerUser(std);
//    	return "login";
//    }
    @PostMapping("/editProfile")
    public String editProfile(@ModelAttribute Student student) {
        // find existing user by email
        Optional<Student> existing = studentRepository.findByEmail(student.getEmail());

        if (existing != null) {
        	Student std=existing.get();
            // update only the editable fields
        	std.setName(student.getName());
        	std.setRole(student.getRole());
        	std.setPhone(student.getPhone());
        	std.setGender(student.getGender());
        	std.setCourse(student.getCourse());
        	std.setSpecialization(student.getSpecialization());
        	std.setPassedout(student.getPassedout());
        	std.setCollegeName(student.getCollegeName());
            std.setExperience(student.getExperience());
            std.setCity(student.getCity());
            std.setState(student.getState());

            studentRepository.save(std); // ✅ update
        } else {
            studentRepository.save(student);  // ⚠️ only if new user (optional)
        }

        return "login";
    }

    @GetMapping("/admin1")
    public String admin1() {
        return "admin1";
    }
    @GetMapping("/dashboard")
    public String dashboard() {
        return "admin1";
    }
    @GetMapping("/manageCandidates")
    public String manageCandidates() {
        return "admin2";
    }
    @GetMapping("/candidatesPerformance")
    public String candidatesPerformance() {
        return "admin3";
    }
    @GetMapping("/feedbackReports")
    public String feedbackReports() {
        return "admin4";
    }
    @GetMapping("/examDetails")
    public String examDetails() {
        return "examDetails";
    }
//    @GetMapping("/examScreen")
//    public String examScreen() {
//        return "examScreen";
//    }
    
    //mcq post start
//    @PostMapping("/saveMcq")
//    public String saveMcq(@ModelAttribute Mcq mcq, Map<String, Object> map) {
//        mcqRepository.save(mcq); // This will save languageName, question, optionText, and correctOption
//        map.put("mcq", "Mcq's Successfully Saved");
//        return "admin6";
//    }
    @PostMapping("/saveMcq")
    public String saveMcq(@ModelAttribute Mcq mcq, Map<String, Object> map) {
        String language = mcq.getLanguageName();

        if ("Java".equalsIgnoreCase(language)) {
            mcqRepository.save(mcq);

        } else if ("Python".equalsIgnoreCase(language)) {
            PythonMcq pythonMcq = new PythonMcq();
            pythonMcq.setLanguageName(mcq.getLanguageName());
            pythonMcq.setQuestion(mcq.getQuestion());
            pythonMcq.setOptionText(mcq.getOptionText());
            pythonMcq.setCorrectOption(mcq.getCorrectOption());
            pythonmcqRepository.save(pythonMcq);

        } else if ("React".equalsIgnoreCase(language)) {
            ReactMcq reactMcq = new ReactMcq();
            reactMcq.setLanguageName(mcq.getLanguageName());
            reactMcq.setQuestion(mcq.getQuestion());
            reactMcq.setOptionText(mcq.getOptionText());
            reactMcq.setCorrectOption(mcq.getCorrectOption());
            reactmcqRepository.save(reactMcq);

        } else if ("Javascript".equalsIgnoreCase(language)) {
            JavascriptMcq jsMcq = new JavascriptMcq();
            jsMcq.setLanguageName(mcq.getLanguageName());
            jsMcq.setQuestion(mcq.getQuestion());
            jsMcq.setOptionText(mcq.getOptionText());
            jsMcq.setCorrectOption(mcq.getCorrectOption());
            javascriptmcqRepository.save(jsMcq);

        } else {
            map.put("mcq", "Invalid language selected!");
            return "admin6";
        }

        map.put("mcq", "MCQ successfully saved in " + language + " table!");
        return "admin6";
    }

    //mcq post end
    //mcq update start
    @PostMapping("/updateMcq")
    public String updateMcq(@RequestParam Long id, @ModelAttribute Mcq mcq, Map<String,Object>map) {
        Mcq existMcq = mcqRepository.findById(id).get();
        
        if (existMcq != null) {
            
            existMcq.setLanguageName(mcq.getLanguageName());
            existMcq.setQuestion(mcq.getQuestion());
            existMcq.setOptionText(mcq.getOptionText());
            existMcq.setCorrectOption(mcq.getCorrectOption());
            
            
            mcqRepository.save(existMcq);
            map.put("mcq", "MCQ Successfully Updated");
        } else {
            map.put("mcq", "MCQ Not Found with ID: " + id);
        }
        
        return "map";
    }

    //mcq update end
    
    @GetMapping("/examScreen")
    public String examScreen(@RequestParam String languageName, Model model) {
        model.addAttribute("languageName", languageName);
        return "examScreen";
    }

    // MCQ endpoint
//    @GetMapping("/examScreen/mcq")
//    public String examMcqScreen(@RequestParam String languageName, Model model) {
//        List<Mcq> questions = mcqRepository.findByLanguageName(languageName);
//        model.addAttribute("mcq", questions);
//        model.addAttribute("languageName", languageName);
//        return "examScreen";
//    }
    @GetMapping("/examScreen/mcq")
    public String examMcqScreen(@RequestParam String languageName, Model model) {

        if ("Java".equalsIgnoreCase(languageName)) {
            List<Mcq> questions = mcqRepository.findByLanguageName(languageName);
            model.addAttribute("mcq", questions);

        } else if ("Python".equalsIgnoreCase(languageName)) {
            List<PythonMcq> questions = pythonmcqRepository.findAll();
            model.addAttribute("mcq", questions);

        } else if ("React".equalsIgnoreCase(languageName)) {
            List<ReactMcq> questions = reactmcqRepository.findAll();
            model.addAttribute("mcq", questions);

        } else if ("Javascript".equalsIgnoreCase(languageName)) {
            List<JavascriptMcq> questions = javascriptmcqRepository.findAll();
            model.addAttribute("mcq", questions);

        } else {
            model.addAttribute("mcq", null);
        }

        model.addAttribute("languageName", languageName);
        return "examScreen";
    }


    // Coding endpoint
    @GetMapping("/examScreen/coding")
    public String examCodingScreen(@RequestParam String languageName, Model model) {
        List<CodingQuestions> questions = codingRepository.findByLanguageName(languageName);
        model.addAttribute("questions", questions);
        model.addAttribute("languageName", languageName);
        return "examScreen";
    }


    @GetMapping("/codingQuestions")
    public String codingQuestions() {
    	return "admin5";
    }
    @GetMapping("/mcqQuestions")
    public String mcqQuestions() {
    	return "admin6";
    }
    @GetMapping("/manageExam")
    public String manageExam() {
    	return "admin7";
    }
    
    
    //rating start
    @GetMapping("/rating")
    public String rating() {
        return "rating";
    }
//    @PostMapping("/rating")
//    public String rating(@ModelAttribute RatingEntity rating) {
//    	ratingrepository.save(rating);
//       return "welcome";
//    
//    }
    @PostMapping("/rating")
    public String rating(@ModelAttribute RatingEntity rating, HttpSession session) {
        String name = (String) session.getAttribute("userName");
        String email = (String) session.getAttribute("userEmail");

//        System.out.println("Name: " + name);
//        System.out.println("Email: " + email);

        rating.setName(name);
        rating.setEmail(email);
        rating.setDateTime(LocalDateTime.now());

        ratingrepository.save(rating);

        return "welcome";
    }

    @GetMapping("/feedback")
    @ResponseBody
    public List<RatingEntity> getAll() {
        return ratingrepository.findAll();
    }
    
    
    @DeleteMapping("/feedback/{id}")
    @ResponseBody
    public String deleteFeedback(@PathVariable Long id) {
        if (ratingrepository.existsById(id)) {
            ratingrepository.deleteById(id);
            return "Feedback with ID " + id + " deleted successfully.";
        } else {
            return "Feedback with ID " + id + " not found.";
        }
    }
    //rating end
    
    
    //exam screen post start
 // MCQ exam save endpoint
//    @PostMapping("/save")
//    public String saveExamScreen(@RequestParam String languageName,
//                                 @RequestParam String email,
//                                 @RequestParam String questionId,
//                                 @RequestParam String optionName) {
//
//        ExamScreen existing = examscreenRepository.findByEmailAndLanguageName(email, languageName);
//
//        // Create JSON string for this answer
//        String newAnswer = "{\"questionId\":\"" + questionId + "\",\"answer\":\"" + optionName + "\"}";
//
//        if(existing != null) {
//            String currentAnswers = existing.getAnswers();
//            if(currentAnswers == null || currentAnswers.isEmpty()) {
//                existing.setAnswers("[" + newAnswer + "]");
//            } else {
//                currentAnswers = currentAnswers.substring(0, currentAnswers.length()-1);
//                currentAnswers += "," + newAnswer + "]";
//                existing.setAnswers(currentAnswers);
//            }
//            examscreenRepository.save(existing);
//        } else {
//            ExamScreen examScreen = new ExamScreen();
//            examScreen.setEmail(email);
//            examScreen.setLanguageName(languageName);
//            examScreen.setAnswers("[" + newAnswer + "]");
//            examscreenRepository.save(examScreen);
//        }
//
//        return "result"; // result.jsp
//    }
 // Save user answers in JSON
 // Save user's answer
//    @PostMapping("/save")
//    public String saveExamScreen(@RequestParam String languageName,
//                                 @RequestParam String email,
//                                 @RequestParam String questionId,
//                                 @RequestParam String optionName) {
//
//        ExamScreen existing = examscreenRepository.findByEmailAndLanguageName(email, languageName);
//        ObjectMapper objectMapper = new ObjectMapper();
//        List<Map<String,String>> answersList = new ArrayList<>();
//
//        // If existing answers exist, parse them
//        if(existing != null && existing.getAnswers() != null && !existing.getAnswers().isEmpty()) {
//            try {
//                answersList = objectMapper.readValue(existing.getAnswers(),
//                        new TypeReference<List<Map<String,String>>>() {});
//            } catch(Exception e) {
//                e.printStackTrace();
//            }
//        } else if(existing == null) {
//            existing = new ExamScreen();
//            existing.setEmail(email);
//            existing.setLanguageName(languageName);
//        }
//
//        // Check if question already exists in answers
//        boolean updated = false;
//        for(Map<String,String> ans : answersList) {
//            if(ans.get("questionId").equals(questionId)) {
//                ans.put("answer", optionName); // update existing answer
//                updated = true;
//                break;
//            }
//        }
//
//        // If question not found, add new
//        if(!updated) {
//            Map<String,String> newAns = new HashMap<>();
//            newAns.put("questionId", questionId);
//            newAns.put("answer", optionName);
//            answersList.add(newAns);
//        }
//
//        try {
//            existing.setAnswers(objectMapper.writeValueAsString(answersList));
//            examscreenRepository.save(existing);
//        } catch(Exception e) {
//            e.printStackTrace();
//        }
//
//        return "redirect:/student/result?email=" + email + "&languageName=" + languageName;
//    }
//    @PostMapping("/saveAll")
//    @ResponseBody
//    public String saveAll(@RequestBody List<Map<String, String>> answers,
//                          @RequestParam String email,
//                          @RequestParam String languageName) {
//
//        ExamScreen existing = examscreenRepository.findByEmailAndLanguageName(email, languageName);
//        if(existing == null) {
//            existing = new ExamScreen();
//            existing.setEmail(email);
//            existing.setLanguageName(languageName);
//        }
//
//        try {
//            ObjectMapper objectMapper = new ObjectMapper();
//            existing.setAnswers(objectMapper.writeValueAsString(answers));
//            examscreenRepository.save(existing);
//        } catch(Exception e) {
//            e.printStackTrace();
//        }
//
//        return "redirect:/student/result?email=" + email + "&languageName=" + languageName;
//    }
    @PostMapping("/saveAll")
    @ResponseBody
    public String saveAll(@RequestBody List<Map<String, String>> newAnswers,
                          @RequestParam String email,
                          @RequestParam String languageName) {

        ExamScreen existing = examscreenRepository.findByEmailAndLanguageName(email, languageName);
        ObjectMapper objectMapper = new ObjectMapper();

        try {
            List<Map<String, String>> allAnswers;

            if (existing == null) {
                existing = new ExamScreen();
                existing.setEmail(email);
                existing.setLanguageName(languageName);
           //     existing.setMarks(null);
                allAnswers = new ArrayList<>();
            } else {
                // Read existing answers
                String existingJson = existing.getAnswers();
                if (existingJson == null || existingJson.isEmpty()) {
                    allAnswers = new ArrayList<>();
                } else {
                    allAnswers = objectMapper.readValue(existingJson, new TypeReference<List<Map<String, String>>>(){});
                }
            }

            // Merge or update answers
            for (Map<String, String> ans : newAnswers) {
                String qid = ans.get("questionId");
                String value = ans.get("answer");

                // Check if this question already exists
                boolean updated = false;
                for (Map<String, String> existingAns : allAnswers) {
                    if (existingAns.get("questionId").equals(qid)) {
                        existingAns.put("answer", value);
                        updated = true;
                        break;
                    }
                }

                if (!updated) {
                    allAnswers.add(ans);
                }
            }
            for (Map<String, String> ans : allAnswers) {
                System.out.println("Question ID: " + ans.get("questionId") + ", Answer: " + ans.get("answer"));
            }

//          Integer Marks=  existing.getMarks();
//            
//          System.out.println(Marks);
//         if(Marks>=50) {
//       	  existing.setStatus("PASS");
//         }
//         else {
//        	  existing.setStatus("FAILED");
// 
//          }
            
            
            
            // Save back
            existing.setAnswers(objectMapper.writeValueAsString(allAnswers));
            examscreenRepository.save(existing);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return "success";
    }
//    @PostMapping("/saveAll")
//    @ResponseBody
//    public String saveAll(@RequestBody List<Map<String, String>> newAnswers,
//                          @RequestParam String email,
//                          @RequestParam String languageName) {
//
//        ExamScreen existing = examscreenRepository.findByEmailAndLanguageName(email, languageName);
//        ObjectMapper objectMapper = new ObjectMapper();
//
//        try {
//            List<Map<String, String>> allAnswers;
//
//            if (existing == null) {
//                existing = new ExamScreen();
//                existing.setEmail(email);
//                existing.setLanguageName(languageName);
//                allAnswers = new ArrayList<>();
//            } else {
//                String existingJson = existing.getAnswers();
//                if (existingJson == null || existingJson.isEmpty()) {
//                    allAnswers = new ArrayList<>();
//                } else {
//                    allAnswers = objectMapper.readValue(existingJson, new TypeReference<List<Map<String, String>>>(){});
//                }
//            }
//
//            // Merge or update answers
//            for (Map<String, String> ans : newAnswers) {
//                String qid = ans.get("questionId");
//                String value = ans.get("answer");
//
//                boolean updated = false;
//                for (Map<String, String> existingAns : allAnswers) {
//                    if (existingAns.get("questionId").equals(qid)) {
//                        existingAns.put("answer", value);
//                        updated = true;
//                        break;
//                    }
//                }
//
//                if (!updated) {
//                    allAnswers.add(ans);
//                }
//            }
//
//            // Print all answers
//            for (Map<String, String> ans : allAnswers) {
//                System.out.println("Question ID: " + ans.get("questionId") + ", Answer: " + ans.get("answer"));
//            }
//
//            // Calculate marks
//            int mcqMarks = 0;
//            int totalMcqQuestions = allAnswers.size(); // assuming all are MCQs
//            for (Map<String, String> ans : allAnswers) {
//                String answer = ans.get("answer");
//                if ("a".equalsIgnoreCase(answer)) { // adjust according to correct answers
//                    mcqMarks += 1;
//                }
//            }
//
//            int codingMarks = 0; // static as per your requirement
//            int totalMarks = totalMcqQuestions + 0; // total possible marks (MCQ + Coding)
//
//            // Calculate percentage
//            double percentage = totalMarks > 0 ? ((double)(mcqMarks + codingMarks) * 100 / totalMarks) : 0;
//
//            System.out.println("MCQ Marks: " + mcqMarks);
//            System.out.println("Coding Marks: " + codingMarks);
//            System.out.println("Total Marks: " + totalMarks);
//            System.out.println("Percentage: " + percentage);
//
//            existing.setMarks(mcqMarks + codingMarks);
//
//            // Set pass/fail based on >=50%
//            if (percentage >= 50) {
//                existing.setStatus("PASS");
//            } else {
//                existing.setStatus("FAILED");
//            }
//
//            existing.setAnswers(objectMapper.writeValueAsString(allAnswers));
//            examscreenRepository.save(existing);
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        return "success";
//    }


    // Calculate marks
    @GetMapping("/result")
    public String calculateResult(@RequestParam String email,
                                  @RequestParam String languageName,
                                  Model model) {

        ExamScreen examScreen = examscreenRepository.findByEmailAndLanguageName(email, languageName);
        if (examScreen == null || examScreen.getAnswers() == null) {
            model.addAttribute("marks", 0);
            model.addAttribute("message", "No answers found!");
            return "result";
        }

        String answersJson = examScreen.getAnswers();
        ObjectMapper objectMapper = new ObjectMapper();
        List<Map<String,String>> userAnswers = new ArrayList<>();
        try {
            userAnswers = objectMapper.readValue(answersJson, new TypeReference<List<Map<String,String>>>(){});
        } catch(Exception e) { e.printStackTrace(); }

        int totalMarks = 0;

        if ("Java".equalsIgnoreCase(languageName)) {
            List<Mcq> mcqList = mcqRepository.findByLanguageName(languageName);
            totalMarks = calculateScore(mcqList, userAnswers);
        } else if ("Python".equalsIgnoreCase(languageName)) {
            List<PythonMcq> mcqList = pythonmcqRepository.findAll();
            totalMarks = calculateScore(mcqList, userAnswers);
        } else if ("React".equalsIgnoreCase(languageName)) {
            List<ReactMcq> mcqList = reactmcqRepository.findAll();
            totalMarks = calculateScore(mcqList, userAnswers);
        } else if ("Javascript".equalsIgnoreCase(languageName)) {
            List<JavascriptMcq> mcqList = javascriptmcqRepository.findAll();
            totalMarks = calculateScore(mcqList, userAnswers);
        }

        // Store calculated marks in DB
        examScreen.setMarks(totalMarks);
        examscreenRepository.save(examScreen);

        model.addAttribute("marks", totalMarks);
        model.addAttribute("languageName", languageName);
        return "result";
    }


    private <T> int calculateScore(List<T> mcqList, List<Map<String,String>> userAnswers) {
        int marks = 0;

        for(T mcq : mcqList) {
            String questionId = "";
            String correctOption = "";

            if(mcq instanceof Mcq) {
                questionId = String.valueOf(((Mcq)mcq).getId());
                correctOption = ((Mcq)mcq).getCorrectOption().trim();
            } else if(mcq instanceof PythonMcq) {
                questionId = String.valueOf(((PythonMcq)mcq).getId());
                correctOption = ((PythonMcq)mcq).getCorrectOption().trim();
            } else if(mcq instanceof ReactMcq) {
                questionId = String.valueOf(((ReactMcq)mcq).getId());
                correctOption = ((ReactMcq)mcq).getCorrectOption().trim();
            } else if(mcq instanceof JavascriptMcq) {
                questionId = String.valueOf(((JavascriptMcq)mcq).getId());
                correctOption = ((JavascriptMcq)mcq).getCorrectOption().trim();
            }

            for(Map<String,String> ans : userAnswers) {
                String userQid = ans.get("questionId").trim();
                String userAnswer = ans.get("answer").trim();

                if(userQid.equals(questionId) && userAnswer.equalsIgnoreCase(correctOption)) {
                    marks++;
                    break; // stop checking other answers for this question
                }
            }
        }

        return marks;
    }



    //exam screen post end
    
  
  

}
