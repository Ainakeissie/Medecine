<%@ page import="java.util.List" %>
<%@ page import="medecine.app.model.Role" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare — Inscription</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<%
    List<Role> roles = (List<Role>) request.getAttribute("roles");
    String error = (String) request.getAttribute("error");
%>

<div class="auth-wrapper">
    <!-- Floating decorative shapes -->
    <div class="floating-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
    </div>

    <div class="auth-card">
        <!-- Brand -->
        <div class="brand">
            <div class="logo-icon">
                <i class="fas fa-user-plus"></i>
            </div>
            <h1>Créer un compte</h1>
            <p>Rejoignez la plateforme MedCare</p>
        </div>

        <!-- Error message -->
        <% if (error != null) { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i>
            <span><%= error %></span>
        </div>
        <% } %>

        <!-- Register Form -->
        <form action="${pageContext.request.contextPath}/connexion" method="post">
            <div class="form-group">
                <label for="username">Nom d'utilisateur</label>
                <div class="input-wrapper">
                    <input type="text" id="username" name="username" placeholder="Choisissez un identifiant" required>
                    <i class="fas fa-user"></i>
                </div>
            </div>

            <div class="form-group">
                <label for="password">Mot de passe</label>
                <div class="input-wrapper">
                    <input type="password" id="password" name="password" placeholder="Créez un mot de passe sécurisé" required>
                    <i class="fas fa-lock"></i>
                </div>
            </div>

            <div class="form-group">
                <label for="roleId">Rôle</label>
                <div class="input-wrapper">
                    <select id="roleId" name="roleId">
                        <option value="">— Sélectionner un rôle —</option>
                        <%
                            if (roles != null) {
                                for (Role role : roles) {
                        %>
                        <option value="<%= role.getId() %>"><%= role.getRole() %></option>
                        <%
                                }
                            }
                        %>
                    </select>
                    <i class="fas fa-user-shield"></i>
                </div>
            </div>

            <button type="submit" class="btn btn-primary">
                <i class="fas fa-user-check"></i>
                Créer mon compte
            </button>
        </form>

        <!-- Footer -->
        <div class="auth-footer">
            <p style="color: var(--gray-500); font-size: 0.9rem;">
                Déjà inscrit ?
                <a href="${pageContext.request.contextPath}/">Se connecter</a>
            </p>
        </div>
    </div>
</div>

</body>
</html>
