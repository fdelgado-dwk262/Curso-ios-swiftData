//
//  Curso_ios_swiftDataApp.swift
//  Curso-ios-swiftData
//
//  Created by Equipo 9 on 17/2/26.
//

import SwiftUI
import SwiftData // <--- hace su magia negra por debajo

@main
struct Curso_ios_swiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            VistaTareas()
        }
        // crea un contenedor del cual obtenemos un contexto
        // para el uso del SwiftData
        .modelContainer(for: Tarea.self)
    }
}
