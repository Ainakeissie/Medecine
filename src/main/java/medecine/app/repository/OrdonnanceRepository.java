package medecine.app.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import medecine.app.model.Ordonnance;

public interface OrdonnanceRepository extends JpaRepository<Ordonnance, Long> {
    public Ordonnance findByConsultationId(Long consultationId);
}
