package com.universidade.studentapp.repository;

import com.universidade.studentapp.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    // Busca por nome (contém, ignora maiúsculas/minúsculas)
    List<Student> findByNameContainingIgnoreCase(String name);

    // Busca por cidade
    List<Student> findByCityIgnoreCase(String city);
}
