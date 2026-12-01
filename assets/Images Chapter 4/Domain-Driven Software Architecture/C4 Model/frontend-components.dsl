group "Core Bounded Contexts" {
    productionFeature = component "Production Management" "Vue feature for receptions, batches, production records and history." "Vue Feature Area" {
        tags "Frontend Context"
    }
    qualityFeature = component "Quality and Yield Control" "Vue feature for quality assessments and waste records." "Vue Feature Area" {
        tags "Frontend Context"
    }
    maintenanceFeature = component "Asset and Maintenance Management" "Vue feature for machines and maintenance history." "Vue Feature Area" {
        tags "Frontend Context"
    }
    intelligenceFeature = component "Operational Intelligence" "Vue feature for readings and operational alerts." "Vue Feature Area" {
        tags "Frontend Context"
    }
}

group "Supporting Bounded Contexts" {
    commercialFeature = component "Commercial Engagement" "Vue feature for plans, inquiries, purchases, subscriptions and paid onboarding." "Vue Feature Area" {
        tags "Frontend Context"
    }
    reportingFeature = component "Reporting and Analytics" "Vue feature for summaries, trends and generated reports." "Vue Feature Area" {
        tags "Frontend Context"
    }
}

group "Generic Bounded Contexts" {
    identityFeature = component "Identity and Access Management" "Vue feature for sign-in, membership, roles and profile management." "Vue Feature Area" {
        tags "Frontend Context"
    }
}

frontendSharedKernel = component "Shared Kernel" "Shared shell, presentation components, HTTP support, formatters and measurement values." "Vue and JavaScript Shared Area" {
    tags "Shared Kernel"
}

group "Commercial Engagement" {
    commercialPresentation = component "Commercial Views" "plan-catalog.vue, value-proposition.vue, commercial-inquiry-form.vue and purchase.vue implement discovery, checkout recovery and onboarding." "Vue Views" {
        tags "Frontend Presentation"
    }
    commercialStores = component "Commercial Stores" "commercial.store.js, purchase.store.js and subscription.store.js hold public content, purchase lifecycle and subscription access." "Pinia Stores" {
        tags "Frontend Application"
    }
    commercialDomain = component "Commercial Models" "Plan, CommercialInquiry, ValueProposition and SubscriptionAccess represent commercial state." "JavaScript Domain Models" {
        tags "Frontend Domain"
    }
    commercialApi = component "Commercial API Adapters" "commercial-api.js, purchase-api.js and subscription-api.js invoke public and authenticated commercial endpoints and use assemblers." "Axios and Assemblers" {
        tags "Frontend Infrastructure"
    }
}

group "Identity and Access Management" {
    identityPresentation = component "IAM Views and Components" "Sign-in, user, role, profile and authentication components present identity workflows." "Vue Views and Components" {
        tags "Frontend Presentation"
    }
    identityStore = component "iam.store.js" "The IAM store coordinates sessions, paid sign-up, users, roles and profile updates." "Pinia Store and Commands" {
        tags "Frontend Application"
    }
    identityDomain = component "IAM Models" "User, UserProfile, Role, Permission and AuthenticatedSession represent identity and access." "JavaScript Domain Models" {
        tags "Frontend Domain"
    }
    identityInfrastructure = component "IAM Infrastructure" "iam-api.js, token storage, interceptor, authentication guard, access rules and assemblers secure navigation and HTTP calls." "Axios, Router Guard and Storage" {
        tags "Frontend Infrastructure"
    }
}

group "Production Management" {
    productionPresentation = component "Production Views and Components" "Overview, reception, batch, record and history views implement the complete production workflow." "Vue Views and Components" {
        tags "Frontend Presentation"
    }
    productionStore = component "production.store.js" "The production store coordinates receptions, batches, records, history and loading states." "Pinia Store" {
        tags "Frontend Application"
    }
    productionDomain = component "Production Models" "RawMaterialReception, ProductionBatch and ProductionRecord plus their value objects represent production state." "JavaScript Domain Models" {
        tags "Frontend Domain"
    }
    productionApi = component "Production API Adapter" "production-api.js and its assemblers invoke production endpoints and map resources to entities." "Axios and Assemblers" {
        tags "Frontend Infrastructure"
    }
}

group "Quality and Yield Control" {
    qualityPresentation = component "Quality and Waste Views" "Assessment and waste list/form views plus production-process-select implement the delivered quality workflow." "Vue Views and Components" {
        tags "Frontend Presentation"
    }
    qualityStore = component "quality.store.js" "The quality store coordinates assessments, waste records and production references." "Pinia Store" {
        tags "Frontend Application"
    }
    qualityDomain = component "Quality Models" "QualityAssessment, QualityMeasurement, WasteRecord and production references represent quality state." "JavaScript Domain Models" {
        tags "Frontend Domain"
    }
    qualityApi = component "Quality API Adapter" "quality-api.js and its assemblers invoke quality, waste and production-reference endpoints." "Axios and Assemblers" {
        tags "Frontend Infrastructure"
    }
}

group "Asset and Maintenance Management" {
    maintenancePresentation = component "Asset and Maintenance Views" "Machine list/form, maintenance form/history and status/type components implement asset workflows." "Vue Views and Components" {
        tags "Frontend Presentation"
    }
    maintenanceStore = component "maintenance.store.js" "The maintenance store coordinates machines, records and history." "Pinia Store" {
        tags "Frontend Application"
    }
    maintenanceDomain = component "Asset and Maintenance Models" "Machine, MaintenanceRecord and their value objects represent assets and maintenance work." "JavaScript Domain Models" {
        tags "Frontend Domain"
    }
    maintenanceApi = component "Maintenance API Adapter" "maintenance-api.js and its assemblers invoke machine and maintenance endpoints." "Axios and Assemblers" {
        tags "Frontend Infrastructure"
    }
}

group "Operational Intelligence" {
    operationalOverview = component "operational-overview.vue" "Presents readings, threshold results, alerts and acknowledgement actions." "Vue View" {
        tags "Frontend Presentation"
    }
    operationalStore = component "operational.store.js" "The operational store coordinates reading creation, monitoring data and alert acknowledgement." "Pinia Store" {
        tags "Frontend Application"
    }
    operationalApi = component "operational-api.js" "Invokes operational reading and alert endpoints." "Axios Adapter" {
        tags "Frontend Infrastructure"
    }
}

group "Reporting and Analytics" {
    reportOverview = component "report-overview.vue" "Presents period summaries, trends and generated-report history." "Vue View" {
        tags "Frontend Presentation"
    }
    reportStore = component "report.store.js" "The report store coordinates summary queries, report generation and report listing." "Pinia Store" {
        tags "Frontend Application"
    }
    reportApi = component "report-api.js" "Invokes reporting summary, generation and listing endpoints." "Axios Adapter" {
        tags "Frontend Infrastructure"
    }
}

group "Shared Kernel" {
    applicationShell = component "Application Shell" "app.vue, layout.vue, router.js, side navigation and top bar compose the role-aware application." "Vue Router and Components" {
        tags "Frontend Presentation" "Shared Kernel"
    }
    sharedPresentation = component "Shared Presentation" "Reusable fields, feedback, empty states, page headers, metric cards, language switcher and formatters." "Vue Components and Composables" {
        tags "Frontend Presentation" "Shared Kernel"
    }
    sharedDomain = component "Shared Measurement Values" "Weight and MeasurementUnit are reused by production and quality." "JavaScript Value Objects" {
        tags "Frontend Domain" "Shared Kernel"
    }
    sharedHttp = component "Shared HTTP Infrastructure" "BaseApi, BaseEndpoint and ApiErrorHandler provide endpoint construction and consistent error mapping." "Axios Support" {
        tags "Frontend Infrastructure" "Shared Kernel"
    }
}
