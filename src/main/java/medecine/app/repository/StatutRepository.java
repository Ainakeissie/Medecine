package medecine.app.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import medecine.app.model.Statut;

public interface StatutRepository extends JpaRepository<Statut, Long> {
    Statut findByLibelle(String libelle);
    
}
