# 👉 Senalar-JR

Sistema de señalar con el brazo para FiveM inspirado en GTA Online.  
Permite a los jugadores señalar dinámicamente usando una tecla configurable.

Pointing system for FiveM inspired by GTA Online.  
Allows players to dynamically point using a configurable key.

---

# 📌 Características | Features

### 🇪🇸 Castellano

- Sistema de señalar estilo GTA Online
- Compatible con cualquier framework
- Tecla configurable desde `config.lua`
- Dos modos disponibles:
  - Hold Mode (mantener tecla)
  - Toggle Mode (activar/desactivar)
- Movimiento dinámico según cámara
- Optimizado y ligero
- Compatible con ESX, QBCore y standalone

### 🇬🇧 English

- GTA Online styled pointing system
- Compatible with any framework
- Configurable key from `config.lua`
- Two available modes:
  - Hold Mode
  - Toggle Mode
- Dynamic camera movement
- Optimized and lightweight
- Compatible with ESX, QBCore and standalone

---

# 🎮 Controles | Controls

Por defecto la tecla es:

By default the key is:

```lua
B

Puedes cambiarla desde:

You can change it from:

config.lua
⚙️ Configuración | Configuration
🇪🇸 Castellano
Config = {}

Config.PointKey = "B"

-- true = mantener tecla
-- false = toggle
Config.HoldMode = false
Modos disponibles
Valor	Descripción
true	Necesitas mantener la tecla pulsada
false	Pulsas una vez para señalar y otra para parar
🇬🇧 English
Config = {}

Config.PointKey = "B"

-- true = hold key
-- false = toggle
Config.HoldMode = false
Available modes
Value	Description
true	You must hold the key
false	Press once to point and again to stop
📥 Instalación | Installation
🇪🇸 Castellano
Descarga o clona el repositorio
Coloca la carpeta Señalar-JR en tu carpeta resources
Añade esto en tu server.cfg
ensure Señalar-JR
Reinicia el servidor
🇬🇧 English
Download or clone the repository
Place the Señalar-JR folder inside your resources folder
Add this to your server.cfg
ensure Señalar-JR
Restart your server
📁 Estructura | Structure
Señalar-JR/
│
├── client.lua
├── config.lua
├── fxmanifest.lua
└── README.md
⚡ Optimización | Optimization
🇪🇸 Castellano
Bajo consumo de recursos
Código optimizado
Sin loops innecesarios
Animación nativa de GTA Online
🇬🇧 English
Low resource usage
Optimized code
No unnecessary loops
Native GTA Online animation
🧠 Compatibilidad | Compatibility
ESX
QBCore
Standalone
OneSync
📜 Licencia | License
🇪🇸 Castellano

Este recurso puede utilizarse libremente en servidores personales y comerciales.

🇬🇧 English

This resource can be freely used on personal and commercial servers.

⭐ Créditos | Credits

Desarrollado por JR

Developed by JR