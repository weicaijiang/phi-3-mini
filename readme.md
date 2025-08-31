docker-compose -f docker-compose.cpu.yml up -d

使用Completion接口（传统方式）
curl http://localhost:8000/v1/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "phi-3-mini",
    "prompt": "解释一下人工智能",
    "max_tokens": 150,
    "temperature": 0.7,
    "top_p": 0.9
  }'

使用ChatCompletion接口（推荐）
  curl http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "phi-3-mini",
    "messages": [
      {"role": "system", "content": "你是一个有帮助的AI助手"},
      {"role": "user", "content": "你好，请介绍一下你自己"}
    ],
    "max_tokens": 200,
    "temperature": 0.7
  }'

流式输出（Streaming）
  curl http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "phi-3-mini",
    "messages": [
      {"role": "user", "content": "写一个Python函数计算斐波那契数列"}
    ],
    "max_tokens": 300,
    "stream": true
  }'

查看可用的模型
curl http://localhost:8000/v1/models