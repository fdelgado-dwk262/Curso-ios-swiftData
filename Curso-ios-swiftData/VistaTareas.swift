//
//  ContentView.swift
//  Curso-ios-swiftData
//
//  Created by Equipo 9 on 17/2/26.
//

// sistema de persistencia de datos
import SwiftData
import SwiftUI

// Usamo una class ya que swift data lo exige
@Model
class Tarea {
    var titulo: String
    var completada: Bool

    // inicializador obligatorio para swift data un init()
    init(titulo: String, completada: Bool = false) {
        self.titulo = titulo
        self.completada = completada
    }

}

struct VistaTareas: View {

    // inyectamos una variable de entorno
    // recuperamos el contexto del contenedor creado
    @Environment(\.modelContext) private var context

    // pasamos de State a Query así podemos recuperar los datos
    // @State private var tareas: [Tarea] = []
    // @Query private var tareas: [Tarea]
    // si queremos or denar modificamos la lnea anteriro y ponemos la siguiente
    @Query(sort: \Tarea.titulo) private var tareas: [Tarea]

    @State private var nuevaTarea: String = ""
    @State private var ocultarCompletadas: Bool = false

    // propiedad computada
    private var tareasFiltradas: [Tarea] {
        if ocultarCompletadas {
            return tareas.filter { !$0.completada }
        } else {
            return tareas
        }
    }

    var body: some View {

        NavigationStack {
            VStack {

                // agregar tarea
                HStack {
                    TextField("nueva tarea", text: $nuevaTarea)
                    Button("Agregar") {
                        let tarea = Tarea(titulo: nuevaTarea)
                        // no lo meteremos en un array sino de manera diferente
                        // modificamos la siguiente línea
                        //tareas.append(tarea)
                        // nos crea el array de tarea y los persiste
                        context.insert(tarea)
                        nuevaTarea = ""
                    }
                    .disabled(nuevaTarea.isEmpty)
                }
                .padding()

                // lista de tareas
                List {
                    ForEach(tareasFiltradas) { tarea in
                        HStack {
                            Text(tarea.titulo)
                                .strikethrough(tarea.completada)
                            Spacer()
                            if tarea.completada {
                                Image(systemName: "checkmark.square.fill")
                            }

                        }
                        .onTapGesture {
                            tarea.completada.toggle()
                        }
                    }
                    .onDelete { indices in
                        // comentamos lo siguiente ya que no es una array
                        // sino del contexto
                        // tareas.remove(atOffsets: indices)

                        // recorremso el array de datos persitentes y borramos el registro

                        for index in indices {
                            context.delete(tareas[index])

                        }

                    }
                }
            }
            .navigationTitle("Tareas para hacer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        ocultarCompletadas.toggle()
                    } label: {
                        Image(
                            systemName: ocultarCompletadas ? "eye.slash" : "eye"
                        )
                    }
                }
            }
        }

    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Tarea.self, configurations: config)

    // Insertamos un dato de ejemplo
    let tarea = Tarea(titulo: "comprar leche")
    container.mainContext.insert(tarea)

    return VistaTareas()
        .modelContainer(container)
}
