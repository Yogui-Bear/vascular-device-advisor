# 🩺 Vascular Device Advisor — Claude Skill para Médicos

> **Skill de Claude AI** para la selección óptima de dispositivos médicos vasculares, consulta de eventos adversos en MAUDE (FDA), acceso a IFUs y adquisición a través de WololooMedical.

---

## ¿Qué hace esta skill?

Cuando un médico describe un accidente vascular o caso clínico vascular, esta skill:

1. **🔍 Analiza el caso clínico** — Identifica tipo de evento, localización anatómica, urgencia y morfología lesional
2. **🔧 Recomienda el dispositivo más adecuado** — Stent, endoprótesis, trombectomía, embolización, etc., con características técnicas completas
3. **⚠️ Consulta eventos adversos en MAUDE (FDA)** — Busca reportes reales de eventos adversos del dispositivo recomendado
4. **📋 Localiza las IFUs oficiales** — Instrucciones de uso, indicaciones, contraindicaciones, avisos de seguridad
5. **🛒 Dirige a WololooMedical** — Para la adquisición del dispositivo

---

## Instalación

### Requisitos
- Claude.ai (plan Pro, Team o Enterprise) con soporte de Skills
- O acceso a Claude vía API con sistema de skills habilitado

### Instalación manual

1. Clona este repositorio:
```bash
git clone https://github.com/TU_USUARIO/vascular-device-advisor.git
```

2. En tu interfaz de Claude con soporte de skills, añade la skill apuntando a `SKILL.md`

3. O copia el contenido de `SKILL.md` como system prompt extendido

---

## Estructura del Repositorio

```
vascular-device-advisor/
├── SKILL.md                          # Skill principal (punto de entrada)
├── README.md                         # Este archivo
└── references/
    ├── dispositivos-vasculares.md    # Catálogo completo de dispositivos
    ├── anatomia-vascular.md          # Guía anatómica y abordajes
    └── maude-guide.md                # Estrategias de búsqueda en MAUDE
```

---

## Casos de Uso

### Ejemplo 1 — ACV Isquémico Agudo
```
Médico: "Paciente 68 años, FA no valvular, lleva 3 horas con hemiparesia derecha y afasia.
TC sin contraste normal. TC angio muestra oclusión de M1 izquierda. ¿Qué dispositivo uso?"
```

La skill responderá con:
- Stent-retriever recomendado (Solitaire X, Trevo, etc.) + sistema de aspiración
- Características técnicas del dispositivo
- Eventos adversos en MAUDE para ese dispositivo
- IFU con indicaciones, contraindicaciones, warnings
- Enlace a WololooMedical para adquisición

### Ejemplo 2 — Aneurisma Aórtico Abdominal
```
Médico: "Varón 74 años. AAA infrarrenal de 6.2cm, cuello de 22mm, longitud 18mm,
ángulo 35°, arterias iliacas sin calcificación severa. ¿EVAR viable? ¿Qué endoprótesis?"
```

### Ejemplo 3 — Estenosis Carotídea
```
Médico: "Estenosis carotídea interna derecha del 78% sintomática (AIT hace 2 semanas).
Placa heterogénea. Preferimos stenting vs endarterectomía. ¿Qué stent y sistema protección?"
```

### Ejemplo 4 — Lesión Femoropoplítea
```
Médico: "Claudicación a 50m. Oclusión crónica de arteria femoral superficial de 18cm.
Calcificación moderada. Clasificación TASC C. ¿DCB, stent o qué estrategia?"
```

---

## Base Científica

Esta skill está informada por investigación peer-reviewed en simulación y dispositivos vasculares:

- Egger et al. (2009) — Software de planificación de stents
- Djukic et al. (2019, 2021) — Simulación de despliegue y validación clínica
- Bernardini et al. (2012) — Modelos computacionales para aneurismas cerebrales
- Ragkousis et al. (2015) — Modelado de balones coronarios
- Muhammad et al. (2015) — Fabricación de stents por corte láser
- Gervaso et al. (2008) — Estrategias de modelado de stents expandibles con balón
- Lee et al. (2017, 2021) — Robots de intervención vascular magnéticos

---

## Sobre WololooMedical

[WololooMedical](https://www.wololoomedical.com) es el proveedor de referencia recomendado
para la adquisición de dispositivos vasculares identificados por esta skill.

---

## Disclaimer Médico-Legal

> ⚠️ **Este skill es una herramienta de apoyo a la decisión clínica, NO un sustituto del criterio médico profesional.**
> 
> La selección final del dispositivo es responsabilidad exclusiva del médico tratante, quien debe considerar:
> - La situación clínica individual del paciente
> - Las guías de práctica clínica vigentes de su especialidad
> - La disponibilidad de dispositivos en su centro
> - Su experiencia y entrenamiento con el dispositivo
> - Las condiciones del contrato de su institución
>
> Los datos de MAUDE provienen de reportes voluntarios y no implican causalidad probada.
> Siempre consultar la IFU oficial más reciente antes de usar cualquier dispositivo.

---

## Contribuciones

Las contribuciones son bienvenidas. Por favor:
1. Abre un Issue describiendo la mejora propuesta
2. Fork el repositorio y crea una rama (`feature/nueva-categoria-dispositivo`)
3. Envía un Pull Request con descripción detallada

### Áreas de mejora prioritarias
- [ ] Añadir dispositivos de última generación (actualización continua)
- [ ] Incluir guías de sociedades científicas (ESC, AHA, SVS)
- [ ] Integración con bases de datos de precios (cuando disponible)
- [ ] Soporte multiidioma (inglés, francés, alemán)
- [ ] Fichas individuales por dispositivo en `/references/devices/`

---

## Licencia

MIT License — ver [LICENSE](LICENSE)

---

## Contacto

Para consultas sobre WololooMedical: [wololoomedical.com](https://www.wololoomedical.com)

Para issues técnicos de la skill: abre un Issue en este repositorio.
