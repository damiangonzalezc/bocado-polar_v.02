package cl.bocadopolar.auth.client;

import java.util.Map;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import cl.bocadopolar.auth.model.Usuario;

/** Mantiene la ficha del repartidor en ms-reparto al crear, editar o eliminar un usuario REPARTIDOR. */
@Component
public class RepartoClient {

    private final RestClient http;

    public RepartoClient(RestClient.Builder builder, @Value("${bocado.servicios.reparto}") String url) {
        this.http = builder.baseUrl(url).build();
    }

    public void crearRepartidor(Usuario u) {
        Remoto.intentar("ms-reparto", () -> http.post()
                .uri("/api/v1/repartidores")
                .body(Map.of(
                        "usuarioId", u.getId(),
                        "nombre", u.nombreCompleto(),
                        "email", u.getEmail(),
                        "rut", u.getRut() == null ? "" : u.getRut()))
                .retrieve()
                .toBodilessEntity());
    }

    public void actualizarRepartidor(Usuario u) {
        Remoto.intentar("ms-reparto", () -> http.put()
                .uri("/api/v1/repartidores/{id}", u.getId())
                .body(Map.of(
                        "nombre", u.nombreCompleto(),
                        "email", u.getEmail(),
                        "rut", u.getRut() == null ? "" : u.getRut()))
                .retrieve()
                .toBodilessEntity());
    }

    /** Un repartidor eliminado o bloqueado queda «Fuera de servicio» para que no se le asignen rutas. */
    public void fueraDeServicio(Long usuarioId) {
        Remoto.intentar("ms-reparto", () -> http.patch()
                .uri("/api/v1/repartidores/{id}/disponibilidad", usuarioId)
                .body(Map.of("disponibilidad", "FUERA_SERVICIO"))
                .retrieve()
                .toBodilessEntity());
    }
}
