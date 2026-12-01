<div align="center">

<img src="UPC_logo_transparente.png" alt="Logo-UPC" width="150">

**Universidad Peruana de Ciencias Aplicadas**<br>
**Carrera de Ingeniería de Software**

**1ASI0729**<br>

NRC<br>
**7729**<br>
**Informe del Trabajo Final**<br>
Docente<br>
**Mori Paiva, Hugo Allan**<br>
Equipo<br>
**VíaNexo**

Proyecto<br>
**RoadWatch OS**

<br>
**Integrantes**

| Código      | Apellidos y Nombres              |
|-------------|----------------------------------|
| U202418029  | Pancorbo Amorós, Italo Raul      |
| U202412462  | Cabrera Sotelo, Camila Celeste   |
| U20241E356  | Conde Huashuayo, Sebasthian Alex |
| U20241G031  | Montes Chang, Piero Francisco    |
| U202410421  | Diaz De La Cruz, Sebastian Gabriel |

**Período 202620**  

**Septiembre 2026**


</div>

---

<div style="page-break-after: always;"></div>


## Registro de Versiones del Informe

| Versión | Fecha | Autores | Descripción de modificación |
| :--- | :--- | :--- | :--- |
| **AV1** | 18/09/2026 | Pancorbo Amorós, Italo Raul<br>Cabrera Sotelo, Camila Celeste<br>Conde Huashuayo, Sebasthian Alex<br>Montes Chang, Piero Francisco<br>Diaz De La Cruz, Sebastian Gabriel | Creación inicial del archivo desde cero y elaboración de la estructura base del **Final Project Documentation Report**. Se incorporaron la carátula, registro de versiones, contenido, Student Outcome, capítulos de Introducción, Requirements Elicitation & Analysis, Requirements Specification, Product Design y Product Implementation, Validation & Deployment, incluyendo la configuración del entorno, gestión del código fuente, guía de estilos, despliegue, implementación de la Landing Page, Sprint 1, Conclusiones, Bibliografía y Anexos. |
| **TB1** | 06/10/2026 | Pancorbo Amorós, Italo Raul<br>Cabrera Sotelo, Camila Celeste<br>Conde Huashuayo, Sebasthian Alex<br>Montes Chang, Piero Francisco<br>Diaz De La Cruz, Sebastian Gabriel | Actualización general del informe para el hito de evaluación **TB1 (Semana 7)**. Se incorporaron la revisión y corrección de artefactos previamente presentados, la actualización de las secciones de Student Outcome y Project Report Collaboration Insights, y el registro del despliegue de la versión mejorada de la Landing Page y la primera versión funcional de la Frontend Web Application. Se agregó el desarrollo completo de la sección **5.2.2 (Sprint 2)**, incluyendo Sprint Planning 2, Aspect Leaders and Collaborators, Sprint Backlog 2, evidencias de desarrollo, ejecución, documentación de servicios (API RESTful), despliegue e insights de colaboración del equipo, junto con la actualización de Conclusiones, Recomendaciones, Bibliografía y Anexos. |
| **AV2** | 13/11/2026 | Pancorbo Amorós, Italo Raul<br>Cabrera Sotelo, Camila Celeste<br>Conde Huashuayo, Sebasthian Alex<br>Montes Chang, Piero Francisco<br>Diaz De La Cruz, Sebastian Gabriel | Actualización del informe para el hito **AV2**. Se revisó el Capítulo IV con diagramas de arquitectura, clases y base de datos de los siete Bounded Contexts. Se incorporó el Sprint 3 del backend: trabajo por ramas, integración en `develop`, compilación y pruebas seleccionadas, documentación Swagger/OpenAPI y capturas del despliegue en Railway con MySQL. Se añadieron las entrevistas de validación de los dos segmentos, su evaluación heurística, el video About-the-Product, el tablero de Trello, GitHub Insights, conclusiones y anexos. Las evidencias disponibles no confirman todavía una operación REST exitosa con datos persistidos en MySQL. |
| **TB2** | 29/11/2026 | Equipo VíaNexo | Actualización del informe para la revisión final. Se incorpora la documentación del Sprint 4, la planificación y el backlog de mejoras, las evidencias de desarrollo y pruebas del frontend y backend, la documentación OpenAPI, las decisiones arquitectónicas, el seguimiento heurístico y la actualización del Student Outcome, conclusiones, recomendaciones, bibliografía e índice. Se añadió el tablero de Trello del Sprint 4 al Sprint Backlog 4 y al Anexo B, se registró la integración de los Pull Requests del frontend y backend en `develop` junto con los commits posteriores del frontend, y se verificaron los enlaces de despliegue del Anexo D. |



<div style="page-break-after: always;"></div>

# Project Report Collaboration Insights

Repositorio del informe: [RoadWatch-OS-Report](https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Report).

Durante la consolidación de TB2 se documentaron las mejoras del Sprint 4 y las evidencias técnicas mediante la rama [`ft-cap5-sprint4-tb2`](https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Report/tree/ft-cap5-sprint4-tb2). La rama incluye el registro técnico del Sprint 4, seis capturas y el seguimiento de los hallazgos de validación. Las analíticas del repositorio se consultan en [GitHub Contributors](https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Report/graphs/contributors).

# Tabla de Contenidos

## [Capítulo I: Introducción](#introduccion)

- [1.1. Startup Profile](#1-1-startup-profile)
  - [1.1.1. Descripción de la Startup](#1-1-1-descripcion-de-la-startup)
  - [1.1.2. Perfiles de integrantes del equipo](#1-1-2-perfiles-de-los-miembros-del-equipo)
- [1.2. Solution Profile](#1-2-solution-profile)
  - [1.2.1. Antecedentes y problemática](#1-2-1-antecedentes-y-problematica)
  - [1.2.2. Lean UX Process](#1-2-2-lean-ux-process)
    - [1.2.2.1. Lean UX Problem Statements](#1-2-2-1-lean-ux-problem-statements)
    - [1.2.2.2. Lean UX Assumptions](#1-2-2-2-lean-ux-assumptions)
    - [1.2.2.3. Lean UX Hypothesis Statements](#1-2-2-3-lean-ux-hypothesis-statements)
    - [1.2.2.4. Lean UX Canvas](#1-2-2-4-lean-ux-canvas)
- [1.3. Segmentos objetivo](#1-3-segmentos-objetivos)

---

## [Capítulo II: Requirements Elicitation & Analysis](#2-requirements-elicitation-analysis)

- [2.1. Competidores](#2-1-competidores)
  - [2.1.1. Análisis competitivo](#2-1-1-analisis-competitivo)
  - [2.1.2. Estrategias y tácticas frente a competidores](#2-1-2-estrategias-y-tacticas-frente-a-competidores)
- [2.2. Entrevistas](#2-2-entrevistas)
  - [2.2.1. Diseño de entrevistas](#2-2-1-diseno-de-entrevistas)
  - [2.2.2. Registro de entrevistas](#2-2-2-registro-de-entrevistas)
  - [2.2.3. Análisis de entrevistas](#2-2-3-analisis-de-entrevistas)
- [2.3. Needfinding](#2-3-needfinding)
  - [2.3.1. User Personas](#2-3-1-user-personas)
  - [2.3.2. User Task Matrix](#2-3-2-user-task-matrix)
  - [2.3.3. User Journey Mapping](#2-3-3-user-journey-mapping)
  - [2.3.4. Empathy Mapping](#2-3-4-empathy-mapping)
- [2.4. Big Picture Event Storming](#2-4-big-picture-eventstorming)
- [2.5. Ubiquitous Language](#2-5-ubiquitous-language)

---

## [Capítulo III: Requirements Specification](#3-requirements-specification)

- [3.1. User Stories](#3-1-user-stories)
- [3.2. Impact Mapping](#3-2-impact-mapping)
- [3.3. Product Backlog](#3-3-product-backlog)

---

## [Capítulo IV: Product Design](#4-product-design)

- [4.1. Style Guidelines](#4-1-style-guidelines)
  - [4.1.1. General Style Guidelines](#4-1-1-general-style-guidelines)
  - [4.1.2. Web Style Guidelines](#4-1-2-web-style-guidelines)
- [4.2. Information Architecture](#4-2-information-architecture)
  - [4.2.1. Organization Systems](#4-2-1-organization-systems)
  - [4.2.2. Labeling Systems](#4-2-2-labeling-systems)
  - [4.2.3. SEO Tags and Meta Tags](#4-2-3-seo-tags-meta-tags)
  - [4.2.4. Searching Systems](#4-2-4-searching-systems)
  - [4.2.5. Navigation Systems](#4-2-5-navigation-systems)
- [4.3. Landing Page UI Design](#4-3-landing-page-ui-design)
  - [4.3.1. Landing Page Wireframe](#4-3-1-landing-page-wireframe)
  - [4.3.2. Landing Page Mock-up](#4-3-2-landing-page-mock-up)
- [4.4. Web Applications UX/UI Design](#4-4-web-applications-ux-ui-design)
  - [4.4.1. Web Applications Wireframes](#4-4-1-web-applications-wireframes)
  - [4.4.2. Web Applications Wireflow Diagrams](#4-4-2-web-applications-wireflow-diagrams)
  - [4.4.3. Web Applications Mock-ups](#4-4-3-web-applications-mock-ups)
  - [4.4.4. Web Applications User Flow Diagrams](#4-4-4-web-applications-user-flow-diagrams)
- [4.5. Web Applications Prototyping](#4-5-web-applications-prototyping)
- [4.6. Domain-Driven Software Architecture](#4-6-domain-driven-software-architecture)
  - [4.6.1. Design-Level Event Storming.](#4-6-1-design-level-eventstorming)
  - [4.6.2. Software Architecture Context Diagram](#4-6-2-software-architecture-context-diagram)
  - [4.6.3. Software Architecture Container Diagrams](#4-6-3-software-architecture-container-diagrams)
  - [4.6.4. Software Architecture Components Diagrams](#4-6-4-software-architecture-components-diagrams)
- [4.7. Software Object-Oriented Design](#4-7-software-object-oriented-design)
  - [4.7.1. Class Diagrams](#4-7-1-class-diagrams)
- [4.8. Database Design](#4-8-database-design)
  - [4.8.1. Database Diagram](#4-8-1-database-diagrams)

---

## [Capítulo V: Product Implementation, Validation & Deployment](#product-implementation-validation-deployment)

- [5.1. Software Configuration Management](#5-1-software-configuration-management)
  - [5.1.1. Software Development Environment Configuration](#5-1-1-software-development-environment-configuration)
  - [5.1.2. Source Code Management](#5-1-2-source-code-management)
  - [5.1.3. Source Code Style Guide & Conventions](#5-1-3-source-code-style-guide-conventions)
  - [5.1.4. Software Deployment Configuration](#5-1-4-software-deployment-configuration)
- [5.2. Landing Page, Services & Applications Implementation](#5-2-landing-page-services-applications-implementation)
  - [5.2.1. Sprint 1](#5-2-1-sprint-1)
    - [5.2.1.1. Sprint Planning 1](#5-2-1-1-sprint-planning-1)
    - [5.2.1.2. Aspect Leaders and Collaborators](#5-2-1-2-aspect-leaders-and-collaborators)
    - [5.2.1.3. Sprint Backlog 1](#5-2-1-3-sprint-backlog-1)
    - [5.2.1.4. Development Evidence for Sprint Review](#5-2-1-4-development-evidence-for-sprint-review)
    - [5.2.1.5. Execution Evidence for Sprint Review](#5-2-1-5-execution-evidence-for-sprint-review)
    - [5.2.1.6. Services Documentation Evidence for Sprint Review](#5-2-1-6-services-documentation-evidence-for-sprint-review)
    - [5.2.1.7. Software Deployment Evidence for Sprint Review](#5-2-1-7-software-deployment-evidence-for-sprint-review)
    - [5.2.1.8. Team Collaboration Insights during Sprint](#5-2-1-8-team-collaboration-insights-during-sprint)
  - [5.2.2. Sprint 2](#5-2-2-sprint-2)
    - [5.2.2.1. Sprint Planning 2](#5-2-2-1-sprint-planning-2)
    - [5.2.2.2. Aspect Leaders and Collaborators](#5-2-2-2-aspect-leaders-and-collaborators)
    - [5.2.2.3. Sprint Backlog 2](#5-2-2-3-sprint-backlog-2)
    - [5.2.2.4. Development Evidence for Sprint Review](#5-2-2-4-development-evidence-for-sprint-review)
    - [5.2.2.5. Execution Evidence for Sprint Review](#5-2-2-5-execution-evidence-for-sprint-review)
    - [5.2.2.6. Services Documentation Evidence for Sprint Review](#5-2-2-6-services-documentation-evidence-for-sprint-review)
    - [5.2.2.7. Software Deployment Evidence for Sprint Review](#5-2-2-7-software-deployment-evidence-for-sprint-review)
    - [5.2.2.8. Team Collaboration Insights during Sprint](#5-2-2-8-team-collaboration-insights-during-sprint)
  - [5.2.3. Sprint 3](#5-2-3-sprint-3)
    - [5.2.3.1. Sprint Planning 3](#5-2-3-1-sprint-planning-3)
    - [5.2.3.2. Aspect Leaders and Collaborators](#5-2-3-2-aspect-leaders-and-collaborators)
    - [5.2.3.3. Sprint Backlog 3](#5-2-3-3-sprint-backlog-3)
    - [5.2.3.4. Development Evidence for Sprint Review](#5-2-3-4-development-evidence-for-sprint-review)
    - [5.2.3.5. Execution Evidence for Sprint Review](#5-2-3-5-execution-evidence-for-sprint-review)
    - [5.2.3.6. Services Documentation Evidence for Sprint Review](#5-2-3-6-services-documentation-evidence-for-sprint-review)
    - [5.2.3.7. Software Deployment Evidence for Sprint Review](#5-2-3-7-software-deployment-evidence-for-sprint-review)
    - [5.2.3.8. Team Collaboration Insights during Sprint](#5-2-3-8-team-collaboration-insights-during-sprint)
  - [5.2.4. Sprint 4](#5-2-4-sprint-4)
    - [5.2.4.1. Sprint Planning 4](#5-2-4-1-sprint-planning-4)
    - [5.2.4.2. Aspect Leaders and Collaborators](#5-2-4-2-aspect-leaders-and-collaborators)
    - [5.2.4.3. Sprint Backlog 4](#5-2-4-3-sprint-backlog-4)
    - [5.2.4.4. Development Evidence for Sprint Review](#5-2-4-4-development-evidence-for-sprint-review)
    - [5.2.4.5. Execution Evidence for Sprint Review](#5-2-4-5-execution-evidence-for-sprint-review)
    - [5.2.4.6. Services Documentation Evidence for Sprint Review](#5-2-4-6-services-documentation-evidence-for-sprint-review)
    - [5.2.4.7. Software Deployment Evidence for Sprint Review](#5-2-4-7-software-deployment-evidence-for-sprint-review)
    - [5.2.4.8. Team Collaboration Insights during Sprint](#5-2-4-8-team-collaboration-insights-during-sprint)
- [5.3. Validation Interviews](#5-3-validation-interviews)
  - [5.3.1. Diseño de Entrevistas](#5-3-1-diseno-de-entrevistas)
  - [5.3.2. Registro de Entrevistas](#5-3-2-registro-de-entrevistas)
  - [5.3.3. Evaluaciones según heurísticas](#5-3-3-evaluaciones-segun-heuristicas)
- [5.4. Video About-the-Product](#5-4-video-about-the-product)

---

## [Conclusiones](#conclusiones)
<a id="conclusiones"></a>

### Conclusiones

* RoadWatch OS responde a la necesidad de reunir información ambiental de proyectos viales en una misma experiencia de consulta. La versión de frontend desarrollada y validada permite recorrer proyectos, mediciones, alertas, incidencias, evidencias y reportes para los dos segmentos objetivo. Las entrevistas registradas muestran que los participantes comprendieron la organización general y valoraron la centralización; estas apreciaciones corresponden a las sesiones observadas y no equivalen a una validación de uso a escala.

* La separación en siete *Bounded Contexts* permitió distribuir la implementación del backend por responsabilidades y ramas de trabajo. En el Sprint 3 se integraron esas ramas en `develop`, se documentaron rutas REST y se registró una compilación y ejecución de pruebas seleccionadas sin fallos. La evidencia técnica acredita el estado del código integrado en esas verificaciones, pero no demuestra por sí sola que todos los flujos de negocio funcionen de extremo a extremo.

* Las capturas de Railway muestran el backend y MySQL en línea, así como tablas de varios contextos. Las de Swagger UI muestran la documentación interactiva publicada y esquemas de recursos visibles. Sigue pendiente registrar una operación REST exitosa sobre el despliegue, comprobar la lectura o escritura de datos persistidos y asociar la instancia a un commit específico. La integración funcional permanece pendiente. En las comprobaciones del Sprint 4, el acceso desde el frontend local presentó un rechazo CORS y una solicitud directa de autenticación recibió HTTP 401 (sección 5.2.4.5).

* Las entrevistas de validación identificaron mejoras concretas para ambos segmentos: mostrar unidades y límites junto a las mediciones, explicar el origen y los siguientes pasos de las incidencias, facilitar el acceso a evidencias y documentos, distinguir versiones vigentes y permitir buscar proyectos por nombre al preparar reportes. Estos hallazgos orientan la priorización del Product Backlog y las comprobaciones de aceptación de la interfaz.

* El tablero de Trello del Sprint 3 muestra diez historias en `Done` y GitHub Insights registra actividad de los integrantes en los repositorios. Estas evidencias respaldan el seguimiento y la distribución del trabajo. La aceptación de cada historia requiere contrastar sus criterios con pruebas funcionales y resultados de revisión, ya que el estado del tablero y el número de commits no miden por sí mismos la calidad del producto.

* En el Sprint 4, la refactorización de tres vistas del frontend redujo su tamaño conjunto de 67.13 kB a 47.22 kB (29.7 %). La centralización de la configuración HTTP facilita el mantenimiento de los adaptadores y la diferenciación de mensajes de autenticación permite identificar distintos tipos de fallo en el código. Su comprensión por los usuarios requiere validación. Estas mejoras deben complementarse con la validación visual y funcional de los flujos afectados.

* La evolución del backend reforzó la separación de responsabilidades mediante ensambladores de comandos, eliminó una invocación redundante al servicio de consulta de mediciones filtradas y amplió las anotaciones OpenAPI de 19 endpoints distribuidos en cinco controladores. Los cambios no modifican intencionalmente las rutas ni los contratos de entrada y salida; su compatibilidad debe comprobarse en las pruebas de integración. La documentación sigue la especificación OpenAPI (OpenAPI Initiative, s. f.).

* Las verificaciones locales del Sprint 4 registraron 26 pruebas superadas en el frontend y 29 en la selección del backend, incluyendo 44 pruebas nuevas. Estos resultados respaldan la revisión de los cambios en autenticación, consultas, incidencias y reglas de evaluación ambiental, sin sustituir las pruebas de integración y aceptación en el entorno desplegado.

### About the Team

* La experiencia de VíaNexo a lo largo de los cuatro sprints mostró la importancia de distribuir responsabilidades por contexto de negocio, acordar contratos y mantener una comunicación técnica trazable. El uso de ramas, Pull Requests, documentación y pruebas facilita la revisión conjunta y permite que la evolución de cada módulo preserve la coherencia del producto. La consolidación de los aportes individuales y la revisión del incremento son parte del cierre de la entrega.

---

### Recomendaciones

* Durante el desarrollo de las vistas interactivas (como el tablero Kanban de incidencias, el historial de mediciones y las vistas de supervisión de portafolio), uno de los principales retos fue estandarizar la gestión del estado y la navegación compartida para integrar los componentes de los siete *Bounded Contexts* en el *layout* principal. Definir desde el inicio un diseño común de *App Shell*, rutas y componentes reutilizables permite reducir la fricción de integración en los primeros días de cada Sprint.

* Se recomienda formalizar de manera anticipada los contratos de comunicación (API RESTful / OpenAPI) entre la capa de presentación y los servicios backend de cada *Bounded Context*. Establecer estos acuerdos desde la fase de diseño y apoyarse inicialmente en adaptadores de datos simulados (*Mock Adapters*) permite validar los flujos de usuario del frontend de manera temprana y preparar una transición ordenada hacia la implementación y conexión de los servicios web en los siguientes Sprints.

* Incorporar pruebas de integración y aceptación que verifiquen autenticación, permisos, persistencia de mediciones y generación de reportes. Asociar los resultados con el commit desplegado y comprobar la configuración CORS y HTTPS del entorno de operación.

* Mantener una configuración HTTP centralizada, revisar los contratos OpenAPI al modificar servicios y utilizar pruebas automatizadas para proteger el comportamiento de los módulos. Complementar las métricas de compilación con comprobaciones visuales y de rendimiento cuando corresponda. Las guías de pruebas de Angular (s. f.-a, s. f.-b) y Spring (s. f.) sirven de referencia para ampliar la estrategia de verificación.

* Priorizar los hallazgos de las entrevistas según su impacto en las tareas de los segmentos objetivo y comprobar las mejoras mediante nuevas sesiones de validación. Registrar los resultados en el Product Backlog y en las evidencias de aceptación.

---

## [Bibliografía](#bibliografia)

Angular. (s. f.-a). *Testing*. https://angular.dev/guide/testing

Angular. (s. f.-b). *Testing HTTP requests*. https://angular.dev/guide/http/testing

Brown, S. (s. f.). *Structurizr - Embedding diagrams*. Structurizr. https://docs.structurizr.com/cloud/embed

Cámara Peruana de la Construcción [CAPECO]. (2025). *Informe Económico de la Construcción (IEC)*. CAPECO. https://www.capeco.org/

Cohn, M. (s. f.). *User stories articles*. Mountain Goat Software. https://www.mountaingoatsoftware.com/blog/tag/user-stories

Dittrich, J. (s. f.). *A beginner’s guide to finding user needs*. https://jdittrich.github.io/userNeedResearchBook/

DZone. (s. f.). *Acceptance criteria in Scrum: Explanation, examples, and template*. https://dzone.com/articles/acceptance-criteria-in-software-explanation-exampl

Fowler, M. (s. f.). *Ubiquitous Language*. https://martinfowler.com/bliki/UbiquitousLanguage.html

IBM. (s. f.). *As-is scenario map: Build a better understanding of your users’ current experience*. https://www.ibm.com/design/thinking/page/toolkit/activity/as-is-scenario-map

IBM. (s. f.). *Empathy map: Build empathy for your users through a conversation informed by your team’s observations*. https://www.ibm.com/design/thinking/page/toolkit/activity/empathy-map

IBM. (s. f.). *To-be scenario map: Draft a vision of your user’s future experience*. https://www.ibm.com/design/thinking/page/toolkit/activity/to-be-scenario-map

Mendel, J. (s. f.). *Seriously, what’s your startup’s problem?* Medium. https://medium.com/@jakemendel/seriously-whats-your-startup-s-problem-b3a884c54ab4

Modern Requirements. (s. f.). *Using a Requirements Traceability Matrix to improve project quality*. https://www.modernrequirements.com/blogs/using-a-requirements-traceability-matrix-to-improve-project-quality/

Nielsen Norman Group. (s. f.). *Empathy mapping: The first step in design thinking*. https://www.nngroup.com/articles/empathy-mapping/

OpenAPI Initiative. (s. f.). *OpenAPI Specification*. https://spec.openapis.org/oas/

Open Practice Library. (s. f.). *Ubiquitous Language: Unambiguously define the terms and concepts of a business domain*. https://openpracticelibrary.com/practice/ubiquitous-language/

Organismo de Evaluación y Fiscalización Ambiental [OEFA]. (2025). *Fiscalización ambiental en el sector transportes y comunicaciones*. Plataforma Digital Única del Estado Peruano. https://www.gob.pe/oefa

Progressa Lean. (s. f.). *5W+2H - Técnica de análisis de problemas*. https://www.progressalean.com/5w2h-tecnica-de-analisis-de-problemas/

Servicio Nacional de Certificación Ambiental para las Inversiones Sostenibles [SENACE]. (2024). *Registro Nacional de Consultoras Ambientales (RNCA)*. Plataforma Digital Única del Estado Peruano. https://www.gob.pe/senace

Spring. (s. f.). *Testing*. Spring Boot Reference Documentation. https://docs.spring.io/spring-boot/reference/testing/index.html

Tamim, N. (s. f.). *How to use PlantUML with Markdown*. GitHub Gist. https://gist.github.com/noamtamim/f11982b28602bd7e604c233fbe9d910f

The Markdown Guide. (s. f.). *Markdown Guide*. https://www.markdownguide.org/

UX for the Masses. (s. f.). *A step-by-step guide to scenario mapping*. http://www.uxforthemasses.com/scenario-mapping/

UXPressia. (s. f.). *How to create an Impact Map in 4 easy steps?* https://uxpressia.com/blog/build-impact-map-4-easy-steps

UXPressia. (s. f.). *User vs. Buyer Persona: Differences and free template*. https://uxpressia.com/blog/user-persona-vs-buyer-persona-difference



## [Anexos](#anexos)

<div style="text-align: left; max-width: 900px; margin: 0 auto;">



### Anexo A: Prototipos y Diseño
<a id="anexo-a-prototipos-y-diseno"></a>

| Recurso | Enlace |
|---|---|
| Link del Figma (App - Web - Wireflows) |https://www.figma.com/design/eGXyMXIHk0qbEQibxcmCCk/roadwatch?node-id=0-1&p=f&t=TNwOgrZQw6Wo0kMn-0 |

---

### Anexo B: Gestión del Proyecto
<a id="anexo-b-gestion-del-proyecto"></a>

| Recurso | Enlace |
|---|---|
| Design-Level Event Storming (Miro) | https://miro.com/welcomeonboard/cExUcjF1YWgyNWl6YlpZZHY3N0tVdFVycklvM3g4eTI0SnBGRy9GVFpMLzgvTHozVkkyVGJ2VSs5YTdib2ZWcllpK3p4cDIyVTcxNWlVYi9GV09VYUd1OFVrZDBZWUZnMkpxd3Avcy9NNmlnallxeWRYSWlPdVJzczBCcTVSay9Bd044SHFHaVlWYWk0d3NxeHNmeG9BPT0hdjE=?share_link_id=452333878649 |
| Sprint Backlog 1 (Trello) |https://trello.com/invite/b/6aaaf893146da1803fa7c582/ATTI953be54ae0a00d9a1f783b712cdcda28CEA7DD62/roadwatch-os-sprint-1  |
| Sprint Backlog 2 (Trello) | https://trello.com/invite/b/6ac45a47333a77ed1bb96de5/ATTIca8bddcc76ee95806b238f44a0f053fbF89A1419/sprin2-roadwatch |
| Sprint Backlog 3 (Trello) | https://trello.com/invite/b/6af79e14bc4744f18eca99eb/ATTI2a6f590a79b636427ecbf0a061cf468bBE7268C9/sprin-backlog-roadwatch |
| Sprint Backlog 4 (Trello) | https://trello.com/b/0N7SVZJz |






### Anexo C: Videos de Exposiciones
<a id="anexo-c-videos-de-exposiciones"></a>

| Entrega | Título | Enlace |
|---|---|---|
| AV1 | Exposición AV1 — RoadWatch OS | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202410421_upc_edu_pe/IQD_LnHNx-HqRqv-HFAjJ1qpAS--FQJu5dsHsXaKySKqQjY?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D&e=UE0Qfp |
| TB1 | Exposición TB1 — RoadWatch OS | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202410421_upc_edu_pe/IQBv2exzNrqBSrXMzGM1jBgYASk-nrAZWRl3pYsNgxF8844?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D&e=66IAzR|
| AV2 | Exposición AV2 — RoadWatch OS | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202410421_upc_edu_pe/IQCAPsJLPwHNSIhicDCn7uTPAWiXR4MqPgD5Hb1yZJUiOuQ?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D&e=iKAhkw |
| TB2 | Exposición TB2 — RoadWatch OS | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202410421_upc_edu_pe/IQASnJaTCmeYRpCyn0GFF_puAVioJr2EgDBKcOX_1HkOp5k?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=iLs71c |

### Anexo D: Repositorios y Despliegues
<a id="anexo-d-repositorios-y-despliegues"></a>

| Recurso | Enlace |
|---|---|
| Organización de GitHub de RoadWatch OS | https://github.com/DA-Open-Source-1ASI0729-2620-7729 |
| Repositorio de Landing Page | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-LandingPage |
| Repositorio de Frontend Web Application | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Frontend |
| Repositorio de Web Services (RESTful API) | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Backend |
| Repositorio del Project Report | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Report |
| Landing Page desplegada | https://da-open-source-1asi0729-2620-7729.github.io/RoadWatch-OS-LandingPage/ |
| Frontend Web Application (QA, Sprint 2) | https://road-watch-os-frontend.vercel.app/auth/login — no disponible al 29/11/2026 (HTTP 404). |
| Frontend Web Application (validación) | https://roadwatch-os-frontend.vercel.app/monitoring |
| Frontend Web Application (TB2) | https://roadwatch-os-frontend.vercel.app/auth/login |
| Swagger UI histórico (Sprint 3) | https://roadwatch-os-backend-production.up.railway.app/swagger-ui/swagger-ui/index.html — no disponible al 29/11/2026 (la aplicación ya no se encuentra en Railway). |
| URL histórica de Railway (Sprint 3) | https://roadwatch-os-backend-production.up.railway.app/ — no disponible al 29/11/2026 (la aplicación ya no se encuentra en Railway). |
| Swagger UI de referencia (Sprint 4) | https://roadwatch-os-backend-production-d328ef14.up.railway.app/swagger-ui/swagger-ui/index.html |
| URL pública de referencia de Railway (Sprint 4) | https://roadwatch-os-backend-production-d328ef14.up.railway.app/ |
| Rama de mejoras del frontend (TB2) | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Frontend/tree/ft-ui-ux-improvements |
| Pull Request del frontend (TB2) | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Frontend/pull/22 |
| Pull Request del backend (TB2) | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Backend/pull/1 |
| Rama de documentación del Sprint 4 (TB2) | https://github.com/DA-Open-Source-1ASI0729-2620-7729/RoadWatch-OS-Report/tree/ft-cap5-sprint4-tb2 |

Enlaces verificados el 29/11/2026. La Landing Page, la Frontend Web Application de validación y TB2, y el Swagger UI de referencia del Sprint 4 responden correctamente; los enlaces no disponibles se conservan como referencia histórica.

---

### Anexo E: Videos de Validación y Presentación del Producto
<a id="anexo-e-videos-de-validacion-y-presentacion"></a>

| Recurso | Enlace |
|---|---|
| Video de validación — Segmento 1, Luis Alfonso Chávez Madueño | https://1drv.ms/v/c/113B281D1AF386CE/IQCB0f8yxgWfQL5eUdYlqZ4UAQ2dNnxRUecP-YCOKLZu3Yk?e=eRa2tx |
| Video de validación — Segmento 1, Alexandra Ojeda | https://upcedupe-my.sharepoint.com/:v:/g/personal/u20241g031_upc_edu_pe/IQBwKceYtUksQYnne1fwPT9AAdl9I2SEgCI_u-6XKf7DCCg?e=HSHvhS |
| Video de validación — Segmento 2, Fabio | https://1drv.ms/v/c/113B281D1AF386CE/IQBDCHbWA_ctTLGyzkoQZ6cQAQfKLGio0Fs2fa5OnTfZ1lA?e=ZDMWNZ |
| Video de validación — Segmento 2, Angie Cuya | https://upcedupe-my.sharepoint.com/:v:/g/personal/u20241g031_upc_edu_pe/IQCNFffK_lqoTZJj9FQ2qr8gATUKWnJMGmx5yxSGesEvLCU?e=ZQPETb |
| Video About-the-Product (YouTube) | https://youtu.be/-9enNXuyJ3s |
| Video About-the-Product (Microsoft Stream) | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202410421_upc_edu_pe/IQDrL1dLRqU-SKn2kd0TEq0JAYzZsyz2tN2wUUkIwW8EH7k?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXcifX0%3D&e=AB0p8t |
| Video About-the-Team (YouTube) | https://www.youtube.com/watch?v=Kr4R7j8YgkA&feature=youtu.be |
| Video About-the-Team (Microsoft Stream) | https://upcedupe-my.sharepoint.com/personal/u202410421_upc_edu_pe/_layouts/15/stream.aspx?id=%2Fpersonal%2Fu202410421%5Fupc%5Fedu%5Fpe%2FDocuments%2Fupc%2Dpre%2D202620%2D1asi0729%2D7729%2Droadwatch%2Dos%2Dabout%2Dthe%2Dteam%2Dsprint%2D3%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0=&ga=1 |

</div>


#### ABET – EAC - Student Outcome 3

**Criterio:** *Capacidad de comunicarse efectivamente con un rango de audiencias.*

En el siguiente cuadro se describen las acciones realizadas y los enunciados de conclusiones por parte del grupo para el logro del Student Outcome 3 en las entregas **AV1 (Primer Avance)**, **TB1 (Segundo Avance)**, **AV2 (Tercer Avance)** y **TB2 (Entrega Final)** del proyecto **RoadWatch OS**:

| Criterio específico | Acciones realizadas | Conclusiones |
|:---|:---|:---|
| **Comunica oralmente con efectividad a diferentes rangos de audiencia.** | **Cabrera Sotelo, Camila Celeste**<br>*AV1:* Conducción oral de entrevistas de investigación para el levantamiento de información y análisis de necesidades.<br>*TB1:* Exposición y sustentación oral de los flujos de diseño (Wireflows, UserFlows) y prototipos de interfaz de usuario.<br>*AV2:* Preparación de contenidos para la comunicación audiovisual de las lecciones 9 y 10 del curso de Java dirigido a estudiantes de secundaria, abordando arreglos de objetos y un programa de registro de estudiantes. Organización de explicaciones y ejemplos prácticos para facilitar la comprensión de conceptos técnicos por una audiencia principiante.<br><br>**Conde Huashuayo, Sebasthian Alex**<br>*AV1:* Facilitación y comunicación en equipo durante el desarrollo del modelo del EventStorming inicial.<br>*TB1:* Realización oral de la entrevista de validación para el segmento 1 y locución/participación activa en el video de presentación técnica.<br>*AV2:* Preparación de materiales para la explicación audiovisual de las lecciones 7 y 8 del curso de Java, sobre clases, objetos, constructores y encapsulación. Organización de ejemplos progresivos que permiten comunicar conceptos de programación orientada a objetos a estudiantes sin conocimientos técnicos avanzados.<br><br>**Diaz De La Cruz, Sebastian Gabriel**<br>*AV1:* Conducción oral de 2 entrevistas a usuarios clave y locución en la edición del video explicativo del proyecto.<br>*TB1:* Exposición oral sobre la arquitectura de despliegue (Deploy) del frontend y sustentación de los módulos de Document & Evidence y Reports & Compliance.<br>*AV2:* Preparación de las lecciones audiovisuales 1 y 2 del curso de Java para estudiantes de secundaria, enfocadas en los fundamentos de programación, variables y tipos de datos. Estructuración de explicaciones sencillas y demostraciones prácticas para comunicar conceptos técnicos a una audiencia sin experiencia previa en programación.<br><br>**Montes Chang, Piero Francisco**<br>*AV1:* Ejecución oral de 2 entrevistas directas con el segmento objetivo para extraer requerimientos de dominio.<br>*TB1:* Entrevistas orales de validación y sustentación del flujo de monitoreo ambiental.<br>*AV2:* Preparación de recursos para la presentación audiovisual de las lecciones 3 y 4 del curso de Java, relacionadas con operadores, expresiones y estructuras condicionales. Organización de ejemplos demostrativos para explicar el funcionamiento de operaciones y decisiones mediante código, adaptando el lenguaje técnico a estudiantes de secundaria.<br><br>**Pancorbo Amorós, Italo Raul**<br>*AV1:* Ejecución y moderación oral de 2 entrevistas de campo con potenciales usuarios.<br>*TB1:* Presentación oral principal y locución en el video demostrativo del proyecto, detallando los avances del Sprint 2 y la interacción del módulo de incidencias.<br>*AV2:* Preparación de contenidos para la comunicación audiovisual de las lecciones 5 y 6 del curso de Java, enfocadas en estructuras repetitivas, métodos y entrada/salida de datos. Elaboración de ejemplos secuenciales y ejercicios demostrativos orientados a facilitar la explicación de conceptos de programación a una audiencia principiante.<br><br>**TB2:** Las evidencias del Sprint 4 —tablero de Trello, Pull Requests integrados, resultados de pruebas y capturas técnicas— se organizaron como apoyo para comunicar el incremento a la audiencia académica. El registro de la exposición oral de TB2 aún no figura en el Anexo C. | En **AV1**, el equipo estableció una comunicación oral fluida con usuarios reales durante las entrevistas de campo para el levantamiento de información. En **TB1**, se fortaleció la comunicación hacia audiencias académicas y clientes mediante la presentación técnica de prototipos y la producción de videos demostrativos, transmitiendo con claridad el valor de la plataforma.<br><br>En **AV2**, el equipo amplió sus habilidades de comunicación oral mediante el desarrollo de contenidos educativos audiovisuales de programación Java dirigidos a estudiantes de secundaria. Esta actividad permitió trabajar en la adaptación del lenguaje técnico, la organización de explicaciones y el uso de ejemplos prácticos para una audiencia no especializada. Asimismo, la elaboración de los videos About-the-Product y About-the-Team de RoadWatch OS contribuyó a comunicar la propuesta de valor del producto, el proceso de desarrollo y los aprendizajes del equipo, fortaleciendo la comunicación hacia audiencias académicas y potenciales usuarios.<br><br>En **TB2**, la organización de evidencias técnicas ofrece una base para explicar el estado del producto y sus límites de validación; la efectividad de la exposición oral final requiere incorporar su registro antes de atribuir ese resultado al equipo. |
| **Comunica por escrito con efectividad a diferentes rangos de audiencia.** | **Cabrera Sotelo, Camila Celeste**<br>*AV1:* Redacción del Needfinding del segmento 1, análisis de entrevistas e implementación técnica de i18n (internacionalización) en la Landing Page.<br>*TB1:* Documentación escrita detallada de Mockups, Wireframes, Wireflows, UserFlows, y desarrollo de código frontend para los Bounded Contexts de *Identity & Access Management* y *Subscription Management*.<br>*AV2:* Actualización de la documentación arquitectónica del Capítulo IV mediante diagramas C4 de componentes y relaciones entre los siete Bounded Contexts. Desarrollo de servicios REST y pruebas del backend correspondientes a *Incident & Mitigation Management*, aplicando convenciones de código para comunicar las responsabilidades de los componentes. Asimismo, elaboración de guiones, ejercicios iniciales y ejemplos completos de las lecciones 9 y 10 del curso de Java, adaptando el contenido técnico a estudiantes principiantes.<br>*TB2:* Actualización del README, verificación de enlaces y anexos, incorporación del tablero de Trello del Sprint 4 y registro de los Pull Requests integrados y los commits posteriores.<br><br>**Conde Huashuayo, Sebasthian Alex**<br>*AV1:* Redacción del Sprint 1, apoyo en la edición del informe general, capturas de mockups y documentación del Capítulo 5.<br>*TB1:* Redacción técnica de correcciones del Capítulo 5, documentación del Bounded Context de *Project Management*, ajustes escritos a la Landing Page y redacción de capítulos de soporte.<br>*AV2:* Actualización y corrección de la documentación del Design-Level EventStorming del Capítulo IV, incorporando los siete Bounded Contexts de RoadWatch OS. Desarrollo de componentes del backend de *Document & Evidence Management* y *Reports & Compliance Management*, incluyendo servicios, recursos y controladores REST organizados según las convenciones arquitectónicas del proyecto. Adicionalmente, elaboración de guiones y materiales didácticos para las lecciones 7 y 8 del curso de Java, utilizando explicaciones y ejemplos de programación orientada a objetos.<br><br>**Diaz De La Cruz, Sebastian Gabriel**<br>*AV1:* Redacción del análisis de 2 entrevistas, actualización de Needfinding y documentación técnica para Landing Page y Mockups mobile.<br>*TB1:* Redacción técnica de correcciones del Capítulo 2 (análisis de entrevistas, Needfinding, diagramas de contenedores y clases), guía escrita del Deploy del frontend y desarrollo frontend de *Document & Evidence* y *Reports & Compliance*.<br>*AV2:* Desarrollo e integración de componentes del frontend Angular y servicios backend para los Bounded Contexts de *Identity & Access Management*, *Subscription Management*, *Document & Evidence Management* y *Reports & Compliance Management*. Implementación de funcionalidades de autenticación, gestión de suscripciones, documentos, evidencias y reportes, junto con ajustes de integración entre el frontend y la API REST. Contribución a la configuración del backend para su despliegue en Railway con MySQL y actualización del contenido del Landing Page para mantener consistencia con el alcance del producto. Asimismo, elaboración y actualización de guiones y recursos educativos de las lecciones 1 y 2 del curso de Java, incluyendo instrucciones y enlaces de práctica.<br>*TB2:* Descripción trazable en commits de las mejoras del frontend para sesión activa, permisos, proyectos, mitigación y revisión de documentos de auditoría.<br><br>**Montes Chang, Piero Francisco**<br>*AV1:* Redacción de la Sección 4.6.1 del informe general, documentación del Design-Level EventStorming (Arquitectura DDD con 7 Bounded Contexts) y análisis escrito de entrevistas.<br>*TB1:* Redacción del informe del proceso de entrevistas y especificación escrita del Bounded Context de *Environmental Monitoring*.<br>*AV2:* Actualización de los diagramas de clases y base de datos de las secciones 4.7.1 y 4.8.1 del informe, mejorando la representación de entidades y sus relaciones. Implementación del backend de *Environmental Monitoring*, incluyendo modelos de dominio, repositorios de persistencia, servicios de aplicación y endpoints REST. Adicionalmente, elaboración de guiones, ejercicios iniciales y ejemplos resueltos de las lecciones 3 y 4 del curso de Java, comunicando por escrito conceptos de operadores y estructuras condicionales para estudiantes principiantes.<br>*TB2:* Documentación del Sprint 4, preparación de evidencias de compilación y pruebas, mejora de los contratos OpenAPI y descripción de cambios mediante Conventional Commits y Pull Requests. La organización de los resultados técnicos facilitó su revisión por el equipo y su presentación en el informe académico.<br><br>**Pancorbo Amorós, Italo Raul**<br>*AV1:* Desarrollo escrito del Capítulo I, análisis de competidores, Needfinding del segmento 2, Product Backlog, User Stories y diagramas de clases y ERD.<br>*TB1:* Corrección integral del Lean UX Process en el Capítulo 1, corrección escrita de entrevistas, documentación del frontend de *Incident and Mitigation Management* y reporte del Sprint 2.<br>*AV2:* Realización de correcciones y mejoras en la documentación del proyecto, incluyendo el alcance del MVP, criterios de aceptación, requisitos y aspectos de implementación. Desarrollo del backend de *Project Management*, incorporando operaciones REST para proyectos y puntos de monitoreo, búsquedas, paginación y pruebas de respuestas. Aplicación de convenciones técnicas para facilitar la comprensión y mantenimiento del código. Asimismo, elaboración de guiones, ejercicios y materiales educativos de las lecciones 5 y 6 del curso de Java, incluyendo enlaces de práctica para favorecer el aprendizaje autónomo.<br>*TB2:* Estimación propuesta de 22 Story Points para las diez tareas técnicas del Sprint 4, integración de los Pull Requests de frontend y backend y registro de correcciones de la interfaz en monitoreo, incidencias y evidencias. | La documentación escrita demostró una evolución técnico-formal consistente. En **AV1**, se redactó con precisión la fase de investigación y modelado del negocio. En **TB1**, la comunicación escrita se adaptó a estándares de ingeniería de software, detallando arquitecturas, Bounded Contexts y guías de despliegue.<br><br>En **AV2**, el equipo fortaleció sus habilidades de comunicación escrita mediante la actualización de documentación técnica, diagramas de arquitectura, modelos de dominio, especificaciones de requisitos y desarrollo estructurado de código fuente y pruebas. El uso de GitHub permitió registrar los cambios de forma organizada y trazable, facilitando la comunicación entre los integrantes durante la implementación e integración del frontend y backend de RoadWatch OS. Complementariamente, la elaboración del curso de Java permitió adaptar la comunicación escrita a una audiencia no especializada, mediante guiones, ejercicios prácticos y ejemplos resueltos. Estas actividades evidencian la capacidad del equipo para transmitir información técnica de manera clara, organizada y adecuada para desarrolladores, evaluadores académicos y estudiantes principiantes.<br><br>En **TB2**, la documentación del incremento incorporó el Sprint Planning con 22 Story Points propuestos, el tablero de Trello, las decisiones arquitectónicas, los Pull Requests integrados, los contratos OpenAPI, las pruebas automatizadas y el seguimiento de los hallazgos de validación. La comunicación escrita permitió distinguir los resultados de las comprobaciones locales de las verificaciones de integración y despliegue, favoreciendo la coordinación entre los responsables técnicos y la comprensión del alcance de la entrega por parte de los evaluadores. |

