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
        <script>
            function val (){
                var view=document.up.view.value;
                if(confirm('Are you sure to make it as a '+view)) {
                    return true;
                    
                }
                else{
                    return false;
                    
                }
            }
        </script>
        <style>
            #but{
                width: 250px;
                height: 30px;
                color: #ffffff;
                background-color: #666600;
                
            }
            #sub{
                width: 70px;
                height: 30px;
            }
        </style>
    </head>
    <body>
        <%
        if(request.getParameter("yes")!=null){
            out.println("<script>alert('file uploaded!...')</script>");
                       }
        %>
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
                        <li class="current"><a href="">Upload</a></li>
                        <li><a href="download.jsp">Download</a></li>
                        <li><a href="spam_filter.jsp">Spam Filter</a></li>
                        <li><a href="user_page.jsp">Home</a></li>
                    </ul>
                </div>
            </nav>
             <div id="site_content">
                        <div class="slideshow">
                <ul class="slideshow">
                <li class="show"><img width="900" height="250"
                src="image/bl.png" alt="&quot;face detection&quot;"/></li>
                <li><img width="900" height="250" src="images/b2.png"
                alt="&quot;face detection&quot;" /><li>
         <!--       <li><img width="900" height="250" src="image/home_1.jpg" 
                alt="&quot;Enter your caption here&quot;" /></li>-->
                </ul>
                </div>  
                <div id="content">
                    <div class="content_item"
                         <%
                         HttpSession user=request.getSession();
                         String name=user.getAttribute("name").toString();
                         %>
                         <h1>Upload File</h1>
                        <form name="up" action="upload_file"
                              method="post" enctype="multipart/form-data" onsubmit="return val()">
                            <input type="file" name="file" id="but">
                            <br></br>
                            Select File Type:<br>
                            <select name="view" id="but">
                                <option value="public">public</option>
                                <option value="private">
                                    
                                private</option>
                                
                            </select><br></br>
                            <input type="submit" value="Submit"
                                   id="sub" style="background-color: #009900;">&nbsp;
                            <input type="reset" value="Reset"
                                   id="sub"style="background-color: #cc0000;">
                        </form>
                    </div>
                </div> 
             </div>
        </div>
                         <footer>
                             
                         </footer>
                         <script type="text/javascript" src="js/jquery.js></script>
                         <script type="text/javascript" src="js/image_slide.js">
    </script>
    </body>
</html>
            