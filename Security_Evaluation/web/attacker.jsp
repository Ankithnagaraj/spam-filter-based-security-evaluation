<%-- 
    Document   : attacker
    Created on : 3 Jan, 2023, 9:42:57 AM
    Author     : hp
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="pack.Dbconnection"%>
<%@page import="java.sql.Connection"%>
<html>
    <head>
    <tital>Spam Filter based Security Evaluation</title>
    <meta name="description" content="website description" />
    <meta name="keywords" content="website keywords, website keywords" />
    <meta http-equiv="content-type" content="text/html; charset=windows-1252" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <script type="text/javascript" src="js/modernizr-1.5.min.js"></script>
    <link rel="shortcut icon" type="x-icon" href="images/ic.png" />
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
                    <h3 style="color: blue"> Spam Filter based Security Evaluation of Pattern Classifiers Under Attack</h3>
                </div>
            </div>
        </header>
        <nav>
            <div id="menubar">
                <ul id="nav">
                    <li><a href="attacker.jsp">Attacker</a></li>
                    <li><a href="admin_page.jsp">Home</a></li>
                </ul>
            </div>
        </nav>
        <div id="site_content">
            <div id="content">
                <div class="content_item">
                    <table>
                        <caption> <h1>Attackers</h1></caption>
                        <tr style="background-color: #ffcccc">
                            <td>IP ADDRESS</td><td>TIME</td>
                        </tr>
                        <%
 Connection con=Dbconnection.getConn();
 Statement st=con.createStatement();
 ResultSet rt=st.executeQuery("select * from attacker");
 while(rt.next()){
     %>
     <tr>
         <td><%=rt.getString("ip")%></td>
         <td><%=rt.getString("time")%></td>
     </tr>
     <%
 }
 %>
 
                    </table>
                </div>
            </div>
        </div>
    </div>
 <script type="text/javascript" src="js/jquery.js"></script>
 <script type="text/javascript" src="js/image_slide.js"></script>
</body>
    </html>
        


