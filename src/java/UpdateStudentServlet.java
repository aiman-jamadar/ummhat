import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(maxFileSize = 16177216) // 16MB max
public class UpdateStudentServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String phoneno = request.getParameter("phoneno");
        String address = request.getParameter("address");
        String className = request.getParameter("class");
        String admissionDate = request.getParameter("admission_date");
        String existingPhoto = request.getParameter("existing_photo");

        Part photoPart = request.getPart("photo");
        String fileName = extractFileName(photoPart);
        String savePath = "C:\\path\\to\\your\\project\\web\\images"; // CHANGE THIS TO YOUR LOCAL PATH

        // Final photo file name to save in DB
        String photoFileName = fileName.isEmpty() ? existingPhoto : fileName;

        // Save new file if uploaded
        if (!fileName.isEmpty()) {
            File fileSaveDir = new File(savePath);
            if (!fileSaveDir.exists()) fileSaveDir.mkdirs();
            photoPart.write(savePath + File.separator + fileName);
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ummhat", "root", "123456");

            String sql = "UPDATE students SET name=?, phoneno=?, address=?, class=?, admission_date=?, photo=? WHERE student_id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, phoneno);
            pst.setString(3, address);
            pst.setString(4, className);
            pst.setString(5, admissionDate);
            pst.setString(6, photoFileName);
            pst.setInt(7, id);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("ViewAllStudentInfo.jsp?msg=updated");
            } else {
                out.println("<h3 style='color:red'>Update failed!</h3>");
            }

            con.close();
        } catch (Exception e) {
            out.println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        }
    }

    // Utility method to extract file name from Part header
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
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
