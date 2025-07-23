package com.openclassrooms.poc_chat.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.openclassrooms.poc_chat.models.Message;
import com.openclassrooms.poc_chat.repository.MessageRepository;

@RestController
@RequestMapping("/api/messages")
@CrossOrigin(origins = "*")
public class MessageController {

    @Autowired
    private MessageRepository messageRepo;

    @GetMapping
    public List<Message> getMessages() {
        return messageRepo.findAllByOrderByCreatedAtAsc();
    }

    @PostMapping
    public Message postMessage(@RequestBody Message msg) {
        return messageRepo.save(msg);
    }
}
