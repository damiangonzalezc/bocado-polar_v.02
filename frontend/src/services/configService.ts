// services/configService.ts · ms-config (zonas de envío, IVA y reglas de negocio)

import apiClient from './apiClient';
import type { ConfiguracionGlobal, EmpresaLogistica, ReglaNegocio, ZonaEnvio } from '../types';

class ConfigService {
    static async zonas(soloActivas = true): Promise<ZonaEnvio[]> {
        const { data } = await apiClient.get<ZonaEnvio[]>('/zonas', { params: soloActivas ? { activas: true } : {} });
        return data;
    }

    static async actualizarZona(zona: ZonaEnvio): Promise<ZonaEnvio> {
        const { data } = await apiClient.put<ZonaEnvio>(`/zonas/${zona.id}`, {
            comuna: zona.comuna,
            tarifa: zona.tarifa,
            activa: zona.activa,
        });
        return data;
    }

    static async crearZona(comuna: string, tarifa: number): Promise<ZonaEnvio> {
        const { data } = await apiClient.post<ZonaEnvio>('/zonas', { comuna, tarifa, activa: true });
        return data;
    }

    static async configuracion(): Promise<ConfiguracionGlobal> {
        const { data } = await apiClient.get<ConfiguracionGlobal>('/configuracion');
        return data;
    }

    static async guardarConfiguracion(c: Omit<ConfiguracionGlobal, 'id'>): Promise<ConfiguracionGlobal> {
        const { data } = await apiClient.put<ConfiguracionGlobal>('/configuracion', c);
        return data;
    }

    static async reglas(): Promise<ReglaNegocio[]> {
        const { data } = await apiClient.get<ReglaNegocio[]>('/reglas');
        return data;
    }

    static async actualizarRegla(codigo: string, valor: number): Promise<ReglaNegocio> {
        const { data } = await apiClient.put<ReglaNegocio>(`/reglas/${codigo}`, { valor });
        return data;
    }

    static async eliminarZona(id: number): Promise<void> {
        await apiClient.delete(`/zonas/${id}`);
    }

    static async crearRegla(regla: { codigo: string; descripcion: string; valor: number; unidad?: string }): Promise<ReglaNegocio> {
        const { data } = await apiClient.post<ReglaNegocio>('/reglas', regla);
        return data;
    }

    static async editarRegla(codigo: string, valor: number, descripcion: string, unidad?: string): Promise<ReglaNegocio> {
        const { data } = await apiClient.put<ReglaNegocio>(`/reglas/${codigo}`, { valor, descripcion, unidad });
        return data;
    }

    static async eliminarRegla(codigo: string): Promise<void> {
        await apiClient.delete(`/reglas/${codigo}`);
    }

    /* ---- Empresas de logística ---- */

    static async empresas(): Promise<EmpresaLogistica[]> {
        const { data } = await apiClient.get<EmpresaLogistica[]>('/empresas-logistica');
        return data;
    }

    static async crearEmpresa(datos: Omit<EmpresaLogistica, 'id'>): Promise<EmpresaLogistica> {
        const { data } = await apiClient.post<EmpresaLogistica>('/empresas-logistica', datos);
        return data;
    }

    static async actualizarEmpresa(id: number, datos: Omit<EmpresaLogistica, 'id'>): Promise<EmpresaLogistica> {
        const { data } = await apiClient.put<EmpresaLogistica>(`/empresas-logistica/${id}`, datos);
        return data;
    }

    static async eliminarEmpresa(id: number): Promise<void> {
        await apiClient.delete(`/empresas-logistica/${id}`);
    }
}

export default ConfigService;
