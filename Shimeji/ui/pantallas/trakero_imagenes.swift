//
//  trakero_imagenes.swift
//  Shimeji
//
//  Created by alumno on 4/27/26.
//

import SwiftUI
import RealityKit
import mundo_virtual

struct SeguimientoImagenes: View {
    // 1. Conectamos con el cerebro de la app
    @Environment(ControladorAplicacion.self) var controlador

    var body: some View {
        ZStack {
            // --- CAPA 1: REALIDAD AUMENTADA ---
            RealityView { contenido in
                contenido.camera = .spatialTracking
                
                // Aquí usamos tu ancla "pompom"
                let ancla = AnchorEntity(.image(group: "imagenes", name: "pompom"))
                
                // Un cubo verde temporal (luego lo cambiaremos por las piezas del ajolote)
                let modelo_a_colocar = ModelEntity(mesh: .generateBox(size: 0.1), materials: [SimpleMaterial(color: .green, isMetallic: true)])
                
                ancla.addChild(modelo_a_colocar)
                contenido.add(ancla)
            }
            .gesture(SpatialTapGesture().targetedToAnyEntity().onEnded({ entidad_apachurrada in
                print("Se ha pulsado \(entidad_apachurrada)")
                // 2. Cuando tocas la pieza en el mundo real, sumamos una pieza
                controlador.piezaEncontrada()
            }))
            .background(Color.black)

            // --- CAPA 2: TU INTERFAZ PASTEL ---
            // Esto coloca los botones y la barra de progreso encima de la cámara
            VistaPrincipal()
        }
    }
}

#Preview {
    // Para que el preview no falle, le pasamos un controlador de prueba
    SeguimientoImagenes()
        .environment(ControladorAplicacion())
}

