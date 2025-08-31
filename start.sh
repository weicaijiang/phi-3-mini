#!/bin/bash

echo "🐋 构建Ubuntu 24.04基础的Phi-3 API镜像..."

# 检查模型文件
if [ ! -f "./models/phi-3-mini-4k-instruct.Q4_K_M.gguf" ]; then
    echo "❌ 错误：请先手动下载模型文件"
    echo "📥 下载地址: https://huggingface.co/TheBloke/Phi-3-mini-4k-instruct-GGUF"
    echo "💾 下载文件: phi-3-mini-4k-instruct.Q4_K_M.gguf"
    exit 1
fi

echo "✅ 模型文件已就绪"
echo "🔨 开始构建Docker镜像..."

# 构建镜像
docker-compose build

echo "✅ 镜像构建完成!"
echo "🚀 启动服务..."

# 启动服务
docker-compose up -d

echo "⏳ 服务启动中，等待25秒..."
sleep 25

echo "🎉 Ubuntu 24.04 Phi-3 API服务已启动!"
echo "🌐 API地址: http://localhost:${HOST_PORT}"
echo "📊 测试服务状态:"
curl -s http://localhost:${HOST_PORT}/health | grep status || echo "请稍后重试健康检查"

echo ""
echo "💡 常用命令:"
echo "查看日志: docker-compose logs -f"
echo "停止服务: docker-compose down"
echo "重启服务: docker-compose restart"