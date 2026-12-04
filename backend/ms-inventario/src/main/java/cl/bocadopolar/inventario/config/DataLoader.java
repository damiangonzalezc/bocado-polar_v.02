package cl.bocadopolar.inventario.config;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

import cl.bocadopolar.inventario.model.Lote;
import cl.bocadopolar.inventario.model.MovimientoStock;
import cl.bocadopolar.inventario.model.TipoMovimiento;
import cl.bocadopolar.inventario.repository.LoteRepository;
import cl.bocadopolar.inventario.repository.MovimientoStockRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

/**
 * Inventario de ejemplo para los productos 1..6 de ms-catalogo.
 * <ul>
 * <li>Base vacía: crea los lotes iniciales (Mix Mariscos queda en stock crítico).</li>
 * <li>Base con datos: si un producto se quedó sin stock utilizable (agotado o lotes vencidos),
 * agrega un lote de reposición con vencimiento a futuro. Así la tienda nunca queda "Agotado"
 * al volver a iniciar el proyecto después de varios días.</li>
 * </ul>
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "bocado.semilla.habilitada", havingValue = "true", matchIfMissing = true)
public class DataLoader implements CommandLineRunner {

    /** Bajo este disponible (kg) un producto se repone al iniciar. */
    private static final BigDecimal MINIMO_REPOSICION = new BigDecimal("5");

    private record Semilla(Long productoId, String nombre, String prefijo, String kg, int dias, Double temp) {
    }

    private static final List<Semilla> SEMILLAS = List.of(
            new Semilla(1L, "Salmón Premium", "SAL", "60", 40, -18.0),
            new Semilla(2L, "Filete de Reineta", "REI", "54", 35, -18.0),
            new Semilla(3L, "Camarón Pelado", "CAM", "42", 30, -17.0),
            new Semilla(4L, "Pulpo Cocido", "PUL", "31", 45, -16.5),
            new Semilla(5L, "Merluza Austral", "MER", "75", 38, -18.0),
            new Semilla(6L, "Mix Mariscos", "MIX", "28", 25, -17.0));

    private final LoteRepository loteRepository;
    private final MovimientoStockRepository movimientoRepository;

    @Override
    public void run(String... args) {
        if (loteRepository.count() == 0) {
            cargaInicial();
            return;
        }
        reponerAgotados();
    }

    private void cargaInicial() {
        lote(1L, "Salmón Premium", "SAL-2609-A", "60", 12, -18.0, "Carga inicial");
        lote(1L, "Salmón Premium", "SAL-2610-B", "26", 25, -18.0, "Carga inicial");
        lote(2L, "Filete de Reineta", "REI-2609-B", "54", 9, -18.0, "Carga inicial");
        lote(3L, "Camarón Pelado", "CAM-2609-C", "42", 7, -17.0, "Carga inicial");
        lote(4L, "Pulpo Cocido", "PUL-2609-D", "31", 15, -16.0, "Carga inicial");
        lote(5L, "Merluza Austral", "MER-2609-E", "75", 19, -18.0, "Carga inicial");
        lote(6L, "Mix Mariscos", "MIX-2609-F", "28", 5, -14.0, "Carga inicial");
        log.info("ms-inventario: lotes de ejemplo creados");
    }

    private void reponerAgotados() {
        String sufijo = LocalDate.now().format(DateTimeFormatter.ofPattern("yyMMdd"));
        int repuestos = 0;
        for (Semilla s : SEMILLAS) {
            BigDecimal disponible = loteRepository.findByProductoIdOrderByVencimientoAsc(s.productoId()).stream()
                    .filter(Lote::utilizable)
                    .map(Lote::getDisponibleKg)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            if (disponible.compareTo(MINIMO_REPOSICION) >= 0) {
                continue;
            }
            String codigo = s.prefijo() + "-" + sufijo + "-R";
            boolean yaExiste = loteRepository.findAll().stream().anyMatch(l -> codigo.equals(l.getCodigoLote()));
            if (yaExiste) {
                continue;
            }
            lote(s.productoId(), s.nombre(), codigo, s.kg(), s.dias(), s.temp(), "Reposición automática");
            repuestos++;
        }
        if (repuestos > 0) {
            log.info("ms-inventario: {} producto(s) sin stock se repusieron con lotes nuevos", repuestos);
        }
    }

    private void lote(Long productoId, String nombre, String codigo, String kg, int dias, Double temp, String motivo) {
        Lote l = new Lote();
        l.setProductoId(productoId);
        l.setProductoNombre(nombre);
        l.setCodigoLote(codigo);
        l.setStockKg(new BigDecimal(kg));
        l.setReservadoKg(BigDecimal.ZERO);
        l.setVencimiento(LocalDate.now().plusDays(dias));
        l.setTempAlmacenaje(temp);
        l.setBloqueado(false);
        l.setIngreso(Instant.now());
        l = loteRepository.save(l);
        movimientoRepository.save(new MovimientoStock(null, l.getId(), productoId, TipoMovimiento.ENTRADA,
                motivo, l.getStockKg(), Instant.now(), 3L));
    }
}
