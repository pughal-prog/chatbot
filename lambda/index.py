import json
import boto3
import os

dynamodb = boto3.resource('dynamodb', region_name=os.environ.get('AWS_REGION', 'us-east-1'))

def close(session_attributes, fulfillment_state, message):
    return {
        'sessionState': {
            'sessionAttributes': session_attributes,
            'dialogAction': { 'type': 'Close' },
            'intent': { 'name': 'FulfillIntent', 'state': fulfillment_state }
        },
        'messages': [{ 'contentType': 'PlainText', 'content': message }]
    }

def handle_greeting(intent_request):
    return close({}, 'Fulfilled', 'Hello! I am your AI assistant. How can I help you today?')

def handle_help(intent_request):
    return close({}, 'Fulfilled', 'I can help you with: 1) General questions 2) Product info 3) Support requests.')

def handle_fallback(intent_request):
    return close({}, 'Fulfilled', 'I am sorry, I did not understand. Could you rephrase that?')

def lambda_handler(event, context):
    print('Event:', json.dumps(event))

    intent_name = event.get('sessionState', {}).get('intent', {}).get('name', '')

    handlers = {
        'GreetingIntent': handle_greeting,
        'HelpIntent':     handle_help,
        'FallbackIntent': handle_fallback,
    }

    handler = handlers.get(intent_name, handle_fallback)
    return handler(event)
