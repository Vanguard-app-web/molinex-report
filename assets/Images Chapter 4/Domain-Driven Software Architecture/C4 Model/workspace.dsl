workspace "Molinex Platform" "C4 model of the implemented Molinex web platform." {

    !identifiers hierarchical
    !impliedRelationships false

    model {
        properties {
            "structurizr.groupSeparator" "/"
        }

        visitor = person "Visitor" "Reviews plans, submits an inquiry and starts a sandbox purchase."
        administrator = person "Administrator" "Manages membership, subscriptions, reports and rice mill operations."
        maintenanceTechnician = person "Maintenance Technician" "Manages machines, maintenance, readings and alerts."
        productionOperator = person "Production Operator" "Records production, quality and waste information."

        stripe = softwareSystem "Stripe Sandbox" "Hosts test checkout and sends signed payment and subscription webhooks." {
            tags "External System"
        }
        notificationEndpoint = softwareSystem "Notification Endpoint" "Receives explicitly simulated operational-alert notifications." {
            tags "External System"
        }

        molinex = softwareSystem "Molinex Platform" "Centralizes rice mill production, quality, maintenance, subscriptions and operational intelligence." {
            landingPage = container "Landing Page" "Presents the value proposition, reads the live plan catalog, submits inquiries and redirects users to the web application." "HTML, CSS, JavaScript and Node.js" {
                tags "Landing Page"
            }
            webHost = container "Web Application Host" "Delivers the Vue single-page application." "Azure Static Web Apps" {
                tags "Web Application"
            }
            webApplication = container "Single-Page Application" "Provides public purchase/onboarding and role-based operational workflows." "Vue 3, Vite, Pinia, PrimeVue and Axios" {
                tags "SPA"
                !include frontend-components.dsl
            }
            apiApplication = container "RESTful API" "Implements the bounded contexts as a tenant-aware modular monolith." "C# 14, ASP.NET Core, Cortex Mediator and Entity Framework Core" {
                tags "Backend Application"
                !include backend-components.dsl
            }
            database = container "Relational Database" "Persists each bounded context's tenant-owned data in one physical database." "MySQL 8.4 / Azure Database for MySQL" {
                tags "Database"
            }
        }

        !include relationships.dsl
    }

    views {
        !include views.dsl

        styles {
            element "Element" {
                color #183B56
                stroke #2F5B8F
                strokeWidth 2
                fontSize 18
            }
            element "Person" {
                shape person
                background #2F5B8F
                color #FFFFFF
            }
            element "Software System" {
                background #3278B7
                color #FFFFFF
            }
            element "Container" {
                background #72ACD6
                color #102A43
            }
            element "Landing Page" {
                shape webBrowser
                background #DCEEF8
            }
            element "Web Application" {
                shape webBrowser
                background #B9DDF2
            }
            element "SPA" {
                shape webBrowser
                background #DCEEF8
            }
            element "Backend Application" {
                background #5B9CCB
                color #FFFFFF
            }
            element "Database" {
                shape cylinder
                background #A8C96F
                color #17324D
            }
            element "Component" {
                background #EAF4FB
                color #17324D
            }
            element "Frontend Context" {
                background #DCEEF8
            }
            element "Backend Context" {
                background #B9DDF2
            }
            element "Shared Kernel" {
                background #F3D49A
            }
            element "Frontend Presentation" {
                background #DCEEF8
            }
            element "Frontend Application" {
                background #B9DDF2
            }
            element "Frontend Domain" {
                background #CFE5A8
            }
            element "Frontend Infrastructure" {
                background #E4D5F7
            }
            element "Backend Interfaces" {
                background #8BBDE0
            }
            element "Backend Application Layer" {
                background #B9DDF2
            }
            element "Backend Domain" {
                background #CFE5A8
            }
            element "Backend Infrastructure" {
                background #E4D5F7
            }
            element "ACL" {
                background #F7C9C4
                stroke #B5544A
            }
            element "External System" {
                background #8C96A0
                color #FFFFFF
            }
            element "Group" {
                color #526D82
                stroke #607D8B
                strokeWidth 2
            }
            relationship "Relationship" {
                color #526D82
                thickness 2
                fontSize 15
            }
        }

        properties {
            "structurizr.metadata" "true"
            "structurizr.description" "true"
        }
    }

    configuration {
        scope softwaresystem
    }
}
