<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="books.Mylib"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="java.io.File"%>
<%@page import="java.io.DataInputStream"%>
<%@include file="B3.jsp" %>
<%
			String bookid=request.getParameter("bookid");
            String saveFile="";
            String contentType = request.getContentType();
            if ((contentType != null) && (contentType.indexOf("multipart/form-data") >= 0)) {
                    DataInputStream in = new DataInputStream(request.getInputStream());
                    int formDataLength = request.getContentLength();
            byte dataBytes[] = new byte[formDataLength];
            int byteRead = 0;
            int totalBytesRead = 0;
            while (totalBytesRead < formDataLength) {
            byteRead = in.read(dataBytes, totalBytesRead,formDataLength);
            totalBytesRead += byteRead;
            }
            String file = new String(dataBytes);
            saveFile = file.substring(file.indexOf("filename=\"") + 10);
            saveFile = saveFile.substring(0, saveFile.indexOf("\n"));
            saveFile = saveFile.substring(saveFile.lastIndexOf("\\") + 1,saveFile.indexOf("\""));
            int lastIndex = contentType.lastIndexOf("=");
            String boundary = contentType.substring(lastIndex + 1,contentType.length());
            int pos;
            pos = file.indexOf("filename=\"");
            pos = file.indexOf("\n", pos) + 1;
            pos = file.indexOf("\n", pos) + 1;
            pos = file.indexOf("\n", pos) + 1;
            int boundaryLocation = file.indexOf(boundary, pos) - 4;
            int startPos = ((file.substring(0, pos)).getBytes()).length;
            int endPos = ((file.substring(0, boundaryLocation)).getBytes()).length;
			
			
			saveFile=bookid+"_"+saveFile;
			File f = new File("C:/Users/yashs/OneDrive/Documents/NetBeansProjects/Mybook/web/admin/photo/"+saveFile);
            FileOutputStream fileOut = new FileOutputStream(f);
            fileOut.write(dataBytes, startPos, (endPos - startPos));
            fileOut.flush();
            fileOut.close();

            
            //Send page details in table
            Mylib obj=new Mylib();
           Connection cn=obj.createConnection();


String sql="update books set photo=? where bookid=?";
PreparedStatement p1=cn.prepareStatement(sql);
p1.setString(1,saveFile);
p1.setInt(2,Integer.parseInt(bookid));
p1.executeUpdate();
            }
            %>
            <h2>Photo Uploaded</h2>
            <p><a href="ManageBooks.jsp" >Continue</a></p>
        


<%@include file="B4.jsp" %>