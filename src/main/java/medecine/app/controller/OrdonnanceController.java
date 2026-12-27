package medecine.app.controller;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.springframework.context.ApplicationContext;

import aina.annotation.MonController;
import aina.annotation.UrlMapping;
import aina.util.ModAndView;
import medecine.app.model.Consultation;
import medecine.app.model.HistoriqueStatutConsultation;
import medecine.app.model.Ordonnance;
import medecine.app.model.OrdonnanceFille;
import medecine.app.model.Statut;
import medecine.app.repository.ConsultationRepository;
import medecine.app.repository.HistoriqueStatutConsultationRepository;
import medecine.app.repository.OrdonnanceFilleRepository;
import medecine.app.repository.OrdonnanceRepository;
import medecine.app.repository.StatutRepository;
import medecine.app.service.StatutService;

@MonController
public class OrdonnanceController {
    @UrlMapping(value = "/ordonnance-patient", method = "GET")
    public ModAndView ordonnances(ApplicationContext context, Long consultationId) {
        ModAndView mav = new ModAndView();
        mav.setView("ordonnance-liste");
        mav.addValue("ordonnance", context.getBean(OrdonnanceRepository.class).findByConsultationId(consultationId));
        return mav;
    }

    @UrlMapping(value = "/ordonnance", method = "GET")
    public ModAndView ordonnance(ApplicationContext context, Long consultationId) {
        Consultation consultation = context.getBean(ConsultationRepository.class).findConsultationById(consultationId);
        ModAndView mav = new ModAndView();
        mav.setView("ordonnance-saisie");
        mav.addValue("consultation", consultation);
        return mav; 
    }

    @UrlMapping(value = "/nouvelle-ordonnance", method = "POST")
    public ModAndView save(Long consultationId, List<String> medicament, List<String> posologie, List<String> duree, ApplicationContext context) {
        Ordonnance ordonnance = new Ordonnance();
        Consultation consultation = context.getBean(ConsultationRepository.class).findConsultationById(consultationId);
        ordonnance.setConsultation(consultation);
        ordonnance = context.getBean(OrdonnanceRepository.class).save(ordonnance);

        for(int i = 0; i < medicament.size(); i++){
            OrdonnanceFille ordonnanceFille = new OrdonnanceFille();
            ordonnanceFille.setMedicament(medicament.get(i));
            ordonnanceFille.setPosologie(posologie.get(i));
            ordonnanceFille.setDuree(duree.get(i));
            ordonnanceFille.setOrdonnance(ordonnance);
            context.getBean(OrdonnanceFilleRepository.class).save(ordonnanceFille);
        }

        Statut statut_consulte = context.getBean(StatutRepository.class).findByLibelle("Consulté");

        HistoriqueStatutConsultation nouvelle_statut = new HistoriqueStatutConsultation();
        nouvelle_statut.setConsultation(consultation);
        nouvelle_statut.setStatut(statut_consulte);
        nouvelle_statut.setDateChangementStatut(new Date());
        context.getBean(HistoriqueStatutConsultationRepository.class).save(nouvelle_statut);

        ModAndView mav = new ModAndView();
        mav.setView("consultation-liste");
        context.getBean(StatutService.class).ajouterConsultationsEtStatuts(mav, context);
        return mav;
    }
}
