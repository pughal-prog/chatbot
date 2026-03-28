import React from 'react';
import ChatWindow from './components/ChatWindow';
import './App.css';

function App() {
  return (
    <div className="app">
      <header>
        <h1>🤖 AI Chatbot</h1>
        <p>Powered by AWS Lex</p>
      </header>
      <ChatWindow />
    </div>
  );
}

export default App;
