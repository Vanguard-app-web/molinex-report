systemContext molinex "MolinexSystemContext" {
    include visitor administrator maintenanceTechnician productionOperator stripe notificationEndpoint molinex
    autoLayout lr
    title "Molinex Platform - System Context Diagram"
    description "Implemented people and external systems that interact with Molinex."
}

container molinex "MolinexContainers" {
    include visitor administrator maintenanceTechnician productionOperator
    include molinex.landingPage molinex.webHost molinex.webApplication molinex.apiApplication molinex.database
    include stripe notificationEndpoint
    autoLayout tb
    title "Molinex Platform - Container Diagram"
    description "Implemented web applications, API, data store and external integrations."
}

component molinex.webApplication "MolinexFrontendComponents" {
    include visitor administrator maintenanceTechnician productionOperator
    include molinex.webApplication.productionFeature molinex.webApplication.qualityFeature
    include molinex.webApplication.maintenanceFeature molinex.webApplication.intelligenceFeature
    include molinex.webApplication.commercialFeature molinex.webApplication.reportingFeature
    include molinex.webApplication.identityFeature molinex.webApplication.frontendSharedKernel
    include molinex.apiApplication
    autoLayout lr
    title "Molinex Frontend - Component Overview by Bounded Context"
}

component molinex.webApplication "MolinexFrontendCommercial" {
    include molinex.webApplication.commercialPresentation molinex.webApplication.commercialStores
    include molinex.webApplication.commercialDomain molinex.webApplication.commercialApi
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Commercial Engagement Components"
}

component molinex.webApplication "MolinexFrontendIdentity" {
    include molinex.webApplication.identityPresentation molinex.webApplication.identityStore
    include molinex.webApplication.identityDomain molinex.webApplication.identityInfrastructure
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Identity and Access Management Components"
}

component molinex.webApplication "MolinexFrontendProduction" {
    include molinex.webApplication.productionPresentation molinex.webApplication.productionStore
    include molinex.webApplication.productionDomain molinex.webApplication.productionApi
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Production Management Components"
}

component molinex.webApplication "MolinexFrontendQuality" {
    include molinex.webApplication.qualityPresentation molinex.webApplication.qualityStore
    include molinex.webApplication.qualityDomain molinex.webApplication.qualityApi
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Quality and Yield Control Components"
}

component molinex.webApplication "MolinexFrontendMaintenance" {
    include molinex.webApplication.maintenancePresentation molinex.webApplication.maintenanceStore
    include molinex.webApplication.maintenanceDomain molinex.webApplication.maintenanceApi
    include molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Asset and Maintenance Management Components"
}

component molinex.webApplication "MolinexFrontendIntelligence" {
    include molinex.webApplication.operationalOverview molinex.webApplication.operationalStore
    include molinex.webApplication.operationalApi molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Operational Intelligence Components"
}

component molinex.webApplication "MolinexFrontendReporting" {
    include molinex.webApplication.reportOverview molinex.webApplication.reportStore
    include molinex.webApplication.reportApi molinex.apiApplication
    autoLayout tb
    title "Molinex Frontend - Reporting and Analytics Components"
}

component molinex.webApplication "MolinexFrontendSharedKernel" {
    include molinex.webApplication.applicationShell molinex.webApplication.sharedPresentation
    include molinex.webApplication.sharedDomain molinex.webApplication.sharedHttp
    include molinex.webApplication.identityInfrastructure
    autoLayout tb
    title "Molinex Frontend - Shared Components"
}

component molinex.apiApplication "MolinexBackendComponents" {
    include molinex.apiApplication.productionModule molinex.apiApplication.qualityModule
    include molinex.apiApplication.maintenanceModule molinex.apiApplication.intelligenceModule
    include molinex.apiApplication.commercialModule molinex.apiApplication.reportingModule
    include molinex.apiApplication.identityModule
    autoLayout tb
    title "Molinex Backend - Component Overview by Bounded Context"
}

component molinex.apiApplication "MolinexBackendCommercial" {
    include molinex.landingPage molinex.webApplication molinex.database stripe
    include molinex.apiApplication.commercialRest molinex.apiApplication.commercialPurchaseFacade
    include molinex.apiApplication.commercialApplication molinex.apiApplication.commercialIamAcl
    include molinex.apiApplication.commercialDomain molinex.apiApplication.commercialPersistence
    include molinex.apiApplication.stripeAdapter molinex.apiApplication.iamFacade
    autoLayout tb
    title "Molinex Backend - Commercial Engagement Components"
}

component molinex.apiApplication "MolinexBackendIdentity" {
    include molinex.webApplication molinex.database
    include molinex.apiApplication.identityRest molinex.apiApplication.iamFacade
    include molinex.apiApplication.identityApplication molinex.apiApplication.identityCommercialAcl
    include molinex.apiApplication.identityDomain molinex.apiApplication.identityPersistence
    include molinex.apiApplication.authenticationServices molinex.apiApplication.commercialPurchaseFacade
    autoLayout tb
    title "Molinex Backend - Identity and Access Management Components"
}

component molinex.apiApplication "MolinexBackendProduction" {
    include molinex.webApplication molinex.database
    include molinex.apiApplication.productionRest molinex.apiApplication.productionFacade
    include molinex.apiApplication.productionApplication molinex.apiApplication.productionDomain
    include molinex.apiApplication.productionPersistence molinex.apiApplication.productionOutbox
    include molinex.apiApplication.sharedPersistence
    include molinex.apiApplication.qualityProductionAcl molinex.apiApplication.reportSourcesAcl
    autoLayout tb
    title "Molinex Backend - Production Management Components"
}

component molinex.apiApplication "MolinexBackendQuality" {
    include molinex.webApplication molinex.database
    include molinex.apiApplication.qualityRest molinex.apiApplication.qualityFacade
    include molinex.apiApplication.qualityApplication molinex.apiApplication.qualityProductionAcl
    include molinex.apiApplication.qualityDomain molinex.apiApplication.qualityPersistence
    include molinex.apiApplication.productionFacade molinex.apiApplication.reportSourcesAcl
    autoLayout tb
    title "Molinex Backend - Quality and Yield Control Components"
}

component molinex.apiApplication "MolinexBackendMaintenance" {
    include molinex.webApplication molinex.database
    include molinex.apiApplication.maintenanceRest molinex.apiApplication.assetFacade
    include molinex.apiApplication.maintenanceApplication molinex.apiApplication.maintenanceDomain
    include molinex.apiApplication.maintenancePersistence molinex.apiApplication.operationalAssetAcl
    autoLayout tb
    title "Molinex Backend - Asset and Maintenance Management Components"
}

component molinex.apiApplication "MolinexBackendIntelligence" {
    include molinex.webApplication molinex.database notificationEndpoint
    include molinex.apiApplication.operationalRest molinex.apiApplication.operationalApplication
    include molinex.apiApplication.operationalAssetAcl molinex.apiApplication.operationalDomain
    include molinex.apiApplication.operationalPersistence molinex.apiApplication.notificationWorker
    include molinex.apiApplication.assetFacade
    autoLayout tb
    title "Molinex Backend - Operational Intelligence Components"
}

component molinex.apiApplication "MolinexBackendReporting" {
    include molinex.webApplication molinex.database
    include molinex.apiApplication.reportingRest molinex.apiApplication.reportingApplication
    include molinex.apiApplication.reportSourcesAcl molinex.apiApplication.reportingDomain
    include molinex.apiApplication.reportingPersistence
    include molinex.apiApplication.productionFacade molinex.apiApplication.qualityFacade
    autoLayout tb
    title "Molinex Backend - Reporting Components and External BC Interfaces"
}

component molinex.apiApplication "MolinexBackendSharedKernel" {
    include molinex.apiApplication.sharedMediator molinex.apiApplication.sharedPersistence
    include molinex.apiApplication.sharedTenant molinex.database
    autoLayout tb
    title "Molinex Backend - Shared Infrastructure Components"
}
