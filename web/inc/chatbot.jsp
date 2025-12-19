<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Veggie Chatbot</title>
    <style>
        #chatbotBubble {
            position: fixed;
            bottom: 20px;
            right: 20px;
            width: 64px;
            height: 64px;
            background: #65c85f; 
            color: #fff;
            border-radius: 50%;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            cursor: pointer;
            z-index: 1000;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        #chatbotBubble:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.3);
        }

        #chatbotContainer {
            position: fixed;
            bottom: 92px;
            right: 20px;
            width: 340px;
            max-height: 480px;
            border-radius: 18px;
            background: #e9f7ef; 
            border: 2px solid #65c85f;
            box-shadow: 0 12px 28px rgba(0,0,0,0.25);
            display: none;
            flex-direction: column;
            overflow: hidden;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            color: #2c2c2c;
            z-index: 999;
        }

        #chatHeader {
            background: #65c85f;
            color: #fff;
            padding: 12px 14px;
            cursor: pointer;
            font-weight: 700;
            text-align: center;
            letter-spacing: 0.2px;
        }

        #chatBody {
            flex: 1;
            padding: 12px;
            overflow-y: auto;
            background: #f6fff6;
        }

        #chatInputContainer {
            display: flex;
            border-top: 1px solid #65c85f;
            background: #d9fdd3;
        }
        #userInput {
            flex: 1;
            padding: 10px 12px;
            border: none;
            outline: none;
            background: #fff;
            color: #2c2c2c;
            font-size: 14px;
        }
        
        #sendBtn, #voiceBtn {
            width: 60px;
            border: none;
            cursor: pointer;
            font-weight: 700;
            color: #fff;
        }
        
        #sendBtn { background: #65c85f; }
        #voiceBtn { background: #4CAF50; }
        #sendBtn:hover, #voiceBtn:hover { filter: brightness(0.95); }

        .msg {
            margin-bottom: 8px;
            line-height: 1.4;
            word-break: break-word;
        }
        .msg b { font-weight: 700; }
        .user { color: #007bff; }
        .bot { color: #2e8b57; } 

        .tip {
            display: inline-block;
            margin: 8px 0 4px;
            padding: 6px 8px;
            background: #e0f5e0;
            color: #2e8b57;
            border: 1px solid #65c85f;
            border-radius: 8px;
            font-size: 12px;
        }
    </style>
</head>
<body>

<!-- Trigger bubble -->
<div id="chatbotBubble" title="Mở Veggie Bot">🥦</div>

<!-- Chat window -->
<div id="chatbotContainer" aria-live="polite">
    <div id="chatHeader" title="Bấm để thu gọn">Veggie Bot</div>
    <div id="chatBody">
        <div class="msg bot"><b>Bot:</b> Chào bạn 🌱! Tôi là Bot tìm món chay. Nhập từ khóa (ví dụ: “bún xào”, “phở chay”, “cơm chay”, “súp chay”) hoặc lọc theo giá (ví dụ: “giá &lt; 50000”).</div>
        <div class="tip">Mẹo: nhập “còn hàng” để xem món đang còn.</div>
    </div>
    <div id="chatInputContainer">
        <input type="text" id="userInput" placeholder="Nhập hoặc nói món chay..." aria-label="Tin nhắn"/>
        <button id="sendBtn" aria-label="Gửi">Gửi</button>
        <button id="voiceBtn" aria-label="Nói">🎤</button>
    </div>
</div>

<script>
    const chatbotBubble = document.getElementById('chatbotBubble');
    const chatbotContainer = document.getElementById('chatbotContainer');
    const chatHeader = document.getElementById('chatHeader');
    const chatBody = document.getElementById('chatBody');
    const userInput = document.getElementById('userInput');
    const sendBtn = document.getElementById('sendBtn');
    const voiceBtn = document.getElementById('voiceBtn');

    // Mở chatbox
    chatbotBubble.addEventListener('click', () => {
        chatbotBubble.style.display = 'none';
        chatbotContainer.style.display = 'flex';
        userInput.focus();
    });

    // Đóng chatbox khi click header
    chatHeader.addEventListener('click', () => {
        chatbotContainer.style.display = 'none';
        chatbotBubble.style.display = 'flex';
    });

    // Đóng chatbox khi click ra ngoài (giữ nội dung)
    document.addEventListener('click', (event) => {
        if (chatbotContainer.style.display === 'flex') {
            const isClickInside = chatbotContainer.contains(event.target) || chatbotBubble.contains(event.target);
            if (!isClickInside) {
                chatbotContainer.style.display = 'none';
                chatbotBubble.style.display = 'flex';
            }
        }
    });

    function appendMessage(sender, message) {
        const msgDiv = document.createElement('div');
        msgDiv.className = 'msg ' + (sender === 'Bạn' ? 'user' : 'bot');
        msgDiv.innerHTML = '<b>' + sender + ':</b> ' + message;
        chatBody.appendChild(msgDiv);
        chatBody.scrollTop = chatBody.scrollHeight;
    }

    async function sendMessage() {
        const message = userInput.value.trim();
        if (message === '') return;

        appendMessage('Bạn', message);

        try {
            const res = await fetch('chatbot', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'message=' + encodeURIComponent(message)
            });
            const data = await res.json();
            appendMessage('Bot', data.reply);
            speak(data.reply); 
        } catch (e) {
            appendMessage('Bot', 'Xin lỗi, có lỗi xảy ra. Vui lòng thử lại sau.');
        }

        userInput.value = '';
        userInput.focus();
    }

    sendBtn.addEventListener('click', sendMessage);
    userInput.addEventListener('keypress', (e) => {
        if (e.key === 'Enter') sendMessage();
    });

    // Voice input (Web Speech API)
    const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
    if (SpeechRecognition) {
        const recognition = new SpeechRecognition();
        recognition.lang = 'vi-VN';
        recognition.continuous = false;

        voiceBtn.addEventListener('click', () => {
            voiceBtn.style.background = '#2e8b57'; 
            recognition.start();
        });

        recognition.onresult = (e) => {
            const transcript = e.results[0][0].transcript;
            userInput.value = transcript;
            sendBtn.click();
        };

        recognition.onend = () => {
            voiceBtn.style.background = '#4CAF50'; 
        };
    } else {
        // Ẩn nút nếu trình duyệt không hỗ trợ
        voiceBtn.style.display = 'none';
    }

    function speak(text) {
    const utter = new SpeechSynthesisUtterance(text);
    utter.lang = 'vi-VN';
    utter.rate = 1;
    utter.pitch = 1;

    const voices = speechSynthesis.getVoices();
    const vietnameseVoice = voices.find(v => v.lang.toLowerCase().startsWith("vi"));
    if (vietnameseVoice) {
        utter.voice = vietnameseVoice;
    }

    speechSynthesis.speak(utter);
}

speechSynthesis.onvoiceschanged = () => {
    console.log("Danh sách giọng:", speechSynthesis.getVoices());
};

</script>

</body>
</html>
