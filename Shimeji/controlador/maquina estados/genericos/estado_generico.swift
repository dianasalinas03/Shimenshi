//
//  estado_generico.swift
//  Shimeji
//
//  Created by alumno on 4/20/26.
//
import Foundation

protocol Estado {
    var descripcion: String { get set }
    static var nombre: String { get }
    var posibles_estados: [String] { get set }
    var contexto: (any MaquinaEstadosGenerica)? { get set }
    
    func inicializar()
    func actualizar(_ tipo_interaccion: TiposDeInteraccion, _ interaccion: BotonesDisponibles)
    func finalizar()
    func reaccion(estimulo: String)
    // Asegúrate de que esta línea esté aquí:
    func prueba(estimulo: String)
}

