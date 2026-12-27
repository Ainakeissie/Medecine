package medecine.app.model;

import java.util.Date;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import medecine.app.repository.HistoriqueStatutConsultationRepository;

@Entity
@Table(name = "consultation")
public class Consultation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private double temperature;

    @Column(nullable = false)
    private double poids;

    @Column(nullable = false)
    private double pulse;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private Patient patient;

    private Date dateConsultation;

    @OneToMany(mappedBy = "consultation")
    private List<HistoriqueStatutConsultation> historiqueStatutConsultations;

    public List<HistoriqueStatutConsultation> getHistoriqueStatutConsultations() {
        return historiqueStatutConsultations;
    }

    public void setHistoriqueStatutConsultations(List<HistoriqueStatutConsultation> historiqueStatutConsultations) {
        this.historiqueStatutConsultations = historiqueStatutConsultations;
    }

    public Date getDateConsultation() {
        return dateConsultation;
    }

    public void setDateConsultation(Date dateConsultation) {
        this.dateConsultation = dateConsultation;
    }

    public Patient getPatient() {
        return patient;
    }

    public void setPatient(Patient patient) {
        this.patient = patient;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public double getTemperature() {
        return temperature;
    }

    public void setTemperature(double temperature) {
        this.temperature = temperature;
    }

    public double getPoids() {
        return poids;
    }

    public void setPoids(double poids) {
        this.poids = poids;
    }

    public double getPulse() {
        return pulse;
    }

    public void setPulse(double pulse) {
        this.pulse = pulse;
    }
}
