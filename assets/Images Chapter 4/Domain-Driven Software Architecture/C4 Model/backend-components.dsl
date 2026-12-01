group "Core Bounded Contexts" {
    productionModule = component "Production Management" "Receives raw material, registers batches and manages production records." "ASP.NET Core Module" {
        tags "Backend Context"
    }
    qualityModule = component "Quality and Yield Control" "Records quality assessments and waste, and calculates yield and rice composition." "ASP.NET Core Module" {
        tags "Backend Context"
    }
    maintenanceModule = component "Asset and Maintenance Management" "Manages machines and preventive or corrective maintenance." "ASP.NET Core Module" {
        tags "Backend Context"
    }
    intelligenceModule = component "Operational Intelligence" "Records operational readings, detects threshold breaches and manages alerts." "ASP.NET Core Module" {
        tags "Backend Context"
    }
}

group "Supporting Bounded Contexts" {
    commercialModule = component "Commercial Engagement" "Publishes plans and manages inquiries, purchases, Stripe payments and subscriptions." "ASP.NET Core Module" {
        tags "Backend Context"
    }
    reportingModule = component "Reporting and Analytics" "Builds summaries and trends and persists generated reports." "ASP.NET Core Module" {
        tags "Backend Context"
    }
}

group "Generic Bounded Contexts" {
    identityModule = component "Identity and Access Management" "Authenticates users and manages mills, memberships, roles and profiles." "ASP.NET Core Module" {
        tags "Backend Context"
    }
}

sharedKernel = component "Shared Kernel" "Provides result and error types, domain-event dispatch, tenant context, shared persistence and the integration-event outbox." "C# Shared Building Blocks" {
    tags "Shared Kernel"
}

group "Commercial Engagement" {
    group "Interfaces" {
        commercialRest = component "Commercial REST Interfaces" "PlanCatalogController, CommercialInquiriesController, PurchasesController, SubscriptionController and StripeWebhookController expose the implemented commercial API." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
        commercialPurchaseFacade = component "Paid Purchase Facade" "IPaidPurchaseFacade and PaidPurchaseFacade publish paid-purchase validation and claim operations to IAM." "C# Published Context Facade" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        commercialApplication = component "Commercial Application Services" "CommercialCommandService, PlanPurchaseCommandService and query services coordinate inquiries, checkout and subscription state." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
        commercialIamAcl = component "IAM Account Lookup ACL" "IamAccountLookup uses IIamContextFacade to reject purchases for an existing account without depending on IAM repositories." "C# ACL Adapter" {
            tags "Backend Application Layer" "ACL"
        }
    }
    group "Domain" {
        commercialDomain = component "Commercial Domain Model" "CommercialInquiry and PlanPurchase are aggregate roots; plan definitions, purchase states, commands, events and repository ports define the model." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        commercialPersistence = component "Commercial Persistence" "CommercialInquiryRepository and PlanPurchaseRepository persist tenant-aware commercial data through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
        stripeAdapter = component "Stripe Sandbox Adapter" "StripeSandboxCheckout creates checkout sessions, verifies webhook signatures and reads subscription state." "Stripe SDK Adapter" {
            tags "Backend Infrastructure"
        }
    }
}

group "Identity and Access Management" {
    group "Interfaces" {
        identityRest = component "IAM REST Interfaces" "TokensController, MembershipController and PaidRegistrationController expose sign-in, membership, profile and paid registration operations." "ASP.NET Core Web API and JWT" {
            tags "Backend Interfaces"
        }
        iamFacade = component "IAM Context Facade" "IIamContextFacade publishes account existence checks to Commercial Engagement." "C# Published Context Facade" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        identityApplication = component "IAM Application Services" "UserCommandService, MembershipCommandService, PaidAdministratorCommandService and UserQueryService coordinate authentication and membership." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
        identityCommercialAcl = component "Paid Purchase ACL" "PaidPurchaseService calls IPaidPurchaseFacade to validate and claim a paid commercial purchase." "C# ACL Adapter" {
            tags "Backend Application Layer" "ACL"
        }
    }
    group "Domain" {
        identityDomain = component "IAM Domain Model" "User and RiceMill are aggregate roots; email, user identity, commands, events and repository ports define the model." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        identityPersistence = component "IAM Persistence" "UserRepository and RiceMillRepository persist mill-owned identity data through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
        authenticationServices = component "Authentication Services" "BCrypt hashing, JWT generation and authorization middleware authenticate requests and establish the current mill." "BCrypt, JWT and ASP.NET Core Middleware" {
            tags "Backend Infrastructure"
        }
    }
}

group "Production Management" {
    group "Interfaces" {
        productionRest = component "Production REST Interfaces" "RawMaterialReceptionsController, ProductionBatchesController and ProductionRecordsController expose production operations and history." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
        productionFacade = component "Production Context Facade" "IProductionContextFacade and ProductionContextFacade publish primitive production summaries to other bounded contexts." "C# Published Context Facade" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        productionApplication = component "Production Application Services" "ProductionCommandService and ProductionQueryService coordinate receptions, batches, records and history." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
    }
    group "Domain" {
        productionDomain = component "Production Domain Model" "RawMaterialReception, ProductionBatch and ProductionRecord are aggregate roots with commands, events, value objects and repository ports." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        productionPersistence = component "Production Persistence" "Production repositories persist tenant-aware aggregates and mappings through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
        productionOutbox = component "Production Integration Outbox" "ProductionBatchRegisteredIntegrationEvent is stored in the shared outbox in the same unit of work as its batch." "Transactional Outbox" {
            tags "Backend Infrastructure"
        }
    }
}

group "Quality and Yield Control" {
    group "Interfaces" {
        qualityRest = component "Quality REST Interfaces" "QualityAssessmentsController, WasteRecordsController, YieldIndicatorsController and RiceCompositionController expose quality operations." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
        qualityFacade = component "Quality Context Facade" "IQualityContextFacade and QualityContextFacade publish quality totals to Reporting and Analytics." "C# Published Context Facade" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        qualityApplication = component "Quality Application Services" "QualityCommandService and QualityQueryService coordinate assessments, waste, indicators and rice composition." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
        qualityProductionAcl = component "Production ACL" "ExternalProductionService calls IProductionContextFacade and translates production summaries into quality references." "C# ACL Adapter" {
            tags "Backend Application Layer" "ACL"
        }
    }
    group "Domain" {
        qualityDomain = component "Quality Domain Model" "QualityAssessment and WasteRecord are aggregate roots with measurements, weights, commands, events and repository ports." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        qualityPersistence = component "Quality Persistence" "QualityAssessmentRepository and WasteRecordRepository persist tenant-aware quality data through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
    }
}

group "Asset and Maintenance Management" {
    group "Interfaces" {
        maintenanceRest = component "Asset and Maintenance REST Interfaces" "MachinesController and MaintenanceRecordsController expose machine inventory, status and maintenance history." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
        assetFacade = component "Asset Context Facade" "IAssetContextFacade and AssetContextFacade publish machine existence checks to Operational Intelligence." "C# Published Context Facade" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        maintenanceApplication = component "Maintenance Application Services" "MaintenanceCommandService and MaintenanceQueryService coordinate machine and maintenance operations." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
    }
    group "Domain" {
        maintenanceDomain = component "Asset and Maintenance Domain Model" "Machine and MaintenanceRecord are aggregate roots with technician, anomaly and corrective-maintenance values." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        maintenancePersistence = component "Asset and Maintenance Persistence" "MachineRepository and MaintenanceRecordRepository persist tenant-aware data through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
    }
}

group "Operational Intelligence" {
    group "Interfaces" {
        operationalRest = component "Operational REST Interface" "OperationalController exposes reading creation, reading and alert queries, and alert acknowledgement." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        operationalApplication = component "Operational Application Services" "OperationalCommandService and OperationalQueryService validate readings, apply configured thresholds and manage alerts." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
        operationalAssetAcl = component "Asset Lookup ACL" "AssetLookup calls IAssetContextFacade before accepting a reading for a machine." "C# ACL Adapter" {
            tags "Backend Application Layer" "ACL"
        }
    }
    group "Domain" {
        operationalDomain = component "Operational Domain Model" "OperationalReading and OperationalAlert are aggregate roots; illustrative ranges and command/event types define monitoring behavior." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        operationalPersistence = component "Operational Persistence" "OperationalRepository persists readings and alerts together through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
        notificationWorker = component "Alert Notification Worker" "AlertNotificationWorker retries pending alerts through HttpOperationalNotificationAdapter and marks successful deliveries." "BackgroundService and HTTP Adapter" {
            tags "Backend Infrastructure"
        }
    }
}

group "Reporting and Analytics" {
    group "Interfaces" {
        reportingRest = component "Reporting REST Interface" "ReportsController exposes summary queries, generated-report listing and report generation for administrators." "ASP.NET Core Web API" {
            tags "Backend Interfaces"
        }
    }
    group "Application" {
        reportingApplication = component "Reporting Application Services" "ReportCommandService and ReportQueryService compose summaries, trends and generated reports." "C# Command and Query Services" {
            tags "Backend Application Layer"
        }
        reportSourcesAcl = component "Report Sources ACL" "ReportSources calls production and quality context facades and translates their data into reporting inputs." "C# ACL Adapter" {
            tags "Backend Application Layer" "ACL"
        }
    }
    group "Domain" {
        reportingDomain = component "Reporting Domain Model" "GeneratedReport is the aggregate root; ReportSummary and TrendPoint are read models and IReportRepository is the persistence port." "C# Domain Model and Ports" {
            tags "Backend Domain"
        }
    }
    group "Infrastructure" {
        reportingPersistence = component "Reporting Persistence" "ReportRepository persists generated reports and their JSON summaries through EF Core." "Entity Framework Core" {
            tags "Backend Infrastructure"
        }
    }
}

group "Shared Kernel" {
    sharedMediator = component "Mediator and Domain Events" "Cortex Mediator dispatches commands and persisted domain events to handlers." "Cortex Mediator" {
        tags "Backend Application Layer" "Shared Kernel"
    }
    sharedPersistence = component "Shared Persistence" "AppDbContext, unit of work, tenant query filters and DispatchDomainEventsInterceptor support all modules." "Entity Framework Core" {
        tags "Backend Infrastructure" "Shared Kernel"
    }
    sharedTenant = component "Current Mill Context" "Authentication establishes the mill identifier used by tenant filters, repositories and background processing." "Scoped Tenant Context" {
        tags "Backend Infrastructure" "Shared Kernel"
    }
}
