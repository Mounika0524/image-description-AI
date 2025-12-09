## 📸 Image Description AI (Spring Boot + JSP + OpenAI GPT-Vision)
This is a simple AI Image Description Application built using Spring Boot, JSP, and OpenAI GPT-Vision API.
It allows users to upload an image and automatically generates a meaningful natural-language description.

## 🌟 Overview
Image Description AI is a simple and powerful Spring Boot application that allows users to upload any image and receive a detailed textual description.
It uses Google Gemini Vision through Spring AI to analyze the image and generate meaningful captions about:
- Objects
- Environment / scene
- Activities
- Context
### ✅ This project includes:
- A clean JSP-based UI
- A backend powered by Spring MVC + Spring AI
- Support for multipart image uploads
## 🚀 Features
- Upload an image (JPG / PNG)
- AI Description generated using GPT-Vision
- Base64 image conversion
- Simple JSP UI
- Clean Controller + Service structure
- Supports large images with proper configuration

## 📦 Dependencies
### Core Dependencies
- spring-boot-starter-web
- spring-boot-starter-tomcat
- spring-boot-starter-validation

### AI Dependencies
- spring-ai-google-spring-boot-starter (Gemini Vision)

## 📂Project Structure
- Controller Layer (`Handles HTTP requests`)
- Service Layer (`AI logic + Image processing`)
- JSP Pages (`UI for uploading image & viewing description`)
- Configuration (`application.properties with API key`)

 ```
image-description-AI/
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── codegnan/
│   │   │           ├── ImageDescriptionAIApplication.java
│   │   │           ├── controller/
│   │   │           │     ├── HomeController.java
│   │   │           │     └── ImageDescriptionController.java
│   │   │           └── service/
│   │   │                 └── ImageDescriptionService.java
│   │   │
│   │   ├── resources/
│   │   │   ├── static/
│   │   │   ├── templates/
│   │   │   └── application.properties
│   │   │
│   │   └── webapp/
│   │        └── WEB-INF/
│   │              └── view/
│   │                   └── image-describer.jsp
│   │
│   └── test/
│       └── java/
│
├── pom.xml
```
## ⚙️ Configuration
### application.properties
server.port=8080

spring.mvc.view.prefix=/WEB-INF/view/

spring.mvc.view.suffix=.jsp

spring.ai.google.genai.api-key=YOUR_API_KEY

spring.ai.google.genai.model=gemini-1.5-flash

spring.servlet.multipart.max-file-size=20MB

spring.servlet.multipart.max-request-size=20MB

## 🔍 How It Works
1. User uploads an image from the JSP page
2. Image is converted into Base64 format
3. The Base64 image is sent to Google Gemini Vision Model through Spring AI
4. Model generates a detailed description of the image
5. Description is displayed on the JSP page

## ▶️ Running the Project
### 1. Clone the repository
```
git clone https://github.com/your-repo/Image-Description-AI.git

cd Image-Description-AI
```
### 2. Build and Run
```
mvn spring-boot:run
```

## 🌐 Access the App
### UI (Upload & Describe)
```
http://localhost:8080/image-describer
```

## 📡 Endpoint
### POST /describe
Accepts an image file and returns the AI-generated description as text.

## 🖼️ Output Example
### ✨ AI-Generated Description:
`A brown dog sitting on the grass and looking toward the camera.`

  
