@echo off
set "JAVA_HOME=C:\Users\MY PC\AppData\Local\Programs\Eclipse Adoptium\jdk-25.0.3.9-hotspot"
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "KEYCLOAK_ENABLED=false"
cd /d "C:\Users\MY PC\Downloads\GreenField-FarmCare\backend"
mvn spring-boot:run > backend.log 2>&1
