import { Component, OnInit } from '@angular/core';
import { interval, switchMap } from 'rxjs';
import { Message, MessageService } from '../service/message.service';

@Component({
  selector: 'app-chat',
  templateUrl: './chat.component.html',
  //styleUrl: './chat.component.css',
})
export class ChatComponent implements OnInit {
  messages: Message[] = [];
  constructor(private messageService: MessageService) {}

  ngOnInit() {
    interval(2000)
      .pipe(switchMap(() => this.messageService.getMessages()))
      .subscribe((messages) => (this.messages = messages));
  }
}
