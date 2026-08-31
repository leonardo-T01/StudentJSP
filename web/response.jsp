<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Información del estudiante</title>
</head>
<body>

    <jsp:useBean id="student" class="modelo.StudentBean" scope="session" />
    <jsp:setProperty name="student" property="name" />
    <jsp:setProperty name="student" property="birthDate" />

    <%-- Bean de fecha para capturar la hora del servidor --%>
    <jsp:useBean id="clock" class="java.util.Date" />

    <h1>
        <c:choose>
            <c:when test="${clock.hours >= 6 && clock.hours < 12}">
                Buenos días
            </c:when>
            <c:when test="${clock.hours >= 12 && clock.hours < 19}">
                Buenas tardes
            </c:when>
            <c:otherwise>
                Buenas noches
            </c:otherwise>
        </c:choose>
        <jsp:getProperty name="student" property="name" />
    </h1>

    <p>
        <strong>Nombre:</strong>
        <jsp:getProperty name="student" property="name" />
    </p>

    <p>
        <strong>Fecha de nacimiento:</strong>
        <jsp:getProperty name="student" property="birthDate" />
    </p>

    <p>
        <strong>Edad:</strong>
        <jsp:getProperty name="student" property="age" /> años
    </p>

    <br>
    <a href="index.jsp">Registrar otro estudiante</a>

</body>
</html>