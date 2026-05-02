# Guía de Búsqueda en MAUDE (FDA)

## ¿Qué es MAUDE?

MAUDE (Manufacturer and User Facility Device Experience) es la base de datos del FDA que recoge
reportes de eventos adversos relacionados con dispositivos médicos. Incluye:
- Reportes obligatorios de fabricantes (MDR - Medical Device Reports)
- Reportes voluntarios de profesionales de la salud y pacientes
- Reportes de instalaciones de uso (hospitales, clínicas)

**URL principal**: https://www.accessdata.fda.gov/scripts/cdrh/cfdocs/cfmaude/search.cfm

---

## Estrategias de Búsqueda

### Búsqueda por nombre de marca
```
"[Nombre comercial]" MAUDE adverse events FDA
Ejemplo: "Solitaire" MAUDE adverse events FDA stent retriever
```

### Búsqueda por fabricante
```
"[Fabricante]" MAUDE medical device report vascular
Ejemplo: "Medtronic" MAUDE stent-retriever cerebrovascular
```

### Búsqueda directa en MAUDE
Accede a: https://www.accessdata.fda.gov/scripts/cdrh/cfdocs/cfmaude/search.cfm
Campos de búsqueda:
- **Brand Name**: nombre comercial exacto
- **Generic Name**: categoría del dispositivo
- **Manufacturer Name**: fabricante
- **Date Range**: limitar a últimos 2-5 años para datos más relevantes
- **Event Type**: seleccionar Injury / Malfunction / Death

### Búsqueda por código de producto FDA
Cada categoría de dispositivo tiene un Product Code de 3 letras:
| Categoría | Product Code FDA |
|-----------|-----------------|
| Stent neurológico | NLR, QHH |
| Stent coronario DES | NIQ |
| Stent coronario BMS | NIH |
| Endoprótesis aórtica | LYG, OZO |
| Balón angioplastia periférica | DQO |
| Catéter trombectomía | OZB |
| Filtro vena cava | DQN |
| Coil embolización | MAF |
| Stent carotídeo | NLN |

---

## Interpretación de Resultados MAUDE

### Tipos de Eventos
- **Death**: El evento resultó en muerte del paciente
- **Serious Injury**: Daño severo (intervención médica o quirúrgica necesaria)
- **Malfunction**: El dispositivo no funcionó según lo esperado
- **Other**: Eventos que no encajan en otras categorías

### Limitaciones a Comunicar Siempre al Médico
1. Los reportes son en su mayoría voluntarios → subregistro significativo
2. No implican causalidad probada entre dispositivo y evento
3. El denominador (total de dispositivos usados) no siempre es conocido
4. Los eventos pueden reflejar uso fuera de indicación
5. Los datos no sustituyen el juicio clínico ni las guías de práctica clínica

### Señales de Seguridad Prioritarias
Buscar también:
- **FDA Safety Communications**: https://www.fda.gov/medical-devices/safety
- **Field Safety Notices / Recalls**: https://www.fda.gov/medical-devices/medical-device-recalls
- **MedWatch**: https://www.fda.gov/safety/medwatch

---

## Ejemplos de Hallazgos Frecuentes por Categoría

### Stent-Retrievers (Trombectomía)
- Fragmentación del dispositivo durante recuperación
- Embolización distal de fragmentos de trombo
- Vasoespasmo post-procedimiento
- Perforación arterial distal por guidewire
- Dificultad en recuperación del stent

### Stents Coronarios DES
- Trombosis tardía del stent
- Reestenosis intrastent
- Fractura del stent (especialmente en SFA)
- Embolización distal durante despliegue
- Malapposición

### EVAR/TEVAR
- Endoleak tipo I, II, III
- Migración del dispositivo
- Oclusión de rama ilíaca
- Fractura de estructura metálica (struts)
- Colapso de endoprótesis

### Filtros Vena Cava
- Fractura y migración de struts
- Perforación de pared cava
- Dificultad en recuperación (embedded filter)
- Trombosis del filtro

---

## Recursos Complementarios

- **EUDAMED** (Europa): https://ec.europa.eu/tools/eudamed — Vigilancia CE
- **SCENIHR Reports**: evaluaciones científicas europeas
- **PMDA** (Japón): https://www.pmda.go.jp/english/index.html
- **TGA** (Australia): https://www.tga.gov.au/resources/resource/guidance/device-adverse-event-reporting
- **PubMed** para literatura peer-reviewed de complicaciones: 
  `"[dispositivo]" complications outcomes vascular site:pubmed.ncbi.nlm.nih.gov`
