package com.lms.model;
import java.sql.Date;


public class CustomerAdmin {

  
	private int customerId;
    private int userId;
    private String email;
    private String name;
    private String phone;
    private Date dateOfBirth;
    private String gender;
    

    // Getters and Setters
    public int getCustomerId() {
  		return customerId;
  	}
  	public void setCustomerId(int customerId) {
  		this.customerId = customerId;
  	}
  	public int getUserId() {
  		return userId;
  	}
  	public void setUserId(int userId) {
  		this.userId = userId;
  	}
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
  	
  	public String getPhone() {
  		return phone;
  	}
  	public void setPhone(String phone) {
  		this.phone = phone;
  	}
  	
  	public Date getDateOfBirth() {
  		return dateOfBirth;
  	}
  	public void setDateOfBirth(Date dateOfBirth) {
  		this.dateOfBirth = dateOfBirth;
  	}
  	public String getGender() {
  		return gender;
  	}
  	public void setGender(String gender) {
  		this.gender = gender;
  	}
  	
}
