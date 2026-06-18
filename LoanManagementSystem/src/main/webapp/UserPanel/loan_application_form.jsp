<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="apply_form_area">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <form action="${pageContext.request.contextPath}/ApplyLoanServlet" method="post" enctype="multipart/form-data" class="apply_form">
                    <div class="container my-5">
                        <h3 class="text-center mb-4 fw-bold">Select Loan Plan</h3>
                        <div>
                            <div class="swiper loanSwiper">
                                <div class="swiper-wrapper">
                                    <c:forEach var="plan" items="${plans}">
                                        <div class="swiper-slide">
                                            <c:choose>
                                                <%-- ELIGIBLE CARD --%>
                                                <c:when test="${completedLoans >= (plan.eligibilityLevel - 1)}">
                                                    <div class="loan-card loan-select-card"
                                                         onclick="selectPlan(this, ${plan.loanPlanId})"
                                                         style="cursor:pointer;">
                                                        <h5 class="fw-bold text-primary">Plan ${plan.loanPlanId}</h5>
                                                        <h3 class="fw-bold my-3">${plan.loanAmount} MMK</h3>
                                                        <p>Interest: ${plan.interestRate}%</p>
                                                        <p>Duration: ${plan.durationMonths} Months</p>
                                                        <div class="select-indicator text-success fw-bold">Click to Select</div>
                                                    </div>
                                                </c:when>
                                                <%-- NOT ELIGIBLE CARD --%>
                                                <c:otherwise>
                                                    <div class="loan-card disabled-card">
                                                        <h5 class="fw-bold text-muted">Plan ${plan.loanPlanId}</h5>
                                                        <h3 class="fw-bold my-3 text-muted">${plan.loanAmount} MMK</h3>
                                                        <p class="text-muted">Interest: ${plan.interestRate}%</p>
                                                        <p class="text-muted">Duration: ${plan.durationMonths} Months</p>
                                                        <div class="text-danger fw-bold">Not Eligible</div>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:forEach>
                                </div>
                                <!-- Hidden input to store selected plan -->
                                <input type="hidden" name="planId" id="selectedPlanId">
                            </div>
                            <!-- Swiper Arrows -->
                            <div class="swiper-button-next"></div>
                            <div class="swiper-button-prev"></div>
                            <div class="swiper-pagination"></div>
                        </div>
                    </div>

                    <!-- Proof Upload -->
                    <div class="single_field mb-4">
                        <label>Proof / Evidence Photo</label>
                        <div class="proof-upload-box" onclick="document.getElementById('proofInput').click()">
                            <img id="proofPreview" src="" alt="" style="display:none;">
                            <span id="proofPlaceholder">Click to upload proof<br><small>(Salary slip, shop photo, document)</small></span>
                        </div>
                        <input type="file" name="proof" id="proofInput" accept="image/*" hidden onchange="previewProof(this)">
                    </div>
                    
                    <!-- Remarks -->
                    <div class="single_field mb-4">
                        <label>Remarks (Optional)</label>
                        <textarea name="remarks" rows="4" placeholder="Reason for loan / additional notes" class="form-control"></textarea>
                    </div>

                    <!-- Hidden Source -->
                    <input type="hidden" name="application_source" value="ONLINE">
                    
                    <!-- Guarantor Section -->
                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5>Guarantors <span class="text-muted" id="guarantorCount">(0/5)</span></h5>
                            <button type="button" class="btn btn-outline-primary" data-bs-toggle="modal" data-bs-target="#guarantorModal" id="addGuarantorBtn">
                                + Add Guarantor
                            </button>
                        </div>
                        <ul class="list-group mt-3" id="guarantorList">
                            <li class="list-group-item text-muted text-center" id="noGuarantorMsg">No guarantors added yet</li>
                        </ul>
                    </div>
                    
                    <div class="submit_btn text-center">
                        <button class="boxed-btn3" type="submit">Apply Now</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>