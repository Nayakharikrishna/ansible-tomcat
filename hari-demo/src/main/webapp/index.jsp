```jsp
<%@ page import="java.time.LocalDateTime,java.time.format.DateTimeFormatter" %>
<%
    String deployTime = LocalDateTime.now()
        .format(DateTimeFormatter.ofPattern("dd MMM yyyy | HH:mm:ss"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Hari | Cloud Engineering</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #080d1b;
    color: #ffffff;
    min-height: 100vh;
    overflow-x: hidden;
}

body::before {
    content: "";
    position: fixed;
    width: 600px;
    height: 600px;
    background: #1748a8;
    filter: blur(180px);
    opacity: 0.22;
    top: -250px;
    left: -150px;
    z-index: -1;
}

body::after {
    content: "";
    position: fixed;
    width: 500px;
    height: 500px;
    background: #7625b9;
    filter: blur(180px);
    opacity: 0.18;
    bottom: -200px;
    right: -100px;
    z-index: -1;
}

.container {
    max-width: 1100px;
    margin: auto;
    padding: 35px 25px;
}

nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding-bottom: 35px;
    border-bottom: 1px solid #263047;
}

.logo {
    font-size: 21px;
    font-weight: 800;
    letter-spacing: 2px;
}

.logo span {
    color: #42c8ff;
}

.nav-status {
    color: #65f5a3;
    font-size: 13px;
    letter-spacing: 1px;
}

.hero {
    text-align: center;
    padding: 90px 10px 65px;
}

.tag {
    display: inline-block;
    padding: 9px 18px;
    border: 1px solid #285b9e;
    border-radius: 30px;
    color: #69ceff;
    font-size: 12px;
    letter-spacing: 2px;
    margin-bottom: 28px;
}

h1 {
    font-size: clamp(38px, 7vw, 72px);
    font-weight: 800;
    line-height: 1.12;
    background: linear-gradient(90deg, #ffffff, #61caff, #a58aff);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.hero p {
    max-width: 650px;
    margin: 25px auto;
    color: #a7b3ca;
    font-size: 17px;
    line-height: 1.8;
}

.hero strong {
    color: #ffffff;
}

.button {
    display: inline-block;
    margin-top: 18px;
    padding: 14px 28px;
    background: linear-gradient(90deg, #1479e9, #7655e8);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: 600;
    box-shadow: 0 8px 30px #2258a655;
    transition: 0.3s;
}

.button:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 35px #397be988;
}

.section-title {
    font-size: 23px;
    margin-bottom: 25px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 18px;
}

.card {
    background: linear-gradient(145deg, #151f35, #10182a);
    border: 1px solid #293750;
    padding: 25px;
    border-radius: 15px;
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-6px);
    border-color: #4b9fff;
}

.icon {
    font-size: 30px;
    margin-bottom: 18px;
}

.card h3 {
    font-size: 17px;
    margin-bottom: 10px;
}

.card p {
    color: #9eabc1;
    font-size: 13px;
    line-height: 1.7;
}

.pipeline {
    margin-top: 65px;
}

.steps {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
    gap: 12px;
}

.step {
    text-align: center;
    padding: 20px 10px;
    background: #121d30;
    border: 1px solid #263c58;
    border-radius: 12px;
}

.step span {
    display: block;
    color: #5bc9ff;
    font-size: 25px;
    margin-bottom: 10px;
}

.step h4 {
    font-size: 13px;
    letter-spacing: 1px;
}

.deployment {
    margin-top: 60px;
    padding: 30px;
    border-radius: 15px;
    background: linear-gradient(110deg, #102b2a, #112338);
    border: 1px solid #27665a;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 20px;
}

.deployment h3 {
    margin-bottom: 8px;
}

.deployment p {
    color: #a7c9c1;
    font-size: 13px;
}

.live {
    color: #64f5a5;
    font-weight: 700;
    font-size: 13px;
    letter-spacing: 1px;
}

.dot {
    display: inline-block;
    width: 9px;
    height: 9px;
    background: #4cf59b;
    border-radius: 50%;
    margin-right: 8px;
    box-shadow: 0 0 12px #4cf59b;
    animation: pulse 1.5s infinite;
}

@keyframes pulse {
    50% { opacity: 0.3; }
}

footer {
    text-align: center;
    border-top: 1px solid #263047;
    margin-top: 70px;
    padding: 25px 10px;
    color: #8190a9;
    font-size: 13px;
    line-height: 2;
}

footer span {
    color: #56c9ff;
}

@media(max-width: 600px) {
    .hero { padding-top: 65px; }
    nav { gap: 15px; }
    .deployment { align-items: flex-start; }
}
</style>
</head>

<body>

<div class="container">

<nav>
    <div class="logo">HARI<span>/</span>ENGINEERING</div>
    <div class="nav-status">● SYSTEM ONLINE</div>
</nav>

<section class="hero">
    <div class="tag">CLOUD ENGINEERING / DEVOPS</div>

    <h1>BUILD. AUTOMATE.<br>DEPLOY. SCALE.</h1>

    <p>
        Welcome to my cloud engineering playground.
        Where <strong>automation meets innovation</strong>
        and every deployment moves ideas into reality.
    </p>

    <a href="#technology" class="button">Explore My Tech Stack ↗</a>
</section>

<section id="technology">
    <h2 class="section-title">⚡ Powered By Technology</h2>

    <div class="cards">

        <div class="card">
            <div class="icon">☁️</div>
            <h3>Amazon Web Services</h3>
            <p>Cloud infrastructure, EC2, VPC, IAM and scalable environments.</p>
        </div>

        <div class="card">
            <div class="icon">♾️</div>
            <h3>Jenkins CI/CD</h3>
            <p>Automated build, integration and continuous delivery pipelines.</p>
        </div>

        <div class="card">
            <div class="icon">⚙️</div>
            <h3>Ansible Automation</h3>
            <p>Configuration management and automated application deployment.</p>
        </div>

        <div class="card">
            <div class="icon">📦</div>
            <h3>Apache Maven</h3>
            <p>Java application compilation, packaging and WAR artifact generation.</p>
        </div>

        <div class="card">
            <div class="icon">🚀</div>
            <h3>Apache Tomcat</h3>
            <p>Java web application hosting and runtime deployment.</p>
        </div>

        <div class="card">
            <div class="icon">🐳</div>
            <h3>Containers & Kubernetes</h3>
            <p>Containerization, orchestration and cloud-native infrastructure.</p>
        </div>

    </div>
</section>

<section class="pipeline">
    <h2 class="section-title">⚡ Deployment Pipeline</h2>

    <div class="steps">
        <div class="step"><span>01</span><h4>GITHUB</h4></div>
        <div class="step"><span>02</span><h4>JENKINS</h4></div>
        <div class="step"><span>03</span><h4>MAVEN BUILD</h4></div>
        <div class="step"><span>04</span><h4>ANSIBLE</h4></div>
        <div class="step"><span>05</span><h4>TOMCAT</h4></div>
    </div>
</section>

<section class="deployment">
    <div>
        <h3>Deployment Status</h3>
        <p>Java web application successfully deployed through CI/CD automation.</p>
    </div>

    <div class="live"><span class="dot"></span>APPLICATION ONLINE</div>
</section>

<footer>
    <p>DEPLOYED WITH PASSION. AUTOMATED WITH PRECISION.</p>
    <p>Built by <span>Hari Krishna</span> | Cloud & DevOps Engineering</p>
    <p>Deployment timestamp: <%= deployTime %></p>
</footer>

</div>
</body>
</html>
```
