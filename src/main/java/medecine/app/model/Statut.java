package medecine.app.model;

import java.util.List;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity
@Table(name = "statut")
public class Statut {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String libelle;

    @OneToMany(mappedBy = "statut")
    private List<HistoriqueStatutConsultation> historiqueStatutConsultations;

    public List<HistoriqueStatutConsultation> getHistoriqueStatutConsultations() {
        return historiqueStatutConsultations;
    }

    public void setHistoriqueStatutConsultations(List<HistoriqueStatutConsultation> historiqueStatutConsultations) {
        this.historiqueStatutConsultations = historiqueStatutConsultations;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }
}
