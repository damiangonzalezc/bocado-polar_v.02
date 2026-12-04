// services/marketingService.ts · ms-marketing (cupones y carritos abandonados)

import apiClient from './apiClient';
import type { CanalData, CanalMarketing, CarritoAbandonado, Cupon, CuponData } from '../types';

class MarketingService {
    static async cupones(): Promise<Cupon[]> {
        const { data } = await apiClient.get<Cupon[]>('/cupones');
        return data;
    }

    static async crearCupon(datos: CuponData): Promise<Cupon> {
        const { data } = await apiClient.post<Cupon>('/cupones', datos);
        return data;
    }

    static async activarCupon(id: number, activo: boolean): Promise<Cupon> {
        const { data } = await apiClient.patch<Cupon>(`/cupones/${id}/activo`, { activo });
        return data;
    }

    static async abandonados(): Promise<CarritoAbandonado[]> {
        const { data } = await apiClient.get<CarritoAbandonado[]>('/carritos-abandonados');
        return data;
    }

    static async detectarAbandonados(): Promise<CarritoAbandonado[]> {
        const { data } = await apiClient.post<CarritoAbandonado[]>('/carritos-abandonados/detectar', null, { params: { horas: 2 } });
        return data;
    }

    static async enviarRescate(id: number, codigoCupon: string): Promise<CarritoAbandonado> {
        const { data } = await apiClient.post<CarritoAbandonado>(`/carritos-abandonados/${id}/rescate`, { codigoCupon });
        return data;
    }

    static async actualizarCupon(id: number, datos: CuponData): Promise<Cupon> {
        const { data } = await apiClient.put<Cupon>(`/cupones/${id}`, datos);
        return data;
    }

    static async eliminarCupon(id: number): Promise<void> {
        await apiClient.delete(`/cupones/${id}`);
    }

    /* ---- Canales de marketing ---- */

    static async canales(): Promise<CanalMarketing[]> {
        const { data } = await apiClient.get<CanalMarketing[]>('/canales');
        return data;
    }

    static async crearCanal(datos: CanalData): Promise<CanalMarketing> {
        const { data } = await apiClient.post<CanalMarketing>('/canales', datos);
        return data;
    }

    static async actualizarCanal(id: number, datos: CanalData): Promise<CanalMarketing> {
        const { data } = await apiClient.put<CanalMarketing>(`/canales/${id}`, datos);
        return data;
    }

    static async eliminarCanal(id: number): Promise<void> {
        await apiClient.delete(`/canales/${id}`);
    }
}

export default MarketingService;
