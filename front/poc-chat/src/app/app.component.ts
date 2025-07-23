import { Component, OnInit } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { Message, MessageService } from './service/message.service';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrl: './app.component.scss',
})
export class AppComponent implements OnInit {
  title = 'poc-chat';
  currentView: 'client' | 'support' = 'client';
  clientMessage: string = '';
  supportMessage: string = '';
  messages: Message[] = [];
  constructor(private messageservice: MessageService) {}

  ngOnInit(): void {
    this.messageservice.getMessages().subscribe({
      next: (msgs) => (this.messages = msgs),
      error: (err) =>
        console.error('Erreur lors du chargement des messages :', err),
    });
  }

  send(author: string, content: string) {
    this.messageservice.sendMessage(author, content).subscribe({
      next: (newMsg) => {
        this.messages.push(newMsg);
        if (author === 'client') this.clientMessage = '';
        else this.supportMessage = '';
      },
      error: (err) => console.error('Erreur lors de l’envoi du message :', err),
    });
  }

  setView(view: 'client' | 'support') {
    this.currentView = view;
  }
}
