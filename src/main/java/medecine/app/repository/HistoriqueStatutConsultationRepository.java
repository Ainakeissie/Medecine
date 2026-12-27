package medecine.app.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import medecine.app.model.HistoriqueStatutConsultation;

public interface HistoriqueStatutConsultationRepository extends JpaRepository<HistoriqueStatutConsultation, Long> {
    HistoriqueStatutConsultation findTopByConsultation_IdOrderByDateChangementStatutDesc(Long consultationId);
}
