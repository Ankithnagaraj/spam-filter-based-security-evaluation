<%-- 
    Document   : activates
    Created on : 5 Jan, 2023, 2:04:49 PM
    Author     : hp
--%>

<%@page import="pack.Dbconnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Spam Filter based Security Evalution</title>
        <meta name="description" content="website description" />
        <meta name="keywords" content="website keywords,website keywords" />
        <meta http-equiv="content-type" content="text/html;
charset=windows-1252" />
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        <!-- modernizr enables HTML5 elements and feature detects -->
        <script type="text/javascript" src="js/modernizr-1.5.min.js">
        </script>
        <link rel="shortcut icon" type="x-icon"
              href="image/ic.png"/>
        <style>
            #id{
                width: 200px;
                height: 25px;
                background-color: #D3F2F7;
            }
            #but{
                width: 70px;
                height: 25px;               
            }
            table{
                width: 750px;               
            }
            td{
                text-align: center;
            }
            table,td,tr{
                border-style: solid;
                border-collapse: collapse;
            }
            tr{
                height: 30px;
            }
            
        </style>
    </head>
    <body>
        <div id="main">
            <header>
                <div id="banner">
                    <div id="welcome">
                        <h3 style="color: blue">Spam Filter based Security Evaluation of Pattern Classifiers Under Attack</h3>
                        
                    </div>
                </div>
            </header>
            <nav>
                <div id="menubar">
                    <ul id="nav">
                        <li ><a href="activities.jsp">Uploads</a></li>
                        <li ><a href="downloads.jsp">Downloads</a></li>
                        <li><a href="admin_page.jsp">Home</a></li>
  <!--                      <li><a href="projects.html">projects</a></li>
                        <li><a href="contact.html">Contact us</a></li>-->
                        
                    </ul>
                </div>
            </nav>
            <div id="site_content">
 <!--                    <div class="slideshow">
                <ul class="slideshow">
                    <li class="show"><img width="900" height="250"
                                          src="images/b1.png" alt="&quot;face detection&quot;"/></li>
                    <li><img width="900" height="250" src="images/b2.png"
                             alt="&quot;face detection&quot;" /><li>
                    <li><img width="900" height="250" src="images/home_1.jpg"
                             alt="&quot;Enter your caption here&quot;" /><li>
                </ul>
                     </div>       -->
                <div id="content">
                    <div class="content_item">
                        <table>
                            <caption> <h1>Upload</h1></caption>
                            <tr style="background-color: #ffcccc">
                                <td>FILENAME</td><td>OWNER</td><td>
                                    TIME</td><td>IS SPAM APPLIED</td>
                            </tr>
                            <%
                            Connection con=Dbconnection.getConn();
                            Statement st=con.createStatement();
                            ResultSet rt=st.executeQuery("select * from file");
                            while(rt.next()){
                                %>
                                <tr>
                                    <td><%=rt.getString("file_name")%></td>
                                    <td><%=rt.getString("owner_")%></td>
                                    <td><%=rt.getString("time_")%></td>
                                    <td><%=rt.getString("applied_spam")%></td>
                                    
                                    
                                </tr>
                                <%
                                                               }
                            %>
                        </table>
                        
              
