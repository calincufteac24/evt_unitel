import { createChat } from 'https://cdn.jsdelivr.net/npm/@n8n/chat/dist/chat.bundle.es.js';

document.addEventListener('DOMContentLoaded', function() {
  createChat({
    webhookUrl: 'https://ai.eventya.net/webhook/WEBHOOK_ID/chat',
    showWelcomeScreen: false,
    target: '#chatbot',
    defaultLanguage: 'ro',
    loadPreviousSession: false,
    initialMessages: [
      'Salutare 👋, cu ce te pot ajuta?'
    ],
    i18n: {
      ro: {
        title: 'Chatbot',
        subtitle: "Cu ce te pot ajuta?",
        getStarted: 'Incepe',
        inputPlaceholder: 'Scrie un mesaj...',
      },
    },
  });
});