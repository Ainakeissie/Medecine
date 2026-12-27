<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="medecine.app.model.Consultation" %>
<%@ page import="medecine.app.model.Patient" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare — Consultations</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<%
    List<Consultation> consultations = (List<Consultation>) request.getAttribute("consultations");
    Map<Long, String> statuts = (Map<Long, String>) request.getAttribute("statuts");
    int totalConsultations = consultations == null ? 0 : consultations.size();
%>
<div class="dashboard-wrapper">
    <div class="bg-pattern"></div>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/patients" class="nav-brand">
            <div class="nav-logo"><i class="fas fa-heartbeat"></i></div>
            <h2>MedCare</h2>
        </a>
        <div class="nav-actions">
            <a href="${pageContext.request.contextPath}/patients" class="btn btn-outline btn-sm">
                <i class="fas fa-users"></i> Patients
            </a>
            <a href="${pageContext.request.contextPath}/nouvelle-consultation" class="btn btn-accent btn-sm">
                <i class="fas fa-plus"></i> Nouvelle consultation
            </a>
        </div>
    </nav>

    <main class="main-content">
        <div class="page-header">
            <div class="header-left">
                <h1><i class="fas fa-stethoscope consultation-heading-icon"></i>Consultations</h1>
                <p>Suivez les constantes et l’historique des visites.</p>
            </div>
        </div>

        <div class="stats-row consultation-stats-row">
            <div class="stat-card">
                <div class="stat-icon blue"><i class="fas fa-clipboard-check"></i></div>
                <div class="stat-info">
                    <h3><%= totalConsultations %></h3>
                    <p>Consultations enregistrées</p>
                </div>
            </div>
        </div>

        <section class="table-card consultation-panel">
            <div class="table-header">
                <h2><i class="fas fa-notes-medical consultation-panel-icon"></i>Historique médical</h2>
                <a href="${pageContext.request.contextPath}/nouvelle-consultation" class="btn btn-accent btn-sm">
                    <i class="fas fa-plus"></i> Ajouter
                </a>
            </div>

            <% if (consultations == null || consultations.isEmpty()) { %>
                <div class="empty-state">
                    <div class="empty-icon"><i class="fas fa-stethoscope"></i></div>
                    <h3>Aucune consultation enregistrée</h3>
                    <p>Les nouvelles consultations apparaîtront ici.</p>
                    <a href="${pageContext.request.contextPath}/nouvelle-consultation" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Nouvelle consultation
                    </a>
                </div>
            <% } else { %>
                <div class="consultation-list">
                    <% for (Consultation consultation : consultations) {
                        Patient patient = consultation.getPatient();
                        String nomPatient = patient == null ? "Patient inconnu" : patient.getPrenom() + " " + patient.getNom();
                        String dateFormatee = consultation.getDateConsultation() == null
                                ? "Date non renseignée"
                                : new SimpleDateFormat("yyyy/MM/dd").format(consultation.getDateConsultation());
                        String statutConsultation = statuts == null ? null : statuts.get(consultation.getId());
                        if (statutConsultation == null) statutConsultation = "Non consulté";
                    %>
                        <article class="consultation-card">
                            <div class="consultation-card-header">
                                <div class="consultation-patient-mark"><i class="fas fa-user"></i></div>
                                <div class="consultation-patient-info">
                                    <h3><%= nomPatient %></h3>
                                    <span>Consultation médicale</span>
                                </div>
                                <div class="consultation-date">
                                    <i class="fas fa-calendar-day"></i>
                                    <%= dateFormatee %>
                                </div>
                            </div>

                            <div class="consultation-vitals">
                                <div class="consultation-vital temperature-vital">
                                    <span class="vital-icon"><i class="fas fa-temperature-half"></i></span>
                                    <div><span class="vital-label">Température</span><strong><%= consultation.getTemperature() %> <small>°C</small></strong></div>
                                </div>
                                <div class="consultation-vital weight-vital">
                                    <span class="vital-icon"><i class="fas fa-weight-scale"></i></span>
                                    <div><span class="vital-label">Poids</span><strong><%= consultation.getPoids() %> <small>kg</small></strong></div>
                                </div>
                                <div class="consultation-vital pulse-vital">
                                    <span class="vital-icon"><i class="fas fa-heart-pulse"></i></span>
                                    <div><span class="vital-label">Pouls</span><strong><%= consultation.getPulse() %> <small>bpm</small></strong></div>
                                </div>
                            </div>
                            <div class="consultation-status-footer">
                                <% if ("Non consulté".equalsIgnoreCase(statutConsultation)) { %>
                                    <a class="btn btn-success consultation-status-action"
                                       href="${pageContext.request.contextPath}/ordonnance?consultationId=<%= consultation.getId() %>">
                                        <i class="fas fa-stethoscope"></i> Consulter
                                    </a>
                                <% } else if ("Consulté".equalsIgnoreCase(statutConsultation)) { %>
                                    <span class="consultation-status-badge is-consulted">
                                        <i class="fas fa-circle-check"></i> Consulté
                                    </span>
                                <% } else { %>
                                    <span class="consultation-status-badge is-unknown">
                                        <i class="fas fa-circle-question"></i> <%= statutConsultation %>
                                    </span>
                                <% } %>
                            </div>
                        </article>
                    <% } %>
                </div>
            <% } %>
        </section>
    </main>
</div>
</body>
</html>
