package medecine.app.controller;

import java.util.Date;

import org.springframework.context.ApplicationContext;

import aina.annotation.MonController;
import aina.annotation.UrlMapping;
import aina.util.ModAndView;
import medecine.app.model.Consultation;
import medecine.app.model.HistoriqueStatutConsultation;
import medecine.app.model.Patient;
import medecine.app.model.Statut;
import medecine.app.repository.ConsultationRepository;
import medecine.app.repository.HistoriqueStatutConsultationRepository;
import medecine.app.repository.PatientRepository;
import medecine.app.repository.StatutRepository;
import medecine.app.service.StatutService;

@MonController
public class ConsultationController {
    @UrlMapping(value = "/consultations", method = "GET")
    public ModAndView consultations(ApplicationContext context) {
        ModAndView mav = new ModAndView();
        mav.setView("consultation-liste");
        context.getBean(StatutService.class).ajouterConsultationsEtStatuts(mav, context);
        return mav;
    }

    @UrlMapping(value = "/nouvelle-consultation", method = "GET")
    public ModAndView nouvelleConsultation(ApplicationContext context) {
        ModAndView mav = new ModAndView();
        mav.setView("consultation-saisie");
        mav.addValue("liste-patients", context.getBean(PatientRepository.class).findAll());
        return mav;
    }

    @UrlMapping(value = "/nouvelle-consultation", method = "POST")
    public ModAndView save(Long patientId, Date dateConsultation, double temperature, double poids,
            double pulse,
            ApplicationContext context) {
        Patient patient = context.getBean(PatientRepository.class)
                .findById(patientId)
                .orElseThrow(() -> new IllegalArgumentException("Patient introuvable : " + patientId));

        Consultation consultation = new Consultation();
        consultation.setPatient(patient);
        consultation.setDateConsultation(dateConsultation);
        consultation.setTemperature(temperature);
        consultation.setPoids(poids);
        consultation.setPulse(pulse);

        context.getBean(ConsultationRepository.class).save(consultation);

        HistoriqueStatutConsultation historique = new HistoriqueStatutConsultation();
        historique.setConsultation(consultation);

        Statut statutInitial = context.getBean(StatutRepository.class).findByLibelle("Non consulté");
        if (statutInitial == null) {
            throw new IllegalStateException("Statut initial 'Non consulté' introuvable dans la base de données.");
        }

        historique.setStatut(statutInitial);
        historique.setDateChangementStatut(new Date());

        context.getBean(HistoriqueStatutConsultationRepository.class).save(historique);

        ModAndView mav = new ModAndView();
        mav.setView("consultation-liste");
        context.getBean(StatutService.class).ajouterConsultationsEtStatuts(mav, context);
        return mav;
    }
}
