package com.lms.util;

import javax.servlet.http.Part;
import javax.servlet.ServletContext;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

public class FileUploadUtil {
    
    private ServletContext servletContext;
    
    // Constructor to pass ServletContext
    public FileUploadUtil(ServletContext servletContext) {
        this.servletContext = servletContext;
    }
    
    // Default constructor
    public FileUploadUtil() {}
    
    // Method to set ServletContext if needed
    public void setServletContext(ServletContext servletContext) {
        this.servletContext = servletContext;
    }
    
    public String saveFile(Part filePart, String fileName) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }
        
        // Get the original file name
        String originalFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String fileExtension = "";
        
        // Extract file extension
        if (originalFileName.contains(".")) {
            fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
        }
        
        // Create new file name with timestamp
        String timestamp = String.valueOf(System.currentTimeMillis());
        String newFileName = fileName + "_" + timestamp + fileExtension;
        
        // Get upload path
        String uploadPath = getUploadPath();
        System.out.println("Saving file to: " + uploadPath);
        
        // Create directory if it doesn't exist
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            boolean created = uploadDir.mkdirs();
            System.out.println("Directory created: " + created);
        }
        
        // Save file
        String filePath = uploadPath + File.separator + newFileName;
        filePart.write(filePath);
        
        System.out.println("File saved to: " + filePath);
        
        // Check if file exists after saving
        File savedFile = new File(filePath);
        System.out.println("File exists after save: " + savedFile.exists());
        System.out.println("File size: " + savedFile.length() + " bytes");
        
        // Return relative path for database storage
        return "AdminPanel/assets/uploads/" + newFileName;
    }
    
    private String getUploadPath() {
        // If we have ServletContext, use it to get real path
        if (servletContext != null) {
            String realPath = servletContext.getRealPath("");
            System.out.println("ServletContext real path: " + realPath);
            return realPath + File.separator + "AdminPanel" + File.separator + "assets" + File.separator + "uploads";
        }
        
        // Fallback to catalina.base
        String basePath = System.getProperty("catalina.base") + File.separator + 
                          "webapps" + File.separator + "LoanManagementSystem";
        System.out.println("Fallback path: " + basePath);
        
        return basePath + File.separator + "AdminPanel" + File.separator + "assets" + File.separator + "uploads";
    }
}