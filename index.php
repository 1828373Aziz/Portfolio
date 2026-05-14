<?php 
include 'db.php'; 

$projects_result = mysqli_query($conn, "SELECT * FROM projects");
$certs_result    = mysqli_query($conn, "SELECT * FROM certificates");
$skills_result   = mysqli_query($conn, "SELECT * FROM skills");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Abdulaziz Portfolio</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <nav id="navbar">
        <div class="nav-container">
            <div class="logo">Abdulaziz</div>
            <ul id="nav-links">
                <li><a href="#home">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#projects">Projects</a></li>
                <li><a href="#certificates">Certificates</a></li>
                <li><a href="#skills">Skills</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
            <div class="nav-right">
                <button id="theme-toggle" onclick="toggleTheme()">&#9790;</button>
                <div class="menu-toggle" onclick="toggleMenu()">&#9776;</div>
            </div>
        </div>
    </nav>

    <section id="home">
        <img src="https://i.pinimg.com/736x/f9/5f/d1/f95fd1ea74ab32bb6eba1ec6d3af83ac.jpg" 
             alt="Abdulaziz Profile Picture" 
             class="profile-img">
        <h1>Abdulaziz Alsaeed</h1>
        <p>Software Engineering Student</p>
        <a href="https://drive.google.com/file/d/1sc4M40BcerGc8l_N3dAdjQ8n7obBATI1/view?usp=drivesdk" 
           target="_blank" 
           class="btn">Download Resume</a>
    </section>

    <section id="about">
        <h2>About Me</h2>
        <div class="about-container">
            <p>
                Hi, I'm <strong>Abdulaziz Alsaeed</strong>, a Software Engineering student 
                at the University of Ha'il. I am passionate about web development, 
                problem-solving, and building practical software solutions. 
                I enjoy learning new technologies and applying them to real-world projects.
            </p>
            <p>
                Throughout my studies, I have worked on various projects involving 
                HTML, CSS, JavaScript, PHP, and MySQL.
            </p>
        </div>
    </section>

    <section id="projects">
        <h2>My Projects</h2>
        <div class="grid-container">
            <?php while ($row = mysqli_fetch_assoc($projects_result)) { ?>
                <div class="card">
                    <h3><?php echo $row['title']; ?></h3>
                    <p><?php echo $row['description']; ?></p>
                    <a href="<?php echo $row['image_url']; ?>" target="_blank" class="btn">View Project</a>
                </div>
            <?php } ?>
        </div>
    </section>

    <section id="certificates">
        <h2>Certificates</h2>
        <div class="grid-container">
            <?php while ($cert = mysqli_fetch_assoc($certs_result)) { ?>
                <div class="card">
                    <h3><?php echo $cert['title']; ?></h3>
                    <p><?php echo $cert['description']; ?></p>
                    <a href="<?php echo $cert['cert_url']; ?>" target="_blank" class="btn">View Certificate</a>
                </div>
            <?php } ?>
        </div>
    </section>

    <section id="skills">
        <h2>Skills</h2>
        <div class="grid-container">

            <?php
            $tech_skills = [];
            $soft_skills = [];

            while ($skill = mysqli_fetch_assoc($skills_result)) {
                if ($skill['category'] === 'tech') {
                    $tech_skills[] = $skill['skill_name'];
                } else if ($skill['category'] === 'soft') {
                    $soft_skills[] = $skill['skill_name'];
                }
            }
            ?>

            <div class="card skill-group-card">
                <h3>Technical Skills</h3>
                <p><?php echo implode(' | ', $tech_skills); ?></p>
            </div>

            <div class="card skill-group-card">
                <h3>Soft Skills</h3>
                <p><?php echo implode(' | ', $soft_skills); ?></p>
            </div>

        </div>
    </section>

    <section id="contact">
        <h2>Get in Touch</h2>

        <?php
        if (isset($_GET['status']) && $_GET['status'] === 'success') {
            echo '<p class="success-msg">Your message has been sent successfully!</p>';
        }
        if (isset($_GET['status']) && $_GET['status'] === 'error') {
            echo '<p class="error-msg">Something went wrong. Please try again.</p>';
        }
        ?>

        <div class="form-container">
            <form action="process.php" method="POST">
                <input type="text"  name="name"    placeholder="Your Name"  required><br><br>
                <input type="email" name="email"   placeholder="Your Email" required><br><br>
                <textarea name="message" placeholder="Your Message" rows="4" required></textarea><br><br>
                <input type="submit" value="Send Message" class="btn" style="width:100%; cursor:pointer;">
            </form>
        </div>
    </section>

    <script>
        function toggleMenu() {
            var navLinks = document.getElementById("nav-links");
            navLinks.classList.toggle("show");
        }

        function toggleTheme() {
            var body = document.body;
            var btn  = document.getElementById("theme-toggle");
            body.classList.toggle("light-mode");
            if (body.classList.contains("light-mode")) {
                btn.innerHTML = "&#9728;";
            } else {
                btn.innerHTML = "&#9790;";
            }
        }
    </script>

</body>
</html>
