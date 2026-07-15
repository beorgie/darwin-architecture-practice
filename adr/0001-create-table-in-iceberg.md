# ADR 0001: Creación de tablas Iceberg mediante configuración

## Estado
Propuesto

## Contexto
Actualmente crear una tabla Iceberg requiere intervención manual y scripts distintos por equipo, lo que ralentiza la incorporación de nuevos datasets y genera inconsistencias.

## Decisión
Se construirá un **Table Provisioning Service** que cree tablas Iceberg a partir de un fichero de configuración (data asset config), delegando la ejecución en un **Compute Cluster Manager** bajo demanda y aplicando metadatos mediante un **Metadata Labeler**.

## Alternativas consideradas
- Mantener scripts manuales por equipo → descartado: no escala, inconsistente.
- Un único servicio monolítico que haga todo → descartado: acopla demasiado responsabilidades distintas.

## Consecuencias
- Positivas: creación de tablas repetible, auditable y con metadatos consistentes desde el origen.
- Negativas: introduce una dependencia nueva (Compute Cluster Manager) que debe estar disponible para poder crear tablas.