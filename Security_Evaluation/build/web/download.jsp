<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="pack.Dbconnection"%>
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
        <!-- <script type="text/javascript">
        window.history.forward(1);
        function noBack() {
        window.history.forward();
        }
        </script>-->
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
                width: 850px;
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
                        <li><a href="files.jsp">Upload</a></li>
                        <li class="current"><a href="">Download</a></li>
                        <li><a href="spam_filter.jsp">Spam Filter</a></li>
                        <li><a href="user_page.jsp">Home</a></li>
                        <!-- <li><a href="projects.html">Projects</a></li>
                        <li><a href="contact.html">Contact Us</a></li>-->
                    </ul>
                </div>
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
                    <div class="content_item">
                        <%
                        HttpSession user=request.getSession();
                        String name=user.getAttribute("name").toString();
                        String uname=user.getAttribute("username").toString();
                        Connection con=Dbconnection.getConn();
                        Statement st=con.createStatement();
                        ResultSet rt=st.executeQuery("select * from files where owner_='"+uname+"' or view_='public'");
                        %>
                        <!-- <h1>Welcome ! <%=name%></h1> -->
                        <form name="down" action="" method="post" onsubmit="">
                            <table>
                                <caption> <h1> Files</h1> </caption>
                                <tr style="background-color: #ccffff;color: #7380A0">
                                    <td>File Name</td><td>Time</td><td>Owner</td><td>Is Spam applied</td><td>Action</td>
                                </tr>
                                <%
                                while (rt.next()) {
                                    String id=rt.getString("id");
                                    %>
                                    <tr>
                                     <td><%= rt.getString("file_name")%></td>
                                     <td><%=rt.getString("time_")%></td>
                                     <td><%=rt.getString("owner_")%></td>
                                     <td><%=rt.getString("applied_spam")%></td>
                                     <td><a href="download?<%=id%>">Download</a>
                                     </td>
                            </tr>
                            <%
                                                      }
                        %>
                            </table>
                        </form>
                    </div>
                </div>
             </div>
        </div>
                            <script type="text/javascript" src="js/jquery.js"></script>
                            <script type="text/javascript" src="js/image_slide.js">
                            </script>
    </body>
                            
                                
                                        
         
</html>
