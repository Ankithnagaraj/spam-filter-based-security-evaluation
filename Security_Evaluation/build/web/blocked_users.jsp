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
                        <li><a href="user.jsp">Users</a></li>
                        <li><a href="blocked_users.jsp">Blocked Users</a>
                        </li>
                        <li><a href="admin_page.jsp">Home</a><li>
                   <!--     <li><a href="project.html">Projects</a><li>
                        <li><a href="contact.html">contact Us</a></li>-->
                    </ul>
                    <div><!--close menubar-->
                        </nav>
            <div id="site_content">
                <!--        <div class="slideshow">
                <ul class="slideshow">
                <li class="show"><img width="900" height="250"
                src="image/bl.png" alt="&quot;face detection&quot;"/></li>
                <li><img width="900" height="250" src="images/b2.png"
                alt="&quot;face detection&quot;" /><li>
                <li><img width="900" height="250" src="image/home_1.jpg" 
                alt="&quot;Enter your caption here&quot;" /></li>
                </ul>
                </div>  -->
                <div id="content">
                    <div class="content_item"
                         <table>
                             <caption> <h1>Bloked Users</h1></caption>
                             <tr style="background-color: #ffcccc">
                                 <td>USERNAME</td><td><MAIL</td><td>PHONE
                                     NO</td><td>ACTION</td>
                                 
                             </tr>
                             <%
                             Connection con=Dbconnection.getConn();
                             Statement st=con.createStatement();
                             ResultSet rt=st.executeQuery("select * from user_reg where count>=3");
                             while(rt.next()){
                                 String id=rt.getString("iduser_reg");
                                 %>
                                 <tr>
                                     <td><%=rt.getString("username")%></td>
                                     <td><%=rt.getString("mail")%></td>
                                     <td><%=rt.getString("phoneno")%></td>
                                     <td><a href="activate.jsp?<%=id%>">Activate</a></td>
                                 </tr>  
                                 <%
                             }
                             %>
                        </table>
                </div><!--close content_item-->
                </div>
            </div>
                                 </div>
                        <!--
                        <footer>
                            <a href="index.html">Home</a> | <a href="ourwork.html">our work</a> | <a href="testimonials.html">Testimonials</a> | <a
                                href="projects.html">projects</a> | <a href="contact.html">
                                    contact</a><br/><br/>
                                    website template by <a
                                        href="http://www.freehtml5templates.co.uk">Free HTML5
                                        Templates</a>
                        </footer>-->
                        <script type="text/javascript" src="js/jquery.js"></script>
                        <script type="text/javascript" src="js/img_slide.js">
                            
                        </script>
                </body>
                </html>
                        