import React from 'react';

function Message({ sender, text }) {
  return (
    <div className={`message ${sender}`}>
      <span className="bubble">{text}</span>
    </div>
  );
}

export default Message;
