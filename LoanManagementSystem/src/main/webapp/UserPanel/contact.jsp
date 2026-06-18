<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS | Contact Us</title>
    <%@include file="cssLink.jsp" %>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* Contact Page Styling */
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 100px 0 80px;
            position: relative;
            overflow: hidden;
        }
        
        .page-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .page-header h1 {
            font-size: 48px;
            font-weight: 700;
            color: #fff;
            margin-bottom: 15px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
            position: relative;
            z-index: 2;
        }
        
        .page-header p {
            font-size: 18px;
            color: rgba(255,255,255,0.9);
            max-width: 600px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        /* Contact Info Cards */
        .contact-info-section {
            padding: 80px 0;
            background: #f8fafc;
        }

        .contact-card {
            background: #fff;
            border-radius: 20px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 100%;
            border: 1px solid #e9ecef;
        }

        .contact-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(67, 97, 238, 0.1);
            border-color: #667eea;
        }

        .contact-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            font-size: 32px;
            color: #667eea;
            transition: all 0.3s ease;
        }

        .contact-card:hover .contact-icon {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            transform: rotateY(360deg);
        }

        .contact-card h3 {
            font-size: 20px;
            font-weight: 600;
            color: #2b2d42;
            margin-bottom: 15px;
        }

        .contact-card p {
            color: #6c757d;
            margin-bottom: 5px;
            line-height: 1.6;
        }

        .contact-card a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .contact-card a:hover {
            color: #764ba2;
        }

        /* Contact Form Section */
        .contact-form-section {
            padding: 80px 0;
            background: #fff;
        }

        .form-wrapper {
            background: #fff;
            border-radius: 30px;
            padding: 50px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            border: 1px solid #e9ecef;
        }

        .form-title {
            font-size: 32px;
            font-weight: 700;
            color: #2b2d42;
            margin-bottom: 15px;
        }

        .form-subtitle {
            color: #6c757d;
            margin-bottom: 40px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #2b2d42;
            margin-bottom: 10px;
            font-size: 15px;
        }

        .form-control {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-control:focus {
            border-color: #667eea;
            outline: none;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            background: #fff;
        }

        textarea.form-control {
            min-height: 150px;
            resize: vertical;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
        }

        .form-row .form-group {
            flex: 1;
            margin-bottom: 0;
        }

        .submit-btn {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            border: none;
            padding: 16px 40px;
            border-radius: 50px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .submit-btn:disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }

        /* Map Section */
        .map-section {
            padding: 0 0 80px;
            background: #fff;
        }

        .map-container {
            border-radius: 30px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .map-container iframe {
            width: 100%;
            height: 450px;
            border: none;
        }

        /* FAQ Section */
        .faq-section {
            padding: 80px 0;
            background: #f8fafc;
        }

        .faq-item {
            background: #fff;
            border-radius: 15px;
            margin-bottom: 15px;
            border: 1px solid #e9ecef;
            overflow: hidden;
        }

        .faq-question {
            padding: 20px 25px;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-weight: 600;
            color: #2b2d42;
            transition: all 0.3s ease;
        }

        .faq-question:hover {
            background: #f8fafc;
        }

        .faq-question i {
            transition: transform 0.3s ease;
        }

        .faq-question.active i {
            transform: rotate(180deg);
        }

        .faq-answer {
            padding: 0 25px 20px;
            color: #6c757d;
            line-height: 1.8;
            display: none;
        }

        .faq-answer.show {
            display: block;
        }

        /* Success Message */
        .success-message {
            text-align: center;
            padding: 40px;
        }

        .success-message i {
            font-size: 80px;
            color: #28a745;
            margin-bottom: 20px;
        }

        .success-message h3 {
            font-size: 24px;
            font-weight: 700;
            color: #2b2d42;
            margin-bottom: 15px;
        }

        .success-message p {
            color: #6c757d;
            margin-bottom: 25px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .page-header h1 { font-size: 36px; }
            .form-row { flex-direction: column; gap: 15px; }
            .form-wrapper { padding: 30px; }
            .map-container iframe { height: 300px; }
        }
    </style>
</head>
<body>
    <!-- header-start -->
    <%@include file="header.jsp" %>
    <!-- header-end -->

    <!-- Page Header -->
    <section class="page-header text-center">
        <div class="container">
            <h1 class="wow fadeInUp" data-wow-duration="1s">Get in Touch</h1>
            <p class="wow fadeInUp" data-wow-duration="1s" data-wow-delay=".2s">We're here to help and answer any questions you might have</p>
        </div>
    </section>

    <!-- Contact Info Section -->
    <section class="contact-info-section">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="contact-card wow fadeInLeft" data-wow-duration="1s">
                        <div class="contact-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <h3>Visit Us</h3>
                        <p>No. 123, Business Tower</p>
                        <p>Kyauktada Township</p>
                        <p>Yangon, Myanmar</p>
                        <a href="https://maps.google.com" target="_blank">Get Directions <i class="fas fa-arrow-right ms-2"></i></a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="contact-card wow fadeInUp" data-wow-duration="1s">
                        <div class="contact-icon">
                            <i class="fas fa-phone-alt"></i>
                        </div>
                        <h3>Call Us</h3>
                        <p>Customer Support:</p>
                        <p><a href="tel:+959123456789">+95 9 123 456 789</a></p>
                        <p><a href="tel:+959987654321">+95 9 987 654 321</a></p>
                        <p class="mt-2"><small>Mon-Fri: 9:00 AM - 6:00 PM</small></p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="contact-card wow fadeInRight" data-wow-duration="1s">
                        <div class="contact-icon">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <h3>Email Us</h3>
                        <p>General Inquiries:</p>
                        <p><a href="mailto:info@lms.com">info@lms.com</a></p>
                        <p>Support:</p>
                        <p><a href="mailto:support@lms.com">support@lms.com</a></p>
                        <p class="mt-2"><small>We reply within 24 hours</small></p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Form Section -->
    <section class="contact-form-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="form-wrapper wow fadeInUp" data-wow-duration="1s">
                        <h2 class="form-title text-center">Send Us a Message</h2>
                        <p class="form-subtitle text-center">We'd love to hear from you. Send us a message and we'll respond as soon as possible.</p>
                        
                        <form id="contactForm" onsubmit="return submitContactForm(event)">
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">First Name *</label>
                                    <input type="text" class="form-control" id="firstName" required>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Last Name</label>
                                    <input type="text" class="form-control" id="lastName">
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">Email *</label>
                                    <input type="email" class="form-control" id="email" required>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Phone</label>
                                    <input type="tel" class="form-control" id="phone">
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Subject *</label>
                                <input type="text" class="form-control" id="subject" required>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Message *</label>
                                <textarea class="form-control" id="message" required></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Preferred Contact Method</label>
                                <div class="d-flex gap-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="contactMethod" id="contactEmail" value="email" checked>
                                        <label class="form-check-label" for="contactEmail">
                                            Email
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="contactMethod" id="contactPhone" value="phone">
                                        <label class="form-check-label" for="contactPhone">
                                            Phone
                                        </label>
                                    </div>
                                </div>
                            </div>
                            
                            <button type="submit" class="submit-btn" id="submitBtn">
                                <span class="btn-text">Send Message</span>
                                <span class="spinner-border spinner-border-sm d-none" role="status"></span>
                            </button>
                        </form>
                        
                        <div id="successMessage" class="success-message" style="display: none;">
                            <i class="fas fa-check-circle"></i>
                            <h3>Thank You!</h3>
                            <p>Your message has been sent successfully. We'll get back to you soon.</p>
                            <button class="submit-btn" onclick="resetForm()">Send Another Message</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Map Section -->
    <section class="map-section">
        <div class="container">
            <div class="map-container wow fadeInUp" data-wow-duration="1s">
                <iframe 
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3819.4567890123456!2d96.12345678901234!3d16.7890123456789!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMTbCsDQ3JzIwLjQiTiA5NsKwMDcnMzAuNCJF!5e0!3m2!1sen!2smm!4v1234567890123!5m2!1sen!2smm"
                    allowfullscreen=""
                    loading="lazy">
                </iframe>
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="faq-section">
        <div class="container">
            <div class="section-title text-center mb-5">
                <h2 class="wow fadeInUp">Frequently Asked Questions</h2>
                <p class="wow fadeInUp" data-wow-delay=".2s">Quick answers to common questions</p>
            </div>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="faq-list">
                        <div class="faq-item wow fadeInUp">
                            <div class="faq-question" onclick="toggleFAQ(this)">
                                <span>How quickly do you respond to inquiries?</span>
                                <i class="fas fa-chevron-down"></i>
                            </div>
                            <div class="faq-answer">
                                We typically respond to all inquiries within 24 hours during business days. For urgent matters, we recommend calling our support line.
                            </div>
                        </div>
                        
                        <div class="faq-item wow fadeInUp" data-wow-delay=".1s">
                            <div class="faq-question" onclick="toggleFAQ(this)">
                                <span>Do you have weekend support?</span>
                                <i class="fas fa-chevron-down"></i>
                            </div>
                            <div class="faq-answer">
                                Yes! Our customer support is available on Saturdays from 9:00 AM to 2:00 PM. For Sunday inquiries, please email us and we'll respond on Monday.
                            </div>
                        </div>
                        
                        <div class="faq-item wow fadeInUp" data-wow-delay=".2s">
                            <div class="faq-question" onclick="toggleFAQ(this)">
                                <span>Can I schedule a video call?</span>
                                <i class="fas fa-chevron-down"></i>
                            </div>
                            <div class="faq-answer">
                                Absolutely! We offer video consultations for complex inquiries. Please mention your preferred time in the message, and we'll send you a meeting link.
                            </div>
                        </div>
                        
                        <div class="faq-item wow fadeInUp" data-wow-delay=".3s">
                            <div class="faq-question" onclick="toggleFAQ(this)">
                                <span>Is there a physical office I can visit?</span>
                                <i class="fas fa-chevron-down"></i>
                            </div>
                            <div class="faq-answer">
                                Yes, our main office is located in Yangon. You can find our address on the map above. Please schedule an appointment before visiting.
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- footer start -->
    <%@include file="footer.jsp" %>
    <!-- footer end  -->

    <%@include file="jsLink.jsp" %>

    <script>
    // Toggle FAQ
    function toggleFAQ(element) {
        element.classList.toggle('active');
        var answer = element.nextElementSibling;
        
        if (answer.classList.contains('show')) {
            answer.classList.remove('show');
        } else {
            // Close other open FAQs
            document.querySelectorAll('.faq-answer.show').forEach(function(item) {
                item.classList.remove('show');
                item.previousElementSibling.classList.remove('active');
            });
            answer.classList.add('show');
        }
    }

    // Form submission
    function submitContactForm(event) {
        event.preventDefault();
        
        // Get form data
        var firstName = document.getElementById('firstName').value;
        var lastName = document.getElementById('lastName').value;
        var email = document.getElementById('email').value;
        var phone = document.getElementById('phone').value;
        var subject = document.getElementById('subject').value;
        var message = document.getElementById('message').value;
        var contactMethod = document.querySelector('input[name="contactMethod"]:checked').value;
        
        // Validate form
        if (!firstName || !email || !subject || !message) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Please fill in all required fields'
            });
            return false;
        }
        
        // Email validation
        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Please enter a valid email address'
            });
            return false;
        }
        
        // Show loading state
        var submitBtn = document.getElementById('submitBtn');
        var btnText = submitBtn.querySelector('.btn-text');
        var spinner = submitBtn.querySelector('.spinner-border');
        
        btnText.textContent = 'Sending...';
        spinner.classList.remove('d-none');
        submitBtn.disabled = true;
        
        // Simulate form submission (replace with actual AJAX call)
        setTimeout(function() {
            // Hide form, show success message
            document.getElementById('contactForm').style.display = 'none';
            document.getElementById('successMessage').style.display = 'block';
            
            // Log data (for demonstration)
            console.log('Form submitted:', {
                firstName: firstName,
                lastName: lastName,
                email: email,
                phone: phone,
                subject: subject,
                message: message,
                contactMethod: contactMethod
            });
            
            // You would normally send this to your server via AJAX
            /*
            $.ajax({
                url: '${pageContext.request.contextPath}/ContactServlet',
                type: 'POST',
                data: {
                    firstName: firstName,
                    lastName: lastName,
                    email: email,
                    phone: phone,
                    subject: subject,
                    message: message,
                    contactMethod: contactMethod
                },
                success: function(response) {
                    // Handle success
                },
                error: function(error) {
                    // Handle error
                }
            });
            */
        }, 2000);
        
        return false;
    }

    // Reset form
    function resetForm() {
        document.getElementById('contactForm').reset();
        document.getElementById('contactForm').style.display = 'block';
        document.getElementById('successMessage').style.display = 'none';
        
        var submitBtn = document.getElementById('submitBtn');
        var btnText = submitBtn.querySelector('.btn-text');
        var spinner = submitBtn.querySelector('.spinner-border');
        
        btnText.textContent = 'Send Message';
        spinner.classList.add('d-none');
        submitBtn.disabled = false;
    }

    // Real-time validation
    document.getElementById('email').addEventListener('blur', function() {
        var email = this.value;
        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        
        if (email && !emailRegex.test(email)) {
            this.style.borderColor = '#dc3545';
            Swal.fire({
                icon: 'error',
                title: 'Invalid Email',
                text: 'Please enter a valid email address',
                timer: 2000,
                showConfirmButton: false
            });
        } else {
            this.style.borderColor = '#e9ecef';
        }
    });

    // Phone number formatting
    document.getElementById('phone').addEventListener('input', function(e) {
        var phone = this.value.replace(/\D/g, '');
        if (phone.length > 0) {
            if (phone.length <= 3) {
                this.value = phone;
            } else if (phone.length <= 6) {
                this.value = phone.slice(0, 3) + '-' + phone.slice(3);
            } else {
                this.value = phone.slice(0, 3) + '-' + phone.slice(3, 6) + '-' + phone.slice(6, 10);
            }
        }
    });

    // Auto-resize textarea
    document.getElementById('message').addEventListener('input', function() {
        this.style.height = 'auto';
        this.style.height = (this.scrollHeight) + 'px';
    });

    // Initialize Wow.js if available
    if (typeof WOW !== 'undefined') {
        new WOW().init();
    }
    </script>

    <!-- Optional: Create ContactServlet for backend -->
    <!--
    @WebServlet("/ContactServlet")
    public class ContactServlet extends HttpServlet {
        protected void doPost(HttpServletRequest request, HttpServletResponse response) {
            // Get form data
            // Send email
            // Save to database
            // Return JSON response
        }
    }
    -->
</body>
</html>