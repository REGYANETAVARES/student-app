package com.universidade.studentapp.service;

import com.universidade.studentapp.model.Student;
import com.universidade.studentapp.repository.StudentRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class StudentService {

    private final StudentRepository repository;

    public StudentService(StudentRepository repository) {
        this.repository = repository;
    }

    public List<Student> findAll() {
        return repository.findAll();
    }

    public Student findById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Aluno não encontrado: " + id));
    }

    public Student save(Student student) {
        return repository.save(student);
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }

    public List<Student> search(String name) {
        if (name == null || name.isBlank()) return findAll();
        return repository.findByNameContainingIgnoreCase(name);
    }
}
