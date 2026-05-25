import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize = 16177216)  // Max file size 16MB
public class registration extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get data from form
        String name = request.getParameter("name");
        String phoneStr = request.getParameter("phoneno");
        String address = request.getParameter("address");
        String studentClass = request.getParameter("class");
        String admissionDate = request.getParameter("admission_date");
        Part photoPart = request.getPart("photo");

        // Convert phone number safely
        long phoneno = 0;
        try {
            phoneno = Long.parseLong(phoneStr);
        } catch (NumberFormatException e) {
            out.println("<h3>Invalid phone number format!</h3>");
            return;
        }

        // Extract photo filename
        String photoFileName = extractFileName(photoPart);
        String photoPath = "C:\\Users\\Aiman Jamadar\\Documents\\NetBeansProjects\\ummhat\\web\\images" + File.separator + photoFileName;

        // Save file on server
        File photoFile = new File(photoPath);
        photoPart.write(photoPath + File.separator); // Write image file

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO students (name, phoneno, address, photo, class, admission_date) VALUES (?, ?, ?, ?, ?, ?)"
            );

            pst.setString(1, name);
            pst.setLong(2, phoneno);
            pst.setString(3, address);
            pst.setString(4, photoFileName);
            pst.setString(5, studentClass);
            pst.setString(6, admissionDate);

            int result = pst.executeUpdate();

            HttpSession session = request.getSession();
            if (result > 0) {
                session.setAttribute("message", "Student Registered Successfully: " + name);
                response.sendRedirect("student_form.jsp");
            } else {
                session.setAttribute("message", "Failed to register student.");
                response.sendRedirect("homePage.jsp");
            }

        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
