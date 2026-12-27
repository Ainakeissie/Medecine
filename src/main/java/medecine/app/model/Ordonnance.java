package medecine.app.model;

import java.util.List;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity
@Table(name = "ordonnance")
public class Ordonnance {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    @JoinColumn(name = "consultation_id", unique = true)
    private Consultation consultation;

    @OneToMany(mappedBy = "ordonnance")
    private List<OrdonnanceFille> ordonnanceFilles;

    public Consultation getConsultation() {
        return consultation;
    }

    public void setConsultation(Consultation consultation) {
        this.consultation = consultation;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public List<OrdonnanceFille> getOrdonnanceFilles() {
        return ordonnanceFilles;
    }

    public void setOrdonnanceFilles(List<OrdonnanceFille> ordonnanceFilles) {
        this.ordonnanceFilles = ordonnanceFilles;
    }
}
