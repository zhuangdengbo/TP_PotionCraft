# 使用nginx官方镜像作为基础镜像
FROM nginx:alpine

# 复制HTML文件到nginx的默认目录
COPY index.html /usr/share/nginx/html/

# 暴露端口80
EXPOSE 80

# nginx会自动启动，无需额外的CMD命令
