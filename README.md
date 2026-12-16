# Maven WAR Web Page for Tomcat

A simple Java web application packaged as a WAR file with Maven, made to practise building
and deploying to Apache Tomcat (locally or on an AWS EC2 server).

The page is a styled JSP that also shows live server details: the current server time, the
Java version and the operating system it is running on. That makes it easy to confirm which
server and JVM a deployment landed on.

<!-- TODO(Densil): add a screenshot of the page running on Tomcat. -->

## Tech stack

| Part | Technology |
| --- | --- |
| Language | Java 8 or later |
| Web | JSP, Servlet 4.0 (`web.xml`) |
| Build | Maven, `war` packaging (`maven-war-plugin` 3.4) |
| Server | Apache Tomcat 9 |

## Project structure

```
pom.xml                       # packaging war, final name Simple-Webapp
src/main/webapp
├── index.jsp                 # the page, with server time, Java version and OS
└── WEB-INF/web.xml           # deployment descriptor
```

## Build

```bash
git clone https://github.com/densilraja/war-Static-Webpage.git
cd war-Static-Webpage
mvn clean package
```

This creates `target/Simple-Webapp.war`.

## Deploy to Tomcat

1. Install Java and Tomcat 9 (for example on an EC2 Ubuntu instance).
2. Copy the WAR into Tomcat's `webapps` folder:
   ```bash
   cp target/Simple-Webapp.war <tomcat-home>/webapps/
   ```
3. Start Tomcat if it isn't running:
   ```bash
   <tomcat-home>/bin/startup.sh
   ```
4. Open `http://<server>:8080/Simple-Webapp/`.

On EC2, allow inbound TCP 8080 in the instance's security group.

## Related

- [DevOps-Notes](https://github.com/densilraja/DevOps-Notes): Linux and Docker notes, including installing Tomcat on EC2
