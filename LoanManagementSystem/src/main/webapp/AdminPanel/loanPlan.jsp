<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.LoanPlan" %>
<%@ page import="com.lms.dao.LoanPlanDAO" %>
<%@ page import="com.lms.model.LoanPlan" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="ISO-8859-1" />
    <meta http-equiv="x-ua-compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="description" content="" />
    <meta name="keyword" content="" />
    <meta name="author" content="flexilecode" />
    <!--! The above 6 meta tags *must* come first in the head; any other head content must come *after* these tags !-->
    <!--! BEGIN: Apps Title-->
    <title>LMS || Dashboard</title>
    <!--! END:  Apps Title-->
   <%@include file="cssLink.jsp" %>
    
    <style>
        /* FIX: Enable scroll inside Bootstrap modal */
        .modal-body {
            max-height: 68vh;
            overflow-y: auto;
        }

        /* Prevent template from killing modal scroll */
        .modal {
            overflow: visible !important;
        }

        body.modal-open {
            overflow: hidden;
        }
    </style>
</head>

<body>
    <!--! ================================================================ !-->
    <!--! [Start] Navigation Manu !-->
    <!--! ================================================================ !-->
   <%@include file="Navigation.jsp" %>
    <!--! ================================================================ !-->
    <!--! [End]  Navigation Manu !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
    <!--! [Start] Header !-->
    <!--! ================================================================ !-->
   <%@include file="Header.jsp" %>
    <!--! ================================================================ !-->
    <!--! [End] Header !-->
    <!--! ================================================================ !-->
    <!--! ================================================================ !-->
    <!--! [Start] Main Content !-->
    <!--! ================================================================ !-->
    <main class="nxl-container">
        <div class="nxl-content">
        
            
            <div class="page-header">
                <div class="page-header-left d-flex align-items-center">
                    <div class="page-header-title">
                        <h5 class="m-b-10">Loan Plans</h5>
                    </div>
                 
                </div>
                <div class="page-header-right ms-auto">
                    <div class="page-header-right-items">
                        <div class="d-flex align-items-center gap-2 page-header-right-items-wrapper">
                            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addLoanPlanModal">
                                + Add New Loan Plan
                            </button>
                        </div>
                    </div>
                </div>
            </div>
            <!-- [ page-header ] end -->

            <!-- [ Main Content ] start -->
            <div class="main-content">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h5>Existing Loan Plans</h5>
                            </div>
                            <div class="card-body">
                        <%
    System.out.println("LoanPlans attribute: " + request.getAttribute("loanPlans"));

                              

                     
                        LoanPlanDAO dao = new LoanPlanDAO();
                        List<LoanPlan> loanPlans = dao.getAllLoanPlans();
                    %>

	


<table class="table table-bordered table-striped">
    <thead>
        <tr>
            <th>#</th>
            <th>Loan Amount</th>
            <th>Interest Rate (%)</th>
            <th>Duration (Months)</th>
            <th>Eligibility Criteria</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody id="loanPlansTableBody">
    <%
      
        
        if (loanPlans != null && !loanPlans.isEmpty()) {
            int count = 1;
            for (LoanPlan plan : loanPlans) {
    %>
    <tr id="plan-row-<%= plan.getLoanPlanId() %>">
        <td><%= count++ %></td>
        <td><%= plan.getLoanAmount() %></td>
        <td><%= plan.getInterestRate() %></td>
        <td><%= plan.getDurationMonths() %></td>
        <td><%= plan.getEligibilityLevel() %></td>
       <td>
            <button class="btn btn-sm btn-info me-1 edit-plan-btn" 
                    data-plan-id="<%= plan.getLoanPlanId() %>"
                    data-bs-toggle="modal"
                    data-bs-target="#editLoanPlanModal">
                <i class="feather-edit"></i>
            </button>
            <button class="btn btn-sm btn-danger delete-plan-btn"
                    data-plan-id="<%= plan.getLoanPlanId() %>">
                <i class="feather-trash-2"></i>
            </button>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="6" class="text-center">No Loan Plans Found</td>
    </tr>
    <%
        }
    %>
</tbody>
</table>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
           
            <!-- [ Main Content ] end -->
        </div>
    </main>

    <!-- Add Loan Plan Modal -->
 <!-- Add Loan Plan Modal -->
<div class="modal fade" id="addLoanPlanModal" tabindex="-1"
    aria-labelledby="addLoanPlanModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">Add New Loan Plan</h5>
                <button type="button" class="btn-close"
                    data-bs-dismiss="modal"></button>
            </div>

            <form id="loanPlanForm" method="post" action="${pageContext.request.contextPath}/AddLoanPlanServlet">
                <div class="modal-body">

                    <!-- Loan Amount -->
                    <div class="mb-3">
                        <label for="loanAmount" class="form-label">
                            Loan Amount
                        </label>
                        <input type="number"
                               class="form-control"
                               name="loan_amount"
                               id="loanAmount"
                               step="0.01"
                               min="0.01"
                               required>
                    </div>

                    <!-- Interest Rate -->
                    <div class="mb-3">
                        <label for="interestRate" class="form-label">
                            Interest Rate (%)
                        </label>
                        <input type="number"
                               class="form-control"
                               name="interest_rate"
                               id="interestRate"
                               step="0.01"
                               min="0"
                               required>
                    </div>

                    <!-- Duration -->
                    <div class="mb-3">
                        <label for="duration" class="form-label">
                            Duration (Months)
                        </label>
                        <input type="number"
                               class="form-control"
                               name="duration_months"
                               id="duration"
                               min="1"
                               required>
                    </div>

                    <!-- Eligibility Level -->
                    <div class="mb-3">
                        <label for="eligibilityLevel" class="form-label">
                            Eligibility Level
                        </label>
                        <input type="number"
                               class="form-control"
                               name="eligibility_level"
                               id="eligibilityLevel"
                               min="1"
                               required>
                    </div>

                </div>

                <div class="modal-footer">
                    <button type="submit" class="btn btn-success">
                        Add Plan
                    </button>
                    <button type="button"
                            class="btn btn-secondary"
                            data-bs-dismiss="modal">
                        Cancel
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>
<!-- Edit Loan Plan Modal -->
<div class="modal fade" id="editLoanPlanModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-warning text-white">
                <h5 class="modal-title">Edit Loan Plan</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <form id="editLoanPlanForm">
                <div class="modal-body">
                    <input type="hidden" name="planId" id="editPlanId">

                    <div class="mb-3">
                        <label for="editLoanAmount" class="form-label">Loan Amount</label>
                        <input type="number" class="form-control" name="loanAmount" id="editLoanAmount"
                               step="0.01" min="0.01" required>
                    </div>

                    <div class="mb-3">
                        <label for="editInterestRate" class="form-label">Interest Rate (%)</label>
                        <input type="number" class="form-control" name="interestRate" id="editInterestRate"
                               step="0.01" min="0" required>
                    </div>

                    <div class="mb-3">
                        <label for="editDuration" class="form-label">Duration (Months)</label>
                        <input type="number" class="form-control" name="duration" id="editDuration"
                               min="1" required>
                    </div>

                    <div class="mb-3">
                        <label for="editEligibility" class="form-label">Eligibility Level</label>
                        <input type="number" class="form-control" name="eligibility" id="editEligibility"
                               min="1" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-warning">Update Plan</button>
                </div>
            </form>
        </div>
    </div>
</div>
    <!--! ================================================================ !-->
    <!--! [End] Main Content !-->
    <!--! ================================================================ !-->
<%@ include file="jsLink.jsp" %>
   <!-- SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
$(document).ready(function() {
    console.log("Loan Plans page loaded");
 // ===========================================
 // EDIT PLAN FUNCTIONALITY - WITH DEBUGGING
 // ===========================================
 $(document).on('click', '.edit-plan-btn', function() {
     var planId = $(this).data('plan-id');
     console.log("🔵 Edit clicked for plan ID:", planId);
     console.log("Button element:", this);
     
     if (!planId) {
         console.error("No plan ID found");
         Swal.fire({
             icon: 'error',
             title: 'Error',
             text: 'Could not identify loan plan'
         });
         return;
     }
     
     // Show loading
     Swal.fire({
         title: 'Loading...',
         text: 'Fetching plan details',
         allowOutsideClick: false,
         didOpen: () => {
             Swal.showLoading();
         }
     });
     
     // Construct the URL
     var url = '${pageContext.request.contextPath}/GetLoanPlanServlet';
     console.log("Fetching from URL:", url);
     console.log("With data:", { planId: planId });
     
     // Fetch plan details
     $.ajax({
         url: url,
         type: 'GET',
         data: { planId: planId },
         dataType: 'json',
         timeout: 10000,
         beforeSend: function() {
             console.log("Sending request to GetLoanPlanServlet...");
         },
         success: function(response) {
             console.log("✅ AJAX Success - Full response:", response);
             Swal.close();
             
             if (response.success && response.plan) {
                 var plan = response.plan;
                 console.log("Plan data received:", plan);
                 
                 // Populate the form fields
                 $('#editPlanId').val(plan.loanPlanId);
                 $('#editLoanAmount').val(plan.loanAmount);
                 $('#editInterestRate').val(plan.interestRate);
                 $('#editDuration').val(plan.durationMonths);
                 $('#editEligibility').val(plan.eligibilityLevel);
                 
                 console.log("Form populated successfully");
             } else {
                 console.error("Failed to load plan:", response.message);
                 Swal.fire({
                     icon: 'error',
                     title: 'Error',
                     text: response.message || 'Failed to load plan details'
                 });
             }
         },
         error: function(xhr, status, error) {
             console.error("❌ AJAX Error - Status:", status);
             console.error("Error:", error);
             console.error("Response Text:", xhr.responseText);
             console.error("Status Code:", xhr.status);
             
             Swal.close();
             
             let errorMsg = 'Failed to connect to server';
             let details = '';
             
             if (xhr.status === 404) {
                 errorMsg = 'Servlet not found. Check if GetLoanPlanServlet is properly mapped.';
                 details = 'URL: ' + url;
             } else if (xhr.status === 500) {
                 errorMsg = 'Server error. Check server logs.';
                 if (xhr.responseText) {
                     try {
                         var response = JSON.parse(xhr.responseText);
                         details = response.message || '';
                     } catch(e) {
                         details = xhr.responseText.substring(0, 200);
                     }
                 }
             } else if (status === 'timeout') {
                 errorMsg = 'Request timed out. Server may be slow.';
             }
             
             Swal.fire({
                 icon: 'error',
                 title: 'Error',
                 html: `<p>${errorMsg}</p>
                        <small class="text-muted">${details}</small>`
             });
         }
     });
 });
    // ===========================================
    // DELETE PLAN FUNCTIONALITY
    // ===========================================
    $(document).on('click', '.delete-plan-btn', function() {
        var planId = $(this).data('plan-id');
        var $row = $('#plan-row-' + planId);
        
        console.log("Delete clicked for plan ID:", planId);
        
        Swal.fire({
            title: 'Delete Loan Plan?',
            text: 'Are you sure you want to delete this loan plan? This action cannot be undone.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Yes, delete',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                Swal.fire({
                    title: 'Deleting...',
                    allowOutsideClick: false,
                    didOpen: () => {
                        Swal.showLoading();
                    }
                });
                
                $.ajax({
                    url: '${pageContext.request.contextPath}/DeleteLoanPlanServlet',
                    type: 'POST',
                    data: { planId: planId },
                    dataType: 'json',
                    success: function(response) {
                        if (response.success) {
                            Swal.fire({
                                icon: 'success',
                                title: 'Deleted!',
                                text: response.message,
                                timer: 1500
                            }).then(() => {
                                $row.fadeOut(500, function() {
                                    $(this).remove();
                                });
                            });
                        } else {
                            Swal.fire({
                                icon: 'error',
                                title: 'Error',
                                text: response.message
                            });
                        }
                    },
                    error: function() {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error',
                            text: 'Failed to delete plan'
                        });
                    }
                });
            }
        });
    });
 // ===========================================
 // EDIT PLAN FORM SUBMISSION - FIXED VERSION
 // ===========================================
 $('#editLoanPlanForm').on('submit', function(e) {
     e.preventDefault(); // THIS IS CRITICAL - prevents normal form submission
     e.stopPropagation();
     
     console.log("Edit form submitted, preventing default");
     
     var formData = {
         planId: $('#editPlanId').val(),
         loanAmount: $('#editLoanAmount').val(),
         interestRate: $('#editInterestRate').val(),
         duration: $('#editDuration').val(),
         eligibility: $('#editEligibility').val()
     };
     
     console.log("Updating plan with data:", formData);
     
     // Validate form data
     if (!formData.planId || !formData.loanAmount || !formData.interestRate || !formData.duration || !formData.eligibility) {
         Swal.fire({
             icon: 'error',
             title: 'Error',
             text: 'All fields are required'
         });
         return;
     }
     
     // Show loading
     Swal.fire({
         title: 'Updating...',
         text: 'Please wait',
         allowOutsideClick: false,
         didOpen: () => {
             Swal.showLoading();
         }
     });
     
     // Send AJAX request
     $.ajax({
         url: '${pageContext.request.contextPath}/UpdateLoanPlanServlet',
         type: 'POST',
         data: formData,
         dataType: 'json',
         timeout: 10000,
         beforeSend: function() {
             console.log("Sending AJAX request to UpdateLoanPlanServlet");
         },
         success: function(response) {
             console.log("✅ Update response:", response);
             
             if (response.success) {
                 // Close the modal
                 $('#editLoanPlanModal').modal('hide');
                 
                 Swal.fire({
                     icon: 'success',
                     title: 'Success!',
                     text: response.message,
                     timer: 1500,
                     showConfirmButton: false
                 }).then(() => {
                     // Reload the page to show updated data
                     location.reload();
                 });
             } else {
                 Swal.fire({
                     icon: 'error',
                     title: 'Error',
                     text: response.message || 'Failed to update loan plan'
                 });
             }
         },
         error: function(xhr, status, error) {
             console.error("❌ AJAX Error:", status, error);
             console.error("Response:", xhr.responseText);
             
             let errorMsg = 'Failed to connect to server';
             try {
                 if (xhr.responseText) {
                     const response = JSON.parse(xhr.responseText);
                     errorMsg = response.message || errorMsg;
                 }
             } catch(e) {}
             
             Swal.fire({
                 icon: 'error',
                 title: 'Error',
                 text: errorMsg
             });
         }
     });
 });
    // ===========================================
    // ADD PLAN FORM SUBMISSION (if using AJAX)
    // ===========================================
    $('#loanPlanForm').on('submit', function(e) {
        e.preventDefault();
        
        var formData = $(this).serialize();
        
        Swal.fire({
            title: 'Adding...',
            allowOutsideClick: false,
            didOpen: () => {
                Swal.showLoading();
            }
        });
        
        $.ajax({
            url: $(this).attr('action'),
            type: 'POST',
            data: formData,
            dataType: 'json',
            success: function(response) {
                if (response.success) {
                    $('#addLoanPlanModal').modal('hide');
                    Swal.fire({
                        icon: 'success',
                        title: 'Success!',
                        text: response.message,
                        timer: 1500
                    }).then(() => {
                        location.reload();
                    });
                } else {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: response.message
                    });
                }
            },
            error: function() {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Failed to add plan'
                });
            }
        });
    });
});
</script>

</body>

</html>