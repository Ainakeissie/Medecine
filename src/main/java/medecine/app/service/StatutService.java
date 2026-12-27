package medecine.app.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.context.ApplicationContext;

import aina.util.ModAndView;
import medecine.app.model.Consultation;
import medecine.app.model.HistoriqueStatutConsultation;
import medecine.app.repository.ConsultationRepository;
import medecine.app.repository.HistoriqueStatutConsultationRepository;

public class StatutService {

    public void ajouterConsultationsEtStatuts(ModAndView mav, ApplicationContext context) {
        List<Consultation> consultations = context.getBean(ConsultationRepository.class).findAll();
        HistoriqueStatutConsultationRepository historiqueRepository =
                context.getBean(HistoriqueStatutConsultationRepository.class);
        Map<Long, String> statuts = new HashMap<>();

        for (Consultation consultation : consultations) {
            HistoriqueStatutConsultation dernier = historiqueRepository
                    .findTopByConsultation_IdOrderByDateChangementStatutDesc(consultation.getId());
            String libelle = dernier == null || dernier.getStatut() == null
                    ? "Non consulté"
                    : dernier.getStatut().getLibelle();
            statuts.put(consultation.getId(), libelle);
        }

        mav.addValue("consultations", consultations);
        mav.addValue("statuts", statuts);
    }
}
