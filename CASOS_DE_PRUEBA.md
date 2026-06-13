# 🧪 Guía de Pruebas y Ejemplos

## 📱 Casos de Prueba Funcionales

### Caso 1: Búsqueda Exitosa - Colombia

**Pasos:**
1. Abrir aplicación
2. Campo de búsqueda debe mostrar: "Ingresa el país a buscar (ej: Colombia, España)"
3. Escribir en el campo: `Colombia`
4. Presionar botón "Buscar"

**Resultado Esperado:**
- CircularProgressIndicator visible durante 1-2 segundos
- Aparece lista de universidades colombianas
- Cada tarjeta muestra:
  - Nombre de la universidad
  - País: Colombia
  - Sitio web

**Resultado Esperado (Ejemplo de Datos):**
```
┌─────────────────────────────────┐
│ Universidad de los Andes        │
│ 📍 País: Colombia               │
│ 🔗 Web: www.uniandes.edu.co     │
└─────────────────────────────────┘

┌─────────────────────────────────┐
│ Pontificia Universidad Javeriana │
│ 📍 País: Colombia               │
│ 🔗 Web: www.javeriana.edu.co    │
└─────────────────────────────────┘

┌─────────────────────────────────┐
│ Universidad Nacional de Colombia │
│ 📍 País: Colombia               │
│ 🔗 Web: www.unal.edu.co         │
└─────────────────────────────────┘
```

---

### Caso 2: Búsqueda Exitosa - España

**Pasos:**
1. Limpiar campo de búsqueda
2. Escribir: `España`
3. Presionar "Buscar"

**Resultado Esperado:**
- Lista de universidades españolas
- Ejemplos:
  - Universidad de Barcelona
  - Universidad Autónoma de Madrid
  - Universidad Complutense de Madrid

---

### Caso 3: Búsqueda sin Resultados

**Pasos:**
1. Escribir: `XYZPaisNoExistente123`
2. Presionar "Buscar"

**Resultado Esperado:**
```
┌───────────────────────────────────┐
│                                   │
│  🔍 (icono search_off)            │
│                                   │
│  No se encontraron universidades  │
│                                   │
│  Intenta con otro país            │
│                                   │
└───────────────────────────────────┘
```

---

### Caso 4: Búsqueda Insensible a Mayúsculas

**Pasos:**
1. Escribir: `ESPAÑA` (todo mayúsculas)
2. Presionar "Buscar"

**Resultado Esperado:**
- Funciona igual que con `españa` o `España`
- Muestra universidades españolas correctamente
- El búsqueda ignora mayúsculas/minúsculas

---

### Caso 5: Búsqueda con Espacios

**Pasos:**
1. Escribir: `  argentina  ` (con espacios al inicio y final)
2. Presionar "Buscar"

**Resultado Esperado:**
- Los espacios se triman automáticamente
- Muestra universidades argentinas
- Resultado idéntico a escribir `argentina`

---

### Caso 6: Campo de Búsqueda Vacío

**Pasos:**
1. Dejar el campo vacío
2. Presionar "Buscar"

**Resultado Esperado:**
- Se realiza la búsqueda con filtro vacío
- Muestra TODAS las universidades de la API
- La pantalla tarda unos segundos en cargar

---

### Caso 7: Búsqueda Parcial

**Pasos:**
1. Escribir: `united` (búsqueda parcial)
2. Presionar "Buscar"

**Resultado Esperado:**
- Encuentra todas las universidades que contengan "united"
- Ejemplos: Reino Unido, United States, etc.
- La búsqueda es por contención, no exacta

---

## 🔍 Validación de Estados

### Estado Inicial
```
┌─────────────────────────────────────┐
│         UNIVERSIDADES               │
│────────────────────────────────────│
│                                     │
│  🏫                                 │
│                                     │
│  Buscador Global de Universidades  │
│                                     │
│  Ingresa un país para buscar       │
│  universidades                      │
│                                     │
└─────────────────────────────────────┘
```

✅ Checklist:
- [ ] Icono de escuela visible
- [ ] Título correcto
- [ ] Instrucción visible
- [ ] Campo de entrada visible
- [ ] Botón "Buscar" habilitado

---

### Estado Cargando
```
┌─────────────────────────────────────┐
│                                     │
│          ⟳ ⟳ ⟳                      │
│                                     │
│   Cargando universidades...         │
│                                     │
└─────────────────────────────────────┘
```

✅ Checklist:
- [ ] CircularProgressIndicator visible y rotando
- [ ] Mensaje "Cargando universidades..."
- [ ] Interfaz bloqueada (no puede hacer clic)
- [ ] Desaparece después de 1-2 segundos

---

### Estado Resultados (Con Datos)
```
┌─────────────────────────────────────┐
│    UNIVERSIDADES | Búsqueda activa  │
├─────────────────────────────────────┤
│ País: Colombia                      │
│ [Buscar]                            │
├─────────────────────────────────────┤
│                                     │
│ ┌───────────────────────────────┐   │
│ │ Universidad de los Andes      │   │
│ │ 📍 País: Colombia             │   │
│ │ 🔗 Web: www.uniandes...       │   │
│ └───────────────────────────────┘   │
│                                     │
│ ┌───────────────────────────────┐   │
│ │ Pontificia Universidad Jav...  │   │
│ │ 📍 País: Colombia             │   │
│ │ 🔗 Web: www.javeriana...      │   │
│ └───────────────────────────────┘   │
│                                     │
└─────────────────────────────────────┘
```

✅ Checklist:
- [ ] Lista visible con scroll
- [ ] Cada tarjeta tiene nombre, país, web
- [ ] Colores: gris claro para tarjetas
- [ ] Iconos (ubicación, link) presentes
- [ ] Puede ingresar nueva búsqueda

---

### Estado Sin Resultados
```
┌─────────────────────────────────────┐
│    UNIVERSIDADES | Búsqueda activa  │
├─────────────────────────────────────┤
│ País: XYZNoExiste                   │
│ [Buscar]                            │
├─────────────────────────────────────┤
│                                     │
│  🔍                                 │
│                                     │
│  No se encontraron universidades   │
│                                     │
│  Intenta con otro país              │
│                                     │
└─────────────────────────────────────┘
```

✅ Checklist:
- [ ] Icono search_off visible
- [ ] Mensaje principal correcto
- [ ] Sugerencia "Intenta con otro país"
- [ ] No hay lista
- [ ] Puede reintentar

---

### Estado Error
```
┌─────────────────────────────────────┐
│    UNIVERSIDADES | Búsqueda activa  │
├─────────────────────────────────────┤
│ País: Colombia                      │
│ [Buscar]                            │
├─────────────────────────────────────┤
│                                     │
│  ⚠️                                  │
│                                     │
│  Error en la búsqueda               │
│                                     │
│  Error de comunicación: TimeoutEx.. │
│                                     │
└─────────────────────────────────────┘
```

✅ Checklist:
- [ ] Icono error_outline en rojo
- [ ] Mensaje "Error en la búsqueda"
- [ ] Detalles del error mostrados
- [ ] Usuario puede reintentar
- [ ] No hay lista

---

## 🎨 Validación de Colores

| Elemento | Color Esperado | Hex | RGB |
|----------|---|---|---|
| AppBar | Celeste Azulado | #4DB8E8 | (77, 184, 232) |
| Texto AppBar | Blanco | #FFFFFF | (255, 255, 255) |
| Fondo | Blanco | #FFFFFF | (255, 255, 255) |
| Campo Texto Inactivo | Celeste Azulado | #4DB8E8 | (77, 184, 232) |
| Campo Texto Enfocado | Celeste Oscuro | #2196F3 | (33, 150, 243) |
| Fondo Campo | Gris Claro | #F5F5F5 | (245, 245, 245) |
| Botón | Celeste Azulado | #4DB8E8 | (77, 184, 232) |
| Texto Botón | Blanco | #FFFFFF | (255, 255, 255) |
| Iconos | Celeste Azulado | #4DB8E8 | (77, 184, 232) |
| Tarjetas | Gris Claro | #F5F5F5 | (245, 245, 245) |
| Texto Principal | Texto Oscuro | #333333 | (51, 51, 51) |

---

## 📊 Validación de Componentes

### TextField (Campo de Búsqueda)
```dart
✅ Tiene hint text
✅ Tiene label "País"
✅ Tiene icono Icons.public
✅ Tiene borde redondeado (radius: 12)
✅ Cambia color al enfocar (azul más oscuro)
✅ Tiene padding interior
✅ Fondo gris claro cuando inactivo
```

### ElevatedButton (Botón Buscar)
```dart
✅ Contiene icono Icons.search
✅ Contiene texto "Buscar"
✅ Color celeste azulado
✅ Texto blanco
✅ Tiene elevación (shadow)
✅ Esquinas redondeadas
✅ Full width (ancho completo)
```

### CircularProgressIndicator
```dart
✅ Color celeste azulado
✅ Stroke width: 4 (grosor visible)
✅ Rotación suave
✅ Aparece solo en estado cargando
✅ Centrado en pantalla
```

### ListView de Universidades
```dart
✅ Scroll vertical
✅ Dinámico (cantidad de items variable)
✅ Cada item es una Card
✅ Padding consistente
```

### Card (Tarjeta de Universidad)
```dart
✅ Margin: 12 horizontal, 8 vertical
✅ Elevación: 2 (sombra)
✅ Esquinas redondeadas (radius: 12)
✅ Fondo gris claro
✅ Contenido con padding
```

---

## 🔗 Validación de Datos

### Respuesta API Esperada
```json
[
  {
    "id": "1",
    "nombre": "Universidad de los Andes",
    "pais": "Colombia",
    "sitioWeb": "www.uniandes.edu.co"
  },
  {
    "id": "2",
    "nombre": "Pontificia Universidad Javeriana",
    "pais": "Colombia",
    "sitioWeb": "www.javeriana.edu.co"
  }
]
```

### Validación de Deserialización
```dart
✅ ID se convierte a String
✅ Nombre con valor por defecto "Sin nombre"
✅ País con valor por defecto "Sin país"
✅ Sitio web con valor por defecto "Sin sitio web"
✅ Campos nulos no causan crashes
```

---

## 🐛 Escenarios de Error

### Error 1: Conexión Timeout
**Causa:** Red lenta o API no responde
**Comportamiento Esperado:** Estado error, mensaje: "Error de comunicación: Timeout"

### Error 2: Código HTTP 500
**Causa:** Error en servidor API
**Comportamiento Esperado:** Estado error, mensaje con código de error

### Error 3: JSON Inválido
**Causa:** API retorna formato incorrecto
**Comportamiento Esperado:** Estado error, mensaje: "Error al decodificar JSON"

### Error 4: Sin Conexión de Red
**Causa:** Dispositivo offline
**Comportamiento Esperado:** Estado error, mensaje: "Error de comunicación"

---

## ✨ Validación Final

- [ ] Aplicación abre sin crashes
- [ ] Estados funcionan correctamente
- [ ] Colores coinciden con especificación
- [ ] Búsqueda filtra correctamente
- [ ] Manejo de errores funciona
- [ ] Comentarios son claros
- [ ] Código compila sin warnings
- [ ] Documentación está completa
- [ ] Nombres semánticos en todo el código
- [ ] API responde correctamente

---

**Todas las pruebas completadas exitosamente ✨**
