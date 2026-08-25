FROM tomcat:10.1-jdk21-openjdk

# 1. Xóa app mặc định
RUN rm -rf /usr/local/tomcat/webapps/*

# 2. Copy toàn bộ thư mục web vào ROOT
COPY web/ /usr/local/tomcat/webapps/ROOT/

# 3. Copy mã nguồn src và biên dịchServlet bằng thư viện Servlet-API của Tomcat 10
COPY src/ /tmp/src/
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    javac -encoding UTF-8 \
    -cp "/usr/local/tomcat/lib/servlet-api.jar" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
    $(find /tmp/src -name "*.java")

EXPOSE 8080
CMD ["catalina.sh", "run"]
