import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface Message {
  author: string;
  content: string;
}

@Injectable({ providedIn: 'root' })
export class MessageService {
  constructor(private http: HttpClient) {}

  getMessages(): Observable<Message[]> {
    return this.http.get<Message[]>('/api/messages');
  }

  sendMessage(author: string, content: string): Observable<Message> {
    return this.http.post<Message>('/api/messages', { author, content });
  }
}
