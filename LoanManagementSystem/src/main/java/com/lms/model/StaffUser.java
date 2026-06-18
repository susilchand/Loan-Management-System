package com.lms.model;

import java.sql.Timestamp;

public class StaffUser {

    private int userId;
    private String name;
    private String email;
    private String password;
    private String role;
    private User user; 
    public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}
	private Timestamp createdAt;

    public StaffUser() {}

    public StaffUser(String name, String email, String password, String role) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.role = role;
    }

    // Getters and Setters
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
