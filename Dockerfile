FROM tomcat:10.1-jdk21-openjdk

# 1. Xóa toàn bộ ứng dụng mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# 2. Copy toàn bộ giao diện tĩnh (HTML, JSP, CSS, images) vào thư mục ROOT
COPY web/ /usr/local/tomcat/webapps/ROOT/

# 3. Copy toàn bộ các file .class (đã build chuẩn JDK 21) vào WEB-INF/classes
COPY out/production/* /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/

EXPOSE 8080
CMD ["catalina.sh", "run"]
