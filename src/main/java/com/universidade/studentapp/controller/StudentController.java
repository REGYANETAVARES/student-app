package com.universidade.studentapp.controller;

import com.universidade.studentapp.model.Student;
import com.universidade.studentapp.service.StudentService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/students")
public class StudentController {

    private final StudentService service;

    public StudentController(StudentService service) {
        this.service = service;
    }

    // ── Listar todos / busca ──────────────────────
    @GetMapping
    public String list(@RequestParam(required = false) String search, Model model) {
        model.addAttribute("students", service.search(search));
        model.addAttribute("search", search);
        return "students/list";
    }

    // ── Formulário: novo aluno ────────────────────
    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("student", new Student());
        return "students/form";
    }

    // ── Salvar novo aluno ─────────────────────────
    @PostMapping
    public String save(@Valid @ModelAttribute Student student,
                       BindingResult result, Model model) {
        if (result.hasErrors()) {
            return "students/form";
        }
        service.save(student);
        return "redirect:/students";
    }

    // ── Formulário: editar aluno ──────────────────
    @GetMapping("/{id}/edit")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("student", service.findById(id));
        return "students/form";
    }

    // ── Atualizar aluno ───────────────────────────
    @PostMapping("/{id}")
    public String update(@PathVariable Long id,
                         @Valid @ModelAttribute Student student,
                         BindingResult result) {
        if (result.hasErrors()) {
            return "students/form";
        }
        student.setId(id);
        service.save(student);
        return "redirect:/students";
    }

    // ── Excluir aluno ─────────────────────────────
    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/students";
    }
}
