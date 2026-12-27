package medecine.app.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import medecine.app.model.OrdonnanceFille;

public interface OrdonnanceFilleRepository extends JpaRepository<OrdonnanceFille, Long> {
    
}
