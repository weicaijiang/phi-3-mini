FROM ubuntu:24.04

# 设置非交互式安装以避免提示
ENV DEBIAN_FRONTEND=noninteractive

# 安装系统依赖
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    build-essential \
    cmake \
    git \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# 下载并编译 llama.cpp
WORKDIR /app
RUN wget https://github.com/ggerganov/llama.cpp/archive/refs/tags/b2910.tar.gz -O llama.cpp.tar.gz \
    && tar -xzf llama.cpp.tar.gz \
    && cd llama.cpp-b2910 \
    && mkdir build \
    && cd build \
    && cmake .. -DLLAMA_CUBLAS=OFF -DLLAMA_CLBLAST=OFF -DLLAMA_METAL=OFF \
    && make -j$(nproc) server \
    && cp bin/server /usr/local/bin/llama-server \
    && cd /app \
    && rm -rf llama.cpp-b2910 llama.cpp.tar.gz

# 创建工作目录
WORKDIR /app
RUN mkdir -p models

# 暴露端口
EXPOSE 8080

# 启动命令
CMD ["llama-server", "--host", "0.0.0.0", "--port", "8080"]