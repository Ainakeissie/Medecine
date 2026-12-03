<%@ page import="medecine.app.model.Patient" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>MedCare — Fiche Patient</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css?v=2">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    </head>
    <body>
        <%
            Patient patient = (Patient) request.getAttribute("patient");
            String dateNaissance = "";
            if (patient != null && patient.getDateNaissance() != null) {
                dateNaissance = new java.text.SimpleDateFormat("yyyy-MM-dd").format(patient.getDateNaissance());
            }
            String currentSexe = (patient != null && patient.getSexe() != null) ? patient.getSexe() : "";
            boolean isMale = currentSexe.equalsIgnoreCase("M") || currentSexe.equalsIgnoreCase("Masculin") || currentSexe.equalsIgnoreCase("Homme");
            boolean isFemale = currentSexe.equalsIgnoreCase("F") || currentSexe.equalsIgnoreCase("Féminin") || currentSexe.equalsIgnoreCase("Femme");
        %>

        <div class="form-page-wrapper">
            <div class="bg-pattern"></div>

            <!-- Navbar -->
            <nav class="navbar">
                <a href="${pageContext.request.contextPath}/patients" class="nav-brand">
                    <div class="nav-logo">
                        <i class="fas fa-heartbeat"></i>
                    </div>
                    <h2>MedCare</h2>
                </a>
                <div class="nav-actions">
                    <a href="${pageContext.request.contextPath}/patients" class="btn btn-outline btn-sm">
                        <i class="fas fa-arrow-left"></i>
                        Retour
                    </a>
                </div>
            </nav>

            <!-- Form Container -->
            <div class="form-container">
                <div class="form-card">
                    <div class="form-title">
                        <div class="title-icon">
                            <i class="fas <%="fa-user" %>"></i>
                        </div>
                        <div>
                            <h2><%= "Fiche du patient" %></h2>
                            <p><%= "Voici les informations sur ce patient" %></p>
                        </div>
                    </div>

                    <form action="${pageContext.request.contextPath}/api/patients" method="post">
                        <% if (patient != null && patient.getId() != null) { %>
                        <div class="fiche-qr-section">
                            <div class="fiche-qr-frame">
                                <img src="http://localhost:80/cdn/patient/[<%= patient.getId() %>]/qrcode/[<%= patient.getId() %>]-qrcode.png"
                                     alt="QR Code" class="fiche-qr-img"
                                     style="width: 150px; height: 150px; max-width: 100%; object-fit: contain;"
                                     onerror="this.style.display='none'; this.parentElement.innerHTML='<span class=\'fiche-qr-fallback\'>Non disponible</span>';">
                            </div>
                            <span class="fiche-qr-caption">
                                <i class="fas fa-qrcode"></i>
                                QR Code — Patient #<%= patient.getId() %>
                            </span>
                        </div>
                        <% } %>

                        <div class="form-group">
                            <label for="nom">
                                <i class="fas fa-id-card" style="color: var(--primary-500); margin-right: 0.3rem;"></i>
                                Nom
                            </label>
                            <input type="text" id="nom" name="nom"
                            value="<%= patient != null && patient.getNom() != null ? patient.getNom() : "" %>"
                            placeholder="Entrez le nom du patient" disabled>
                        </div>

                        <div class="form-group">
                            <label for="prenom">
                                <i class="fas fa-id-badge" style="color: var(--primary-500); margin-right: 0.3rem;"></i>
                                Prénom
                            </label>
                            <input type="text" id="prenom" name="prenom"
                            value="<%= patient != null && patient.getPrenom() != null ? patient.getPrenom() : "" %>"
                            placeholder="Entrez le prénom du patient" disabled>
                        </div>

                        <div class="form-group">
                            <label for="dateNaissance">
                                <i class="fas fa-calendar-alt" style="color: var(--primary-500); margin-right: 0.3rem;"></i>
                                Date de naissance
                            </label>
                            <input type="date" id="dateNaissance" name="dateNaissance"
                            value="<%= dateNaissance %>" disabled>
                        </div>

                        <div class="form-group">
                            <label>
                                <i class="fas fa-venus-mars" style="color: var(--primary-500); margin-right: 0.3rem;"></i>
                                Sexe
                            </label>
                            <div class="gender-selector">
                                <div class="gender-option">
                                    <input type="radio" id="sexe-m" name="sexe" value="M" <%= isMale ? "checked" : "" %> disabled>
                                    <label for="sexe-m">
                                        <i class="fas fa-mars"></i>
                                        Homme
                                    </label>
                                </div>
                                <div class="gender-option">
                                    <input type="radio" id="sexe-f" name="sexe" value="F" <%= isFemale ? "checked" : "" %> disabled>
                                    <label for="sexe-f">
                                        <i class="fas fa-venus"></i>
                                        Femme
                                    </label>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

    </body>
</html>
