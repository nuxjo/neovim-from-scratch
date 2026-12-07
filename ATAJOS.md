# Atajos de teclado de Neovim

**Líder:** `Espacio`

## 1. Archivos y búsqueda

| Atajo | Función |
|---|---|
| `Espacio + e` | Abrir explorador Oil |
| `Espacio + ff` | Buscar archivos |
| `Espacio + fg` | Buscar texto en archivos |
| `Espacio + fb` | Buscar buffers abiertos |
| `Espacio + fh` | Buscar en la ayuda |
| `Espacio + w` | Guardar archivo |
| `Espacio + q` | Cerrar ventana |

## 2. Navegación y movimiento

| Atajo | Función |
|---|---|
| `Ctrl + d` | Bajar media pantalla y centrar |
| `Ctrl + u` | Subir media pantalla y centrar |
| `n` | Siguiente resultado de búsqueda y centrar |
| `N` | Resultado anterior de búsqueda y centrar |
| `Shift + h` | Buffer anterior |
| `Shift + l` | Buffer siguiente |
| `Espacio + bd` | Cerrar buffer actual |
| `Espacio + sv` | División vertical |
| `Espacio + sh` | División horizontal |
| `J` (selección visual) | Mover selección hacia abajo |
| `K` (selección visual) | Mover selección hacia arriba |

## 3. LSP y diagnósticos

| Atajo | Función |
|---|---|
| `gd` | Ir a la definición |
| `gr` | Buscar referencias |
| `K` | Mostrar documentación |
| `Espacio + rn` | Renombrar símbolo |
| `Espacio + ds` | Buscar símbolos del documento |
| `Espacio + ca` | Acciones de código |
| `Espacio + d` | Mostrar diagnóstico |
| `]d` | Siguiente diagnóstico |
| `[d` | Diagnóstico anterior |

## 4. Git y Lazygit

| Atajo | Función |
|---|---|
| `Espacio + gg` | Abrir Lazygit |

## 5. Depuración (DAP)

| Atajo | Función |
|---|---|
| `F5` | Iniciar o continuar |
| `F10` | Ejecutar siguiente línea |
| `F11` | Entrar en función |
| `F12` | Salir de función |
| `Espacio + b` | Alternar breakpoint |
| `Espacio + B` | Breakpoint condicional |
| `Espacio + du` | Desconectar depurador |
| `Espacio + dr` | Abrir REPL |
| `Espacio + dt` | Mostrar u ocultar interfaz DAP |

## 6. OpenCode (inteligencia artificial)

| Atajo | Función |
|---|---|
| `Espacio + ai` | Consultar OpenCode |
| `Espacio + as` | Seleccionar acción |
| `Ctrl + .` | Mostrar u ocultar OpenCode |

### Revisión de cambios (Diff)

Estos atajos funcionan dentro de la interfaz de revisión de OpenCode.

| Atajo | Función |
|---|---|
| `da` | Aceptar todos los cambios |
| `dr` | Rechazar todos los cambios |
| `dp` | Aceptar bloque actual |
| `do` | Rechazar bloque actual |
| `]c` | Siguiente cambio |
| `[c` | Cambio anterior |
| `q` | Cerrar revisión |

## 7. Comandos nativos de Neovim

| Comando | Función |
|---|---|
| `zz` | Centrar verticalmente la línea del cursor |
| `zt` | Colocar la línea del cursor arriba |
| `zb` | Colocar la línea del cursor abajo |
| `i` | Entrar en modo inserción |
| `Esc` | Volver al modo normal |
| `:w` | Guardar archivo |
| `:q` | Cerrar ventana |
| `:wq` | Guardar y cerrar |
| `:map` | Consultar mapeos |
| `:set wrap?` | Consultar ajuste de línea |

---

**Nota:** `Espacio` representa la tecla líder (`mapleader`). Los atajos de plugins pueden depender del contexto o del buffer en el que estés trabajando.

## 8. Estructura de la configuración

| Archivo / directorio | Responsabilidad |
|---|---|
| `init.lua` | Punto de entrada: carga los módulos de configuración |
| `lua/core/` | Configuración central: opciones, atajos, LSP, autocmds, formato y plugins |
| `lua/plugins/` | Configuración individual de cada plugin |
| `lua/themes/` | Tema visual personalizado Shien |
| `lsp/` | Configuración individual de los servidores LSP |
| `nvim-pack-lock.json` | Versiones fijadas de los plugins |
| `stylua.toml` | Reglas de formato para código Lua |
| `.gitignore` | Archivos y directorios excluidos de Git |
