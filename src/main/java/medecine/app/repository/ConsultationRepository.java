package medecine.app.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import medecine.app.model.Consultation;

public interface ConsultationRepository extends JpaRepository<Consultation, Long> {
    public Consultation findConsultationById(Long consultationId);
}
