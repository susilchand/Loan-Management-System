Loan Management System (LMS)
https://img.shields.io/badge/Java-11%252B-orange.svg
https://img.shields.io/badge/JSP-Java%2520Server%2520Pages-blue.svg
https://img.shields.io/badge/PostgreSQL-14%252B-336791.svg
https://img.shields.io/badge/Tomcat-9.0-important.svg
https://img.shields.io/badge/License-MIT-green.svg

A comprehensive web-based Loan Management System (LMS) built with Java Servlets, JSP, and PostgreSQL. Automates the entire loan lifecycle including applications, approvals, interest/principal payments, guarantor management, savings accounts, and automated settlements.
Table of Contents
Overview

Features

User Roles

System Architecture

Technology Stack

Database Schema

Installation Guide

Project Structure

Screenshots

API Documentation

Contributing

License

Contact

📖 Overview

The Loan Management System (LMS) is a full-featured web application designed to streamline loan processing for financial institutions, microfinance organizations, and cooperatives. The system supports end-to-end loan management including customer registration, loan applications, approval workflows, mandatory monthly interest payments, optional principal payments, guarantor management, linked savings accounts, and automated loan settlements upon completion.

Key Highlights

Feature	Description
Multi-Role Support	Admin, Staff, and Customer roles with RBAC
Loan Lifecycle	From application → approval → active → completion
Payment System	Mandatory interest + Optional principal payments
Guarantor Management	Up to 5 guarantors per loan with NRC verification
Linked Savings	Automatic savings account with interest accumulation
Automated Settlements	Calculates savings + interest payout upon loan completion
✨ Features
For Customers
✅ Register/Login with secure authentication

✅ Complete customer profile with NRC and documents

✅ Browse and select loan plans

✅ Apply for loans with up to 5 guarantors

✅ Track loan application status

✅ Make monthly interest payments

✅ Make optional principal payments

✅ View payment history and remaining balance

✅ Track savings account progress

✅ View loan details and payment schedule

✅ Update profile information

For Staff
✅ View and manage all customers

✅ Process loan applications (approve/reject)

✅ Record payments for customers

✅ Manage guarantor information

✅ Generate loan and payment reports

✅ View customer loan histories

For Admin
✅ Complete user management (Create/Read/Update/Delete)

✅ Staff management (add, edit, delete)

✅ Customer management

✅ Loan plan management (CRUD operations)

✅ System monitoring and oversight

✅ Generate comprehensive reports

✅ Manage all system data

👥 User Roles
Role	Capabilities
ADMIN	Full system access. Manage users, staff, loan plans, and all system configurations.
STAFF	Operational access. Process loan applications, record payments, manage customers.
CUSTOMER	Self-service access. Apply for loans, make payments, view history, update profile.

