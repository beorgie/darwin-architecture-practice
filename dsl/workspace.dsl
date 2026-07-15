workspace "Darwin - Table Provisioning (ejemplo ficticio)" "Modelo de ejemplo, no representa la arquitectura real de Sky" {

    model {
        dataEngineer = person "Data Engineer" "Necesita crear tablas dentro de la plataforma."

        darwinPlatform = softwareSystem "Darwin Platform (ejemplo)" "Plataforma de datos ficticia." {
            tableProvisioningService = container "Table Provisioning Service" "Crea tablas según la configuración del data asset." "Spark / Python"
            computeClusterManager = container "Compute Cluster Manager" "Crea y destruye clústeres de cómputo bajo demanda." "Spark on Kubernetes"
            metadataLabeler = container "Metadata Labeler" "Aplica etiquetas de metadatos y taxonomías." "Python"
            tableStorage = container "Table Storage (Iceberg)" "Almacena las tablas en formato Iceberg." "Object Storage" "Database"
        }

        dataEngineer -> tableProvisioningService "Configura y solicita la tabla"
        tableProvisioningService -> computeClusterManager "Solicita un clúster de cómputo"
        tableProvisioningService -> tableStorage "Crea la tabla en formato Iceberg"
        tableProvisioningService -> metadataLabeler "Envía metadatos para etiquetar"
        metadataLabeler -> tableStorage "Aplica etiquetas a la tabla"
    }

    views {
        systemContext darwinPlatform "SystemContext" {
            include *
            autoLayout
        }
        container darwinPlatform "Containers" {
            include *
            autoLayout
        }
        styles {
            element "Person" { shape person; background #08427b; color #ffffff }
            element "Software System" { background #1168bd; color #ffffff }
            element "Container" { background #438dd5; color #ffffff }
            element "Database" { shape cylinder }
        }
    }
}