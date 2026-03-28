const mongoose = require('mongoose');

const chatSchema = new mongoose.Schema({
  sessionId: { type: String, required: true },
  userMessage:  { type: String, required: true },
  botResponse:  { type: String, required: true },
  intent:       { type: String, default: 'Unknown' },
  timestamp:    { type: Date, default: Date.now }
});

module.exports = mongoose.model('Chat', chatSchema);
