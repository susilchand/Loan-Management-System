<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="cssLink.jsp" %>
    <style>
        .nrc-flex {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .nrc-box {
            flex: 1;
            min-width: 250px;
        }

        .image-preview-box {
            width: 100%;
            height: 180px;
            border: 2px dashed #ced4da;
            border-radius: 8px;
            background-color: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            position: relative;
            overflow: hidden;
            transition: border-color 0.3s ease;
        }

        .image-preview-box:hover {
            border-color: #0d6efd;
        }

        .image-preview-box img {
            max-width: 100%;
            max-height: 100%;
            object-fit: cover;
            display: none;
        }

        .placeholder-text {
            color: #6c757d;
            font-size: 14px;
            text-align: center;
            padding: 10px;
            position: absolute;
        }

       .profile-photo-wrapper {
            width: 120px;
            height: 120px;
            margin: auto;
            border-radius: 50%;
            overflow: hidden;
            position: relative;
            cursor: pointer;
            border: 2px dashed #ced4da;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
        }

        .profile-photo-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .profile-photo-wrapper:hover {
            border-color: #0d6efd;
        }

        .camera-icon {
            position: absolute;
            /* bottom: 6px;
            right: 6px; */
            background: #cfcfcf;
            color: #fff;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }
        /* Validation styling */
.is-invalid {
    border-color: #dc3545 !important;
    background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 12 12' width='12' height='12' fill='none' stroke='%23dc3545'%3e%3ccircle cx='6' cy='6' r='4.5'/%3e%3cpath stroke-linejoin='round' d='M5.8 3.6h.4L6 6.5z'/%3e%3ccircle cx='6' cy='8.2' r='.6' fill='%23dc3545' stroke='none'/%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right calc(0.375em + 0.1875rem) center;
    background-size: calc(0.75em + 0.375rem) calc(0.75em + 0.375rem);
}

.text-danger {
    color: #dc3545;
}

.mt-1 {
    margin-top: 0.25rem;
}

.small {
    font-size: 0.875em;
}
    </style>
    <!-- <link rel="stylesheet" href="css/responsive.css"> -->
</head>
<body>


   <%@include file="header.jsp" %>


    <!-- customer-data-start -->
    <section class="login_area section-padding">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-8 col-lg-9 col-md-11">
                    <div class="login_form">
                        <h3 class="text-center mb-4">Customer Information Form</h3>

                       <form action="${pageContext.request.contextPath}/customer"
      						method="post" enctype="multipart/form-data">
      						 <input type="hidden" name="user_id" value="1">
                              <div class="form-group mb-4 text-center">
                                <label class="d-block mb-2">Profile Photo</label>

                                <div class="profile-photo-wrapper"
                                    onclick="document.getElementById('photoInput').click()">
                                    <img id="photoPreview" src="img/default-avatar.png" alt="">
                                    <span class="camera-icon">
                                        
                                        
                                    </span>
                                </div>

                                <input type="file" id="photoInput" name="photo" accept="image/*" hidden
                                    onchange="previewImage(this,'photoPreview')">
                            </div>
                            <!-- Phone -->
                            <div class="form-group mb-3">
                                <label>Phone Number</label>
                                <input type="text" class="form-control" name="phone" placeholder="+95XXXXXXXXX"
                                    required>
                            </div>

                            <!-- Address -->
                            <div class="form-group mb-3">
                                <label>Address</label>
                                <textarea class="form-control" name="address" rows="3"
                                    placeholder="Enter full address"></textarea>
                            </div>

                            <!-- Monthly Income -->
                            <div class="form-group mb-3">
                                <label>Monthly Income (MMK)</label>
                                <input type="number" class="form-control" name="monthly_income" step="0.01"
                                    placeholder="Enter monthly income">
                            </div>

                            <div class="row">
                                <!-- Date of Birth -->
                                <div class="col-md-6 mb-3">
                                    <label>Date of Birth</label>
                                    <input type="date" class="form-control" name="date_of_birth">
                                </div>

                                <!-- Gender -->
                                <div class="col-md-6 mb-3">
                                    <label>Gender</label>
                                    <select class="form-control" name="gender">
                                        <option value="">Select</option>
                                        <option value="MALE">Male</option>
                                        <option value="FEMALE">Female</option>
                                        <option value="OTHER">Other</option>
                                    </select>
                                </div>
                            </div>

                            <!-- Marital Status -->
                            <div class="form-group mb-3">
                                <label>Marital Status</label>
                                <select class="form-control" name="marital_status">
                                    <option value="">Select</option>
                                    <option value="SINGLE">Single</option>
                                    <option value="MARRIED">Married</option>
                                    <option value="DIVORCED">Divorced</option>
                                </select>
                            </div>

                            <div class="row">
                                <!-- Job Title -->
                                <div class="col-md-6 mb-3">
                                    <label>Job Title</label>
                                    <input type="text" class="form-control" name="job_title"
                                        placeholder="e.g. Software Engineer">
                                </div>

                                <!-- Working Years -->
                                <div class="col-md-6 mb-3">
                                    <label>Working Years</label>
                                    <input type="number" class="form-control" name="working_years" min="0">
                                </div>
                            </div>

                          

                            <!-- NRC START -->
                            <div class="form-group mb-3">
                                <label>NRC Number</label>

                                <div class="row">
                                    <!-- State/Region -->
                                    <div class="col-md-3 mb-2">
                                        <select class="form-control no-nice-select" id="nrcState" name="nrcState" required>
                                            <option value="">State</option>
                                        </select>
                                    </div>

                                    <!-- Township -->
                                    <div class="col-md-3 mb-2">
                                        <select class="form-control" id="nrcTownship" name="nrcTownship" required>
                                            <option value="">Township</option>
                                        </select>
                                    </div>

                                    <!-- NRC Type -->
                                    <div class="col-md-2 mb-2">
                                        <select class="form-control" id="nrcType" name="nrcType" required>
                                            <option value="">Type</option>
                                            <option value="N">N</option>
                                            <option value="P">P</option>
                                            <option value="E">E</option>
                                        </select>
                                    </div>

                                    <!-- NRC Number -->
                                    <div class="col-md-4 mb-2">
                                        <input type="text" class="form-control" id="nrcNumber" placeholder="123456"
                                            minlength="6" maxlength="6"  name="nrcNumber" required>
                                    </div>
                                </div>

                                
                            </div>
                            <!-- NRC END -->

                            <div class="form-group mb-4">
                                <label class="mb-2">NRC Images</label>

                                <div class="nrc-flex">

                                    <!-- NRC Front -->
                                    <div class="nrc-box">
                                        <label class="image-preview-box clickable">
                                            <span class="placeholder-text">Click to upload NRC Front</span>
                                            <img id="nrcFrontPreview">

                                            <input type="file" name="nrc_front" accept="image/*" hidden
                                                onchange="previewImages(this, 'nrcFrontPreview')">
                                        </label>
                                    </div>

                                    <!-- NRC Back -->
                                    <div class="nrc-box">
                                        <label class="image-preview-box clickable">
                                            <span class="placeholder-text">Click to upload NRC Back</span>
                                            <img id="nrcBackPreview">

                                            <input type="file" name="nrc_back" accept="image/*" hidden
                                                onchange="previewImages(this, 'nrcBackPreview')">
                                        </label>
                                    </div>

                                </div>
                            </div>


                            <div class="form-group text-center mt-4">
                                <button type="submit" class="boxed-btn4 w-100">
                                    Submit Customer Details
                                </button>
                            </div>

                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- customer-data-end -->


    <%@include file="footer.jsp" %>

	 <%@include file="jsLink.jsp" %>

  

<script>
document.addEventListener("DOMContentLoaded", function () {

    // ========== NRC DATA AND FUNCTIONS ==========
    const nrcData = {
        "1": ["MaKaTa", "PaWaNa", "SaDaNa"],
        "2": ["BaLaKha", "DaMaSa", "PhSaNa"],
        "3": ["BaAhNa", "KaDaNa"],
        "4": ["HaKhaNa", "TaZaNa"],
        "5": ["AhYaTa", "BaTaLa"],
        "6": ["KaSaNa", "LaLaNa"],
        "7": ["AhPaNa", "DaOuNa", "TaNgaNa"],
        "8": ["AhLaNa","HtaLaNa", "GaGaNa"],
        "9": ["AhMaZa", "KaPaTa"],
        "10": ["BaLaNa", "KaMaRa"],
        "11": ["AhMaNa", "BaTaNa"],
        "12": ["AhLaNa", "KaKaKa"],
        "13": ["AhTaNa", "KaMaNa"]
    };

    const stateSelect = document.getElementById("nrcState");
    const townshipSelect = document.getElementById("nrcTownship");
    const typeSelect = document.getElementById("nrcType");
    const numberInput = document.getElementById("nrcNumber");
    const finalNrc = document.getElementById("finalNrc");
    const form = document.querySelector("form");

    // Load States
    Object.keys(nrcData).forEach(state => {
        const option = document.createElement("option");
        option.value = state;
        option.textContent = state;
        stateSelect.appendChild(option);
    });

    // When State changes → populate Townships
    stateSelect.addEventListener("change", function () {
        townshipSelect.innerHTML = ""; // clear previous
        const placeholder = document.createElement("option");
        placeholder.value = "";
        placeholder.textContent = "Township";
        townshipSelect.appendChild(placeholder);

        const townships = nrcData[this.value];
        if (townships && townships.length > 0) {
            townships.forEach(township => {
                const option = document.createElement("option");
                option.value = township;
                option.textContent = township;
                townshipSelect.appendChild(option);
            });
            townshipSelect.selectedIndex = 1; // auto-select first real option
        }
        updateNRC();
    });

    // Update NRC whenever any field changes
    townshipSelect.addEventListener("change", updateNRC);
    typeSelect.addEventListener("change", updateNRC);
    numberInput.addEventListener("input", updateNRC);

    function updateNRC() {
        if (stateSelect.value && townshipSelect.value && typeSelect.value && numberInput.value.length === 6) {
            finalNrc.value = `${stateSelect.value}/${townshipSelect.value}(${typeSelect.value})${numberInput.value}`;
        } else {
            finalNrc.value = "";
        }
    }

 // ========== PHONE NUMBER VALIDATION (9-11 digits + Duplicate Check) ==========
    const phoneInput = document.querySelector("input[name='phone']");
    let phoneTimeout;
    let lastCheckedPhone = ''; // Store last checked phone to avoid duplicate checks
    let isPhoneDuplicate = false; // Track if current phone is duplicate
    let isPhoneVerified = false; // Track if phone has been verified

    // Create error message element for phone
    let phoneError = document.getElementById("phoneError");
    if (!phoneError) {
        phoneError = document.createElement("div");
        phoneError.id = "phoneError";
        phoneError.className = "text-danger mt-1 small";
        phoneError.style.display = "none";
        phoneInput.parentNode.appendChild(phoneError);
    }

    // Create loading indicator for phone check
    let phoneLoading = document.createElement("span");
    phoneLoading.id = "phoneLoading";
    phoneLoading.className = "spinner-border spinner-border-sm ms-2";
    phoneLoading.style.display = "none";
    phoneInput.parentNode.appendChild(phoneLoading);

    // Function to validate phone format (only digits, 9-11 characters)
    function validatePhoneFormat(phone) {
        // Remove any non-digit characters (spaces, dashes, etc.)
        const digitsOnly = phone.replace(/\D/g, '');
        
        // Check if it contains only digits and length between 9-11
        if (digitsOnly.length === 0) {
            return { valid: false, message: "Phone number is required", digits: digitsOnly };
        } else if (!/^\d+$/.test(digitsOnly)) {
            return { valid: false, message: "Phone number must contain only digits", digits: digitsOnly };
        } else if (digitsOnly.length < 9) {
            return { valid: false, message: "Phone number must be at least 9 digits", digits: digitsOnly };
        } else if (digitsOnly.length > 12) {
            return { valid: false, message: "Phone number cannot exceed 11 digits", digits: digitsOnly };
        } else {
            return { valid: true, message: "✓ Format valid", digits: digitsOnly };
        }
    }

    // Function to check if phone exists in database
    function checkPhoneDuplicate(phone) {
        // Show loading spinner
        phoneLoading.style.display = "inline-block";
        phoneError.style.display = "none"; // Hide previous errors
        
        // Get digits only for checking
        const digitsOnly = phone.replace(/\D/g, '');
        
        // Don't check again if it's the same phone
        if (lastCheckedPhone === digitsOnly) {
            phoneLoading.style.display = "none";
            return;
        }
        
        console.log("Checking phone:", digitsOnly);
        
        // Add timestamp to prevent caching
        const url = '${pageContext.request.contextPath}/CheckPhoneServlet?phone=' + encodeURIComponent(digitsOnly) + '&t=' + new Date().getTime();
        
        fetch(url)
            .then(response => {
                console.log("Response status:", response.status);
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                return response.json();
            })
            .then(data => {
                console.log("Phone check response:", data);
                phoneLoading.style.display = "none";
                lastCheckedPhone = digitsOnly;
                
                if (data.error) {
                    // Server returned an error
                    phoneError.textContent = "⚠️ " + data.error;
                    phoneError.style.color = "#ffc107";
                    phoneError.style.display = "block";
                    phoneInput.classList.add("is-invalid");
                    isPhoneDuplicate = false;
                    isPhoneVerified = false;
                } 
                else if (data.exists === true) {
                    // Phone number exists in database
                    phoneError.textContent = "❌ This phone number is already registered";
                    phoneError.style.color = "#dc3545";
                    phoneError.style.display = "block";
                    phoneInput.classList.add("is-invalid");
                    isPhoneDuplicate = true;
                    isPhoneVerified = true;
                    console.log("Phone is DUPLICATE");
                } 
                else if (data.exists === false) {
                    // Phone number is available
                    const formatResult = validatePhoneFormat(phoneInput.value);
                    phoneError.textContent = formatResult.message + " ✓ Available";
                    phoneError.style.color = "#28a745";
                    phoneError.style.display = "block";
                    phoneInput.classList.remove("is-invalid");
                    isPhoneDuplicate = false;
                    isPhoneVerified = true;
                    console.log("Phone is AVAILABLE");
                }
            })
            .catch(error => {
                phoneLoading.style.display = "none";
                console.error("Error checking phone:", error);
                
                phoneError.textContent = "⚠️ Could not verify phone number";
                phoneError.style.color = "#ffc107";
                phoneError.style.display = "block";
                phoneInput.classList.add("is-invalid");
                isPhoneDuplicate = false;
                isPhoneVerified = false;
            });
    }

    // Real-time phone validation with debounce
    phoneInput.addEventListener("input", function() {
        clearTimeout(phoneTimeout);
        const phone = this.value;
        const formatResult = validatePhoneFormat(phone);
        
        if (!formatResult.valid) {
            // Format is invalid
            phoneError.textContent = formatResult.message;
            phoneError.style.color = "#dc3545";
            phoneError.style.display = "block";
            phoneInput.classList.add("is-invalid");
            isPhoneDuplicate = false;
            isPhoneVerified = false;
        } else {
            // Format is valid, show checking message
            phoneError.textContent = "Checking availability...";
            phoneError.style.color = "#6c757d";
            phoneError.style.display = "block";
            phoneInput.classList.remove("is-invalid");
            
            // Check duplicate after user stops typing (800ms debounce)
            phoneTimeout = setTimeout(function() {
                if (formatResult.digits && formatResult.digits.length >= 9) {
                    checkPhoneDuplicate(formatResult.digits);
                }
            }, 800);
        }
    });

    phoneInput.addEventListener("blur", function() {
        const phone = this.value;
        const formatResult = validatePhoneFormat(phone);
        
        if (!formatResult.valid && phone) {
            phoneError.textContent = formatResult.message;
            phoneError.style.color = "#dc3545";
            phoneError.style.display = "block";
            phoneInput.classList.add("is-invalid");
            isPhoneDuplicate = false;
            isPhoneVerified = false;
        } else if (!phone) {
            phoneError.style.display = "none";
            phoneInput.classList.remove("is-invalid");
            isPhoneDuplicate = false;
            isPhoneVerified = false;
        } else if (formatResult.valid && formatResult.digits) {
            // Check duplicate on blur if not already checked
            if (lastCheckedPhone !== formatResult.digits) {
                checkPhoneDuplicate(formatResult.digits);
            }
        }
    });

    // Add this to see immediate feedback when the page loads
    phoneInput.addEventListener("focus", function() {
        const phone = this.value;
        if (phone) {
            const formatResult = validatePhoneFormat(phone);
            if (formatResult.valid && lastCheckedPhone !== formatResult.digits) {
                checkPhoneDuplicate(formatResult.digits);
            }
        }
    });

    // ========== AGE VALIDATION ==========
    const dobInput = document.querySelector("input[name='date_of_birth']");
    
    // Create error message element for DOB
    let dobError = document.getElementById("dobError");
    if (!dobError) {
        dobError = document.createElement("div");
        dobError.id = "dobError";
        dobError.className = "text-danger mt-1 small";
        dobError.style.display = "none";
        dobInput.parentNode.appendChild(dobError);
    }
    
    function calculateAge(dateOfBirth) {
        const today = new Date();
        const birthDate = new Date(dateOfBirth);
        let age = today.getFullYear() - birthDate.getFullYear();
        const monthDiff = today.getMonth() - birthDate.getMonth();
        
        if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
            age--;
        }
        return age;
    }
    
    function validateDob(input) {
        const dobValue = input.value;
        
        if (!dobValue) {
            dobError.style.display = "none";
            input.classList.remove("is-invalid");
            return true;
        }
        
        const age = calculateAge(dobValue);
        
        if (age < 18) {
            dobError.textContent = "You must be at least 18 years old to register.";
            dobError.style.color = "#dc3545";
            dobError.style.display = "block";
            input.classList.add("is-invalid");
            return false;
        } else {
            dobError.style.display = "none";
            input.classList.remove("is-invalid");
            return true;
        }
    }
    
    // Validate DOB on change and blur
    dobInput.addEventListener("change", function() {
        validateDob(this);
    });
    
    dobInput.addEventListener("blur", function() {
        validateDob(this);
    });

    form.addEventListener("submit", function(event) {
        let isValid = true;
        let firstError = null;
        let errorMessage = "";
        
        // Validate Phone Format
        const phone = phoneInput.value;
        const formatResult = validatePhoneFormat(phone);
        
        if (!formatResult.valid) {
            event.preventDefault();
            phoneError.textContent = formatResult.message;
            phoneError.style.color = "#dc3545";
            phoneError.style.display = "block";
            phoneInput.classList.add("is-invalid");
            isValid = false;
            firstError = phoneInput;
            errorMessage = formatResult.message;
        } 
        // Check if phone is duplicate
        else if (isPhoneDuplicate) {
            event.preventDefault();
            phoneError.textContent = "❌ This phone number is already registered. Please use a different number.";
            phoneError.style.color = "#dc3545";
            phoneError.style.display = "block";
            phoneInput.classList.add("is-invalid");
            isValid = false;
            firstError = phoneInput;
            errorMessage = "Phone number already registered";
        }
        // Check if we haven't verified yet
        else if (!isPhoneVerified) {
            event.preventDefault();
            phoneError.textContent = "⏳ Please wait while we verify your phone number";
            phoneError.style.color = "#ffc107";
            phoneError.style.display = "block";
            phoneInput.classList.add("is-invalid");
            isValid = false;
            firstError = phoneInput;
            errorMessage = "Phone number verification in progress";
            
            // Trigger verification
            checkPhoneDuplicate(formatResult.digits);
        }
        
        // Validate DOB
        const dobValue = dobInput.value;
        if (dobValue) {
            const age = calculateAge(dobValue);
            
            if (age < 18) {
                event.preventDefault();
                dobError.textContent = "You must be at least 18 years old to register.";
                dobError.style.color = "#dc3545";
                dobError.style.display = "block";
                dobInput.classList.add("is-invalid");
                isValid = false;
                if (!firstError) firstError = dobInput;
                if (!errorMessage) errorMessage = "Age restriction";
            }
        }
        
        // Scroll to first error
        if (firstError) {
            firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
        
        if (!isValid) {
            console.log("Form validation failed:", errorMessage);
        } else {
            console.log("Form validation passed - submitting...");
        }
        
        return isValid;
    });
});
</script>

<!-- Keep your existing preview functions -->
<script>
    function previewImages(input, previewId) {
        const preview = document.getElementById(previewId);

        if (input.files && input.files[0]) {
            const reader = new FileReader();

            reader.onload = function (e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            };

            reader.readAsDataURL(input.files[0]);
        }
    }

    function previewImage(input, previewId) {
        const file = input.files[0];
        if (!file) return;

        const reader = new FileReader();
        reader.onload = function (e) {
            document.getElementById(previewId).src = e.target.result;
        };
        reader.readAsDataURL(file);
    }
</script>
</body>
</html>
