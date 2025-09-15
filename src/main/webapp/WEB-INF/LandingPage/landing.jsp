<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bread Manufacturing Order Management System</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0d0c40, #2a0d5f);
            color: #fff;
            overflow-x: hidden;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
            background: rgba(0, 0, 0, 0.2);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        header h1 {
            font-size: 20px;
            font-weight: bold;
        }

        nav a {
            margin-left: 20px;
            text-decoration: none;
            color: #fff;
            font-weight: 500;
            transition: color 0.3s;
        }

        nav a:hover {
            color: #6c63ff;
        }

        section {
            padding: 80px 60px;
        }

        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }

        .hero-text {
            max-width: 600px;
            animation: fadeUp 1s ease-in-out;
        }

        .hero-text h2 {
            font-size: 42px;
            font-weight: bold;
            line-height: 1.2;
        }

        .hero-text h2 span {
            color: #6c63ff;
        }

        .hero-text p {
            margin-top: 20px;
            font-size: 16px;
            color: #cfcfcf;
            line-height: 1.5;
        }

        .buttons {
            margin-top: 30px;
        }

        .btn {
            padding: 12px 28px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #6c63ff, #836fff);
            color: #fff;
            margin-right: 15px;
        }

        .btn-primary:hover {
            transform: scale(1.05);
            background: linear-gradient(135deg, #5949f1, #6c63ff);
        }

        .btn-secondary {
            background: #fff;
            color: #333;
        }

        .btn-secondary:hover {
            transform: scale(1.05);
            background: #ddd;
        }

        .hero-image {
            max-width: 500px;
            animation: fadeRight 1.2s ease-in-out;
        }

        .hero-image img {
            width: 100%;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            transition: transform 0.4s ease;
        }

        .hero-image img:hover {
            transform: scale(1.05) rotate(-2deg);
        }

        /* Features & Benefits */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }

        .card {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 16px;
            text-align: center;
            transition: transform 0.3s ease, background 0.3s ease;
        }

        .card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.2);
        }

        .card h3 {
            color: #6c63ff;
            margin-bottom: 10px;
        }

        /* About Section */
        .about {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 40px;
        }

        .about img {
            max-width: 400px;
            border-radius: 16px;
            animation: fadeLeft 1.2s ease-in-out;
        }

        /* Contact Section */
        .contact {
            text-align: center;
        }

        .contact input, .contact textarea {
            width: 60%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: none;
            outline: none;
        }

        .contact button {
            margin-top: 20px;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: rgba(0,0,0,0.3);
        }

        /* Animations */
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeRight {
            from { opacity: 0; transform: translateX(60px); }
            to { opacity: 1; transform: translateX(0); }
        }

        @keyframes fadeLeft {
            from { opacity: 0; transform: translateX(-60px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .reveal {
            opacity: 0;
            transform: translateY(50px);
            transition: all 0.8s ease;
        }

        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }
        
      /* Hero Image Live Animation */
.hero-image {
    max-width: 450px;   /* reduced from 650px */
    animation: floatImage 5s ease-in-out infinite;
}

.hero-image img {
    width: 100%;
    border-radius: 20px;
    box-shadow: 0 12px 30px rgba(0,0,0,0.4);
    animation: pulseImage 6s ease-in-out infinite;
    transition: transform 0.4s ease, box-shadow 0.4s ease;
}

/* Float effect */
@keyframes floatImage {
    0%   { transform: translateY(0px); }
    50%  { transform: translateY(-12px); }
    100% { transform: translateY(0px); }
}

/* Pulse effect */
@keyframes pulseImage {
    0%   { transform: scale(1); }
    50%  { transform: scale(1.03); }
    100% { transform: scale(1); }
}

/* Responsive: smaller screens */
@media (max-width: 768px) {
    .hero-image {
        max-width: 300px;  /* smaller on tablets/mobiles */
        margin: 20px auto;
    }
}
/* Buttons Styling */
.btn {
    padding: 14px 32px;
    border-radius: 50px;
    font-size: 17px;
    font-weight: 600;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
}

.btn-primary {
    background: linear-gradient(135deg, #6c63ff, #9a67ff);
    color: #fff;
    margin-right: 20px;
    box-shadow: 0 6px 15px rgba(108,99,255,0.4);
}

.btn-primary:hover {
    background: linear-gradient(135deg, #5949f1, #7a42ff);
    transform: translateY(-4px) scale(1.05);
    box-shadow: 0 10px 25px rgba(108,99,255,0.6);
}

/* Cool ripple hover effect */
.btn-primary::after, .btn-secondary::after {
    content: "";
    position: absolute;
    left: 50%;
    top: 50%;
    width: 0;
    height: 0;
    background: rgba(255,255,255,0.3);
    border-radius: 50%;
    transform: translate(-50%, -50%);
    transition: width 0.6s ease, height 0.6s ease;
}

.btn-primary:hover::after, .btn-secondary:hover::after {
    width: 300%;
    height: 300%;
}

/* Secondary Button */
.btn-secondary {
    background: #fff;
    color: #333;
    border: 2px solid #ddd;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

.btn-secondary:hover {
    background: #f2f2f2;
    color: #000;
    transform: translateY(-4px) scale(1.05);
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}

body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #0d0c40, #2a0d5f);
    color: #fff;
    overflow-x: hidden;
    line-height: 1.6;
}

/* Header */
header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 18px 50px;
    background: rgba(0, 0, 0, 0.25);
    position: sticky;
    top: 0;
    z-index: 1000;
}

header h1 {
    font-size: 22px;
    font-weight: 700;
    color: #fff;
}

nav a {
    margin-left: 25px;
    text-decoration: none;
    color: #fff;
    font-weight: 500;
    transition: color 0.3s;
}

nav a:hover {
    color: #6c63ff;
}

/* Sections */
section {
    padding: 80px 10%;
}

/* Hero Section */
.hero {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 50px;
}

.hero-text {
    flex: 1;
    min-width: 300px;
    animation: fadeUp 1s ease-in-out;
}

.hero-text h2 {
    font-size: 48px;
    font-weight: 800;
    line-height: 1.2;
    margin-bottom: 20px;
}

.hero-text h2 span {
    color: #6c63ff;
}

.hero-text p {
    font-size: 18px;
    color: #dcdcdc;
    margin-bottom: 30px;
}

/* Buttons */
.buttons {
    display: flex;
    gap: 15px;
    flex-wrap: wrap;
}

.btn {
    padding: 14px 30px;
    border-radius: 50px;
    font-size: 16px;
    font-weight: 600;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
}

.btn-primary {
    background: linear-gradient(135deg, #6c63ff, #9a67ff);
    color: #fff;
    box-shadow: 0 6px 15px rgba(108,99,255,0.4);
}

.btn-primary:hover {
    background: linear-gradient(135deg, #5949f1, #7a42ff);
    transform: translateY(-4px) scale(1.05);
    box-shadow: 0 10px 25px rgba(108,99,255,0.6);
}

.btn-secondary {
    background: #fff;
    color: #333;
    border: 2px solid #eee;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

.btn-secondary:hover {
    background: #f7f7f7;
    transform: translateY(-4px) scale(1.05);
}

/* Hero Image */
.hero-image {
    flex: 1;
    min-width: 280px;
    display: flex;
    justify-content: center;
}

.hero-image img {
    max-width: 420px;
    width: 100%;
    border-radius: 20px;
    box-shadow: 0 12px 30px rgba(0,0,0,0.4);
    animation: floatImage 5s ease-in-out infinite;
}

/* Cards Grid */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 30px;
    margin-top: 40px;
}

.card {
    background: rgba(255, 255, 255, 0.08);
    padding: 30px;
    border-radius: 16px;
    text-align: center;
    transition: all 0.3s ease;
    box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    min-height: 220px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.card:hover {
    transform: translateY(-8px);
    background: rgba(255, 255, 255, 0.15);
}

.card h3 {
    color: #6c63ff;
    margin-bottom: 12px;
    font-size: 20px;
}

.card p {
    font-size: 15px;
    color: #e6e6e6;
}

/* About Section */
.about {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 50px;
}

.ab


    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <h1>🍞 Bread Order Hub</h1>
        <nav>
            <a href="#features">Features</a>
            <a href="#benefits">Benefits</a>
            <a href="#about">About</a>
            <a href="#contact">Contact</a>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-text">
            <h2>Your Complete <span>Order Journey</span><br>in One Platform</h2>
            <p>Streamline bread manufacturing operations, manage customer orders, and track production effortlessly. 
            From order placement to delivery — document every step of your bakery’s journey in one system.</p>

            <div class="buttons">
                <button class="btn btn-primary" onclick="window.location.href='<%=request.getContextPath()%>/mygetstarted'">Get Started</button>
                <button class="btn btn-secondary">Watch Demo</button>
            </div>
        </div>

        <div class="hero-image">
           <img src="https://www.rolextins.com/wp-content/uploads/2024/02/Designer.jpeg" alt="Bread Manufacturing">

        </div>
    </section>

    <!-- Features -->
    <section id="features" class="reveal">
        <h2>Key Features</h2>
        <div class="grid">
            <div class="card">
                <h3>Order Tracking</h3>
                <p>Monitor every order from placement to delivery in real-time.</p>
            </div>
            <div class="card">
                <h3>Inventory Management</h3>
                <p>Track raw materials and finished products effortlessly.</p>
            </div>
            <div class="card">
                <h3>Production Planning</h3>
                <p>Automate schedules and optimize bakery output.</p>
            </div>
        </div>
    </section>

    <!-- Benefits -->
    <section id="benefits" class="reveal">
        <h2>Why Choose Us</h2>
        <div class="grid">
            <div class="card">
                <h3>Efficiency</h3>
                <p>Save time and reduce errors with automated workflows.</p>
            </div>
            <div class="card">
                <h3>Transparency</h3>
                <p>Get clear insights into production and delivery status.</p>
            </div>
            <div class="card">
                <h3>Scalability</h3>
                <p>Expand your bakery operations seamlessly as you grow.</p>
            </div>
        </div>
    </section>

    <!-- About -->
    <section id="about" class="about reveal">
        <img src="about.jpg" alt="About Us">
        <div>
            <h2>About Bread Order Hub</h2>
            <p>We are dedicated to helping bakeries streamline operations and manage orders efficiently. 
               Our system combines modern technology with bakery expertise to deliver a reliable order management solution.</p>
        </div>
    </section>

    <!-- Contact -->
    <section id="contact" class="contact reveal">
        <h2>Contact Us</h2>
        <p>Have questions or need assistance? Send us a message!</p>
        <form>
            <input type="text" placeholder="Your Name" required><br>
            <input type="email" placeholder="Your Email" required><br>
            <textarea rows="5" placeholder="Your Message"></textarea><br>
            <button class="btn btn-primary" type="submit">Send Message</button>
        </form>
    </section>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Bread Manufacturing Order Management System | All Rights Reserved</p>
    </footer>

    <!-- Scroll Animation Script -->
    <script>
        function reveal() {
            var reveals = document.querySelectorAll(".reveal");
            for (var i = 0; i < reveals.length; i++) {
                var windowHeight = window.innerHeight;
                var elementTop = reveals[i].getBoundingClientRect().top;
                var elementVisible = 100;
                if (elementTop < windowHeight - elementVisible) {
                    reveals[i].classList.add("active");
                }
            }
        }
        window.addEventListener("scroll", reveal);
    </script>
</body>
</html>