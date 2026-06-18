package com.lms.model;

import java.security.Timestamp;
import java.sql.Date;

public class Staff {

    private int staffId;
    private int userId;

	private String name;
    private String email;
    private String role;
    private java.sql.Timestamp createdAt;
    private User user; 
    public User getUser() {
		return user;
		
	}

	public void setUser(User user2) {
		this.user = user2;
	}
	private String profilePhotoPath;
    private Date dateOfBirth;
    private String gender;
    private String phone;
    private String address;
    private Date hiredDate;

    public Staff() {}

    // Getters and Setters
    public int getStaffId() { return staffId; }
    public void setStaffId(int staffId) { this.staffId = staffId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public java.sql.Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(java.sql.Timestamp timestamp) {
		this.createdAt = timestamp;
	}
    
    public String getProfilePhotoPath() { return profilePhotoPath; }
    public void setProfilePhotoPath(String profilePhotoPath) { this.profilePhotoPath = profilePhotoPath; }

    public Date getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(Date dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public Date getHiredDate() { return hiredDate; }
    public void setHiredDate(Date hiredDate) { this.hiredDate = hiredDate;
    
    }
    // Helper method to get profile photo URL with default
    public String getProfilePhotoUrl() {
        if (profilePhotoPath != null && !profilePhotoPath.isEmpty()) {
            return profilePhotoPath;
        }
        return "assets/images/avatar/user.png"; // Default photo
    }
}
