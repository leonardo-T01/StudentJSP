<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de estudiante</title>
</head>

<body>

    <h1>Registro de estudiante</h1>

    <form action="response.jsp" method="GET">

        <label for="name">
            Nombre:
        </label>

        <input
            type="text"
            id="name"
            name="name"
            required
        >

        <br><br>

        <label for="birthDate">
            Fecha de nacimiento:
        </label>

        <input
            type="date"
            id="birthDate"
            name="birthDate"
            required
        >

        <br><br>

        <input
            type="submit"
            value="Enviar"
        >

    </form>

</body>
</html>