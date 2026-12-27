<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="medecine.app.model.Patient" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare — Nouvelle consultation</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<%
    List<Patient> patients = (List<Patient>) request.getAttribute("liste-patients");
    String dateInitiale = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
%>
<div class="form-page-wrapper">
    <div class="bg-pattern"></div>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/patients" class="nav-brand">
            <div class="nav-logo"><i class="fas fa-heartbeat"></i></div>
            <h2>MedCare</h2>
        </a>
        <div class="nav-actions">
            <a href="${pageContext.request.contextPath}/consultations" class="btn btn-outline btn-sm">
                <i class="fas fa-clipboard-list"></i> Historique
            </a>
            <a href="${pageContext.request.contextPath}/patients" class="btn btn-outline btn-sm">
                <i class="fas fa-users"></i> Patients
            </a>
        </div>
    </nav>

    <main class="form-container consultation-form-container">
        <section class="form-card consultation-form-card">
            <div class="form-title">
                <div class="title-icon"><i class="fas fa-stethoscope"></i></div>
                <div>
                    <h2>Nouvelle consultation</h2>
                    <p>Enregistrez les constantes du patient.</p>
                </div>
            </div>

            <% if (patients == null || patients.isEmpty()) { %>
                <div class="empty-state consultation-empty-state">
                    <div class="empty-icon"><i class="fas fa-user-plus"></i></div>
                    <h3>Aucun patient disponible</h3>
                    <p>Ajoutez un patient avant d’enregistrer une consultation.</p>
                    <a href="${pageContext.request.contextPath}/nouveauPatient" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Ajouter un patient
                    </a>
                </div>
            <% } else { %>
                <form action="${pageContext.request.contextPath}/nouvelle-consultation" method="post">
                    <div class="consultation-form-grid">
                        <div class="form-group consultation-field-wide">
                            <label for="patientId"><i class="fas fa-user-injured"></i> Patient</label>
                            <select name="patientId" id="patientId" required>
                                <% for (Patient patient : patients) { %>
                                    <option value="<%= patient.getId() %>"><%= patient.getNom() %> <%= patient.getPrenom() %></option>
                                <% } %>
                            </select>
                        </div>

                        <div class="form-group consultation-field-wide">
                            <label for="dateConsultation"><i class="fas fa-calendar-alt"></i> Date de consultation</label>
                            <input type="date" name="dateConsultation" id="dateConsultation"
                                   value="<%= dateInitiale %>" required>
                        </div>

                        <div class="form-group consultation-field-measure">
                            <label for="temperature"><i class="fas fa-temperature-half"></i> Température (°C)</label>
                            <input type="number" name="temperature" id="temperature" min="0" step="0.1"
                                   placeholder="Ex. 36.8" required>
                        </div>

                        <div class="form-group consultation-field-measure">
                            <label for="poids"><i class="fas fa-weight-scale"></i> Poids (kg)</label>
                            <input type="number" name="poids" id="poids" min="0" step="0.1"
                                   placeholder="Ex. 62.5" required>
                        </div>

                        <div class="form-group consultation-field-measure">
                            <label for="pulse"><i class="fas fa-heart-pulse"></i> Pouls (bpm)</label>
                            <input type="number" name="pulse" id="pulse" min="0" step="1"
                                   placeholder="Ex. 72" required>
                        </div>
                    </div>

                    <div class="form-actions consultation-form-actions">
                        <a href="${pageContext.request.contextPath}/consultations" class="btn btn-outline">
                            <i class="fas fa-arrow-left"></i> Annuler
                        </a>
                        <button type="submit" class="btn btn-success">
                            <i class="fas fa-check"></i> Enregistrer la consultation
                        </button>
                    </div>
                </form>
            <% } %>
        </section>
    </main>
</div>
</body>
</html>
