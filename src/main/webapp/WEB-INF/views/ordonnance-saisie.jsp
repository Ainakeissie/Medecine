<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare — Nouvelle ordonnance</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>
<div class="form-page-wrapper">
    <div class="bg-pattern"></div>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/patients" class="nav-brand">
            <div class="nav-logo"><i class="fas fa-heartbeat"></i></div>
            <h2>MedCare</h2>
        </a>
        <div class="nav-actions">
            <a href="${pageContext.request.contextPath}/consultations" class="btn btn-outline btn-sm">
                <i class="fas fa-arrow-left"></i> Consultations
            </a>
        </div>
    </nav>

    <main class="form-container ordonnance-form-container">
        <section class="form-card ordonnance-form-card">
            <div class="form-title">
                <div class="title-icon"><i class="fas fa-prescription"></i></div>
                <div>
                    <h2>Nouvelle ordonnance</h2>
                    <p>Ajoutez un médicament et indiquez sa posologie.</p>
                </div>
            </div>

            <div class="ordonnance-consultation-context">
                <span><i class="fas fa-stethoscope"></i> Consultation concernée</span>
                <strong>#${consultation.id}</strong>
            </div>

            <form action="${pageContext.request.contextPath}/nouvelle-ordonnance" method="post">
                <input type="hidden" name="consultationId" value="${consultation.id}">

                <section class="ordonnance-vitals-panel" aria-label="Constantes de la consultation">
                    <div class="ordonnance-vitals-heading">
                        <span class="ordonnance-vitals-heading-icon"><i class="fas fa-chart-line"></i></span>
                        <div>
                            <h3>Constantes relevées</h3>
                            <p>Mesures enregistrées pendant cette consultation</p>
                        </div>
                    </div>

                    <div class="ordonnance-consultation-vitals">
                        <div class="ordonnance-consultation-vital temperature-vital">
                            <span class="vital-icon"><i class="fas fa-temperature-half"></i></span>
                            <span class="vital-label">Température</span>
                            <strong>${consultation.temperature}<small>°C</small></strong>
                        </div>
                        <div class="ordonnance-consultation-vital weight-vital">
                            <span class="vital-icon"><i class="fas fa-weight-scale"></i></span>
                            <span class="vital-label">Poids</span>
                            <strong>${consultation.poids}<small>kg</small></strong>
                        </div>
                        <div class="ordonnance-consultation-vital pulse-vital">
                            <span class="vital-icon"><i class="fas fa-heart-pulse"></i></span>
                            <span class="vital-label">Pouls</span>
                            <strong>${consultation.pulse}<small>bpm</small></strong>
                        </div>
                    </div>
                </section>

                <div id="ordonnance-medication-list" class="ordonnance-medication-list">
                    <div class="ordonnance-medication-group" data-medication-group>
                        <div class="form-group">
                            <label for="medicament-1"><i class="fas fa-pills"></i> Médicament</label>
                            <div class="ordonnance-medication-input-row">
                                <input type="text" name="medicament" id="medicament-1"
                                       placeholder="Ex. Paracétamol" required>
                                <button type="button" id="ajouter-medicament"
                                        class="ordonnance-medication-action ordonnance-medication-add"
                                        aria-label="Ajouter un médicament" title="Ajouter un médicament">
                                    <i class="fas fa-plus" aria-hidden="true"></i>
                                </button>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="posologie-1"><i class="fas fa-prescription-bottle-medical"></i> Posologie</label>
                            <input type="text" name="posologie" id="posologie-1"
                                   placeholder="Ex. 1-1-1" required>
                        </div>

                        <div class="form-group">
                            <label for="duree-1"><i class="fas fa-calendar-days"></i> Durée du traitement</label>
                            <input type="text" name="duree" id="duree-1"
                                   placeholder="Ex. 5 jours" required>
                        </div>
                    </div>
                </div>

                <template id="ordonnance-medication-template">
                    <div class="ordonnance-medication-group" data-medication-group>
                        <div class="form-group">
                            <label for="medicament-template"><i class="fas fa-pills"></i> Médicament</label>
                            <div class="ordonnance-medication-input-row">
                                <input type="text" name="medicament" id="medicament-template"
                                       placeholder="Ex. Paracétamol" required>
                                <button type="button"
                                        class="ordonnance-medication-action ordonnance-medication-remove"
                                        aria-label="Supprimer cette prescription"
                                        title="Supprimer cette prescription">
                                    <i class="fas fa-minus" aria-hidden="true"></i>
                                </button>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="posologie-template"><i class="fas fa-prescription-bottle-medical"></i> Posologie</label>
                            <input type="text" name="posologie" id="posologie-template"
                                   placeholder="Ex. 1-1-1" required>
                        </div>

                        <div class="form-group">
                            <label for="duree-template"><i class="fas fa-calendar-days"></i> Durée du traitement</label>
                            <input type="text" name="duree" id="duree-template"
                                   placeholder="Ex. 5 jours" required>
                        </div>
                    </div>
                </template>

                <div class="form-actions ordonnance-form-actions">
                    <a href="${pageContext.request.contextPath}/consultations" class="btn btn-outline">
                        <i class="fas fa-xmark"></i> Annuler
                    </a>
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-check"></i> Enregistrer l’ordonnance
                    </button>
                </div>
            </form>
        </section>
    </main>
</div>
<script>
    (() => {
        const list = document.getElementById('ordonnance-medication-list');
        const template = document.getElementById('ordonnance-medication-template');
        const addButton = document.getElementById('ajouter-medicament');
        let nextIndex = 2;

        addButton.addEventListener('click', () => {
            const group = template.content.firstElementChild.cloneNode(true);
            const medicament = group.querySelector('input[name="medicament"]');
            const posologie = group.querySelector('input[name="posologie"]');
            const duree = group.querySelector('input[name="duree"]');
            const medicamentId = `medicament-${nextIndex}`;
            const posologieId = `posologie-${nextIndex}`;
            const dureeId = `duree-${nextIndex}`;

            medicament.id = medicamentId;
            posologie.id = posologieId;
            duree.id = dureeId;
            group.querySelector('label[for="medicament-template"]').htmlFor = medicamentId;
            group.querySelector('label[for="posologie-template"]').htmlFor = posologieId;
            group.querySelector('label[for="duree-template"]').htmlFor = dureeId;
            group.querySelector('.ordonnance-medication-remove').addEventListener('click', () => {
                group.remove();
            });

            list.appendChild(group);
            medicament.focus();
            nextIndex++;
        });
    })();
</script>
</body>
</html>
