# 使用Python 3.11官方镜像作为基础镜像
FROM python:3.11-slim

# 设置工作目录
WORKDIR /app

# 复制requirements.txt文件（如果存在）
# COPY requirements.txt .

# 安装Python依赖
RUN pip install flask flask-cors

# 复制应用代码
COPY app.py .

# 暴露端口80
EXPOSE 80

# 设置环境变量
ENV FLASK_APP=app.py
ENV FLASK_ENV=production

# 启动命令
CMD ["python", "app.py"]
