package com.lms.model;

public class Guarantor {
    private int guarantorId;
    private String name;
    private String phone;
    private String address;
    private String nrc;
    private String nrcFrontPath;
    private String nrcBackPath;
    private String relationship;
    
    
//    public Guarantor(String name, String phone, String nrc, String relationship) {
//        this.name = name;
//        this.phone = phone;
//        this.nrc = nrc;
//        this.relationship = relationship;
//    }
    
 

	// Getters and setters
    public int getGuarantorId() { return guarantorId; }
    public void setGuarantorId(int guarantorId) { this.guarantorId = guarantorId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getNrc() { return nrc; }
    public void setNrc(String nrc) { this.nrc = nrc; }

    public String getNrcFrontPath() { return nrcFrontPath; }
    public void setNrcFrontPath(String nrcFrontPath) { this.nrcFrontPath = nrcFrontPath; }

    public String getNrcBackPath() { return nrcBackPath; }
    public void setNrcBackPath(String nrcBackPath) { this.nrcBackPath = nrcBackPath; }

    public String getRelationship() { return relationship; }
    public void setRelationship(String relationship) { this.relationship = relationship; }
}
