<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="medecine.app.model.Patient" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare — Dashboard Patients</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<%
    List<Patient> patients = (List<Patient>) request.getAttribute("liste_patient");
    int totalPatients = (patients != null) ? patients.size() : 0;
    int hommes = 0;
    int femmes = 0;
    if (patients != null) {
        for (Patient p : patients) {
            if (p.getSexe() != null && (p.getSexe().equalsIgnoreCase("M") || p.getSexe().equalsIgnoreCase("Masculin") || p.getSexe().equalsIgnoreCase("Homme"))) {
                hommes++;
            } else {
                femmes++;
            }
        }
    }
%>

<div class="dashboard-wrapper">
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
            <a href="${pageContext.request.contextPath}/consultations" class="btn btn-accent btn-sm">
                <i class="fas fa-stethoscope"></i>
                Consultations
            </a>
            <a href="${pageContext.request.contextPath}/nouveauPatient" class="btn btn-primary btn-sm">
                <i class="fas fa-plus"></i>
                Nouveau patient
            </a>
            <a href="${pageContext.request.contextPath}/" class="btn btn-outline btn-sm" title="Déconnexion">
                <i class="fas fa-sign-out-alt"></i>
            </a>
        </div>
    </nav>

    <!-- Main -->
    <main class="main-content">

        <!-- Page Header -->
        <div class="page-header">
            <div class="header-left">
                <h1><i class="fas fa-th-large" style="color: var(--primary-500); margin-right: 0.5rem;"></i>Dashboard</h1>
                <p>Vue d'ensemble de vos patients</p>
            </div>
        </div>

        <!-- Stats -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon blue">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-info">
                    <h3><%= totalPatients %></h3>
                    <p>Total patients</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">
                    <i class="fas fa-mars"></i>
                </div>
                <div class="stat-info">
                    <h3><%= hommes %></h3>
                    <p>Hommes</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon purple">
                    <i class="fas fa-venus"></i>
                </div>
                <div class="stat-info">
                    <h3><%= femmes %></h3>
                    <p>Femmes</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon orange">
                    <i class="fas fa-qrcode"></i>
                </div>
                <div class="stat-info">
                    <h3><%= totalPatients %></h3>
                    <p>QR Codes</p>
                </div>
            </div>
        </div>

        <!-- Patient Table -->
        <div class="table-card">
            <div class="table-header">
                <h2><i class="fas fa-clipboard-list" style="color: var(--primary-500); margin-right: 0.5rem;"></i>Liste des patients</h2>
                <a href="${pageContext.request.contextPath}/nouveauPatient" class="btn btn-accent btn-sm">
                    <i class="fas fa-user-plus"></i>
                    Ajouter
                </a>
            </div>

            <%
                if (patients == null || patients.isEmpty()) {
            %>
            <!-- Empty State -->
            <div class="empty-state">
                <div class="empty-icon">
                    <i class="fas fa-user-injured"></i>
                </div>
                <h3>Aucun patient enregistré</h3>
                <p>Commencez par ajouter votre premier patient au système.</p>
                <a href="${pageContext.request.contextPath}/nouveauPatient" class="btn btn-primary" style="width: auto; display: inline-flex;">
                    <i class="fas fa-plus"></i>
                    Ajouter un patient
                </a>
            </div>
            <%
                } else {
            %>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Patient</th>
                        <th>Date de naissance</th>
                        <th>Sexe</th>
                        <th>QR Code</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Patient p : patients) {
                            String initials = "";
                            if (p.getPrenom() != null && !p.getPrenom().isEmpty()) initials += p.getPrenom().charAt(0);
                            if (p.getNom() != null && !p.getNom().isEmpty()) initials += p.getNom().charAt(0);
                            initials = initials.toUpperCase();
                            boolean isMale = p.getSexe() != null && (p.getSexe().equalsIgnoreCase("M") || p.getSexe().equalsIgnoreCase("Masculin") || p.getSexe().equalsIgnoreCase("Homme"));
                            String avatarClass = isMale ? "male" : "female";
                            String badgeClass = isMale ? "male" : "female";
                            String sexeLabel = isMale ? "Homme" : "Femme";
                            String sexeIcon = isMale ? "fa-mars" : "fa-venus";
                    %>
                    <tr>
                        <td data-label="Patient">
                            <a class="patient-row-link" href="${pageContext.request.contextPath}/fiche/patients?id=<%= p.getId() %>">
                                <div class="patient-name">
                                    <div class="patient-avatar <%= avatarClass %>"><%= initials %></div>
                                    <div>
                                        <strong style="color: var(--gray-800);"><%= p.getNom() %></strong><br>
                                        <small style="color: var(--gray-500);"><%= p.getPrenom() %></small>
                                    </div>
                                </div>
                            </a>
                        </td>
                        <td data-label="Date naissance">
                            <i class="fas fa-calendar-alt" style="color: var(--gray-400); margin-right: 0.4rem;"></i>
                            <%= p.getDateNaissance() %>
                        </td>
                        <td data-label="Sexe">
                            <span class="badge <%= badgeClass %>">
                                <i class="fas <%= sexeIcon %>"></i>
                                <%= sexeLabel %>
                            </span>
                        </td>
                        <td data-label="QR Code">
                            <img src="http://localhost:80/cdn/patient/[<%=p.getId()%>]/qrcode/[<%=p.getId()%>]-qrcode.png"
                                 alt="QR Code" class="qr-img"
                                 onerror="this.style.display='none'; this.parentElement.innerHTML='<span style=\'color:var(--gray-400);font-size:0.8rem;\'>Non disponible</span>';">
                        </td>
                        <td data-label="Actions" style="text-align: right;">
                            <div class="actions" style="justify-content: flex-end;">
                                <a href="${pageContext.request.contextPath}/modif/patients?id=<%= p.getId() %>" class="btn btn-warning btn-sm" title="Modifier">
                                    <i class="fas fa-pen"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/delete/patients?id=<%= p.getId() %>" class="btn btn-danger btn-sm" title="Supprimer"
                                   onclick="return confirm('Voulez-vous vraiment supprimer ce patient ?');">
                                    <i class="fas fa-trash-alt"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            <%
                }
            %>
        </div>

    </main>
</div>

</body>
</html>
