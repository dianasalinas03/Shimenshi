//
//  contextp.swift
//  Shimeji
//
//  Created by alumno on 5/6/26.
//

import Foundation

struct Contexto: Codable {
    var historia: String
    var personalidad: String
    var acciones_disponibles: [String]
    var estados_disponibles: [String]
    var estado_emocional: String
}

// Para usarlo en el juego, este será el valor que cargaremos:
// Historia: "Capi y Ajolote visitan la UACJ (Hollywood Arts). Ajolote fue atropellado por guardias en moto y sus piezas están regadas."
// Personalidad: "Guía amable, usa lenguaje sencillo tipo Pistas de Blue, pastel y tierno."
