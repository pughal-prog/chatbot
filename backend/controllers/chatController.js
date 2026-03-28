const { LexRuntimeV2Client, RecognizeTextCommand } = require('@aws-sdk/client-lex-runtime-v2');
const { v4: uuidv4 } = require('uuid');
const Chat = require('../models/Chat');

const lexClient = new LexRuntimeV2Client({ region: process.env.AWS_REGION || 'us-east-1' });

const sendMessage = async (req, res) => {
  const { message, sessionId } = req.body;

  if (!message) return res.status(400).json({ error: 'Message is required' });

  const session = sessionId || uuidv4();

  try {
    const command = new RecognizeTextCommand({
      botId:      process.env.LEX_BOT_ID,
      botAliasId: process.env.LEX_BOT_ALIAS_ID,
      localeId:   'en_US',
      sessionId:  session,
      text:       message
    });

    const lexResponse = await lexClient.send(command);
    const botMessage = lexResponse.messages?.[0]?.content || 'Sorry, I did not understand that.';
    const intent = lexResponse.sessionState?.intent?.name || 'Unknown';

    await Chat.create({ sessionId: session, userMessage: message, botResponse: botMessage, intent });

    res.json({ reply: botMessage, sessionId: session, intent });
  } catch (err) {
    console.error('Lex error:', err.message);
    res.status(500).json({ error: 'Chatbot service unavailable' });
  }
};

const getHistory = async (req, res) => {
  const { sessionId } = req.params;
  try {
    const history = await Chat.find({ sessionId }).sort({ timestamp: 1 });
    res.json(history);
  } catch (err) {
    res.status(500).json({ error: 'Failed to fetch history' });
  }
};

module.exports = { sendMessage, getHistory };
