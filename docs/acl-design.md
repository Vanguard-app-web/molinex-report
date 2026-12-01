# Integraciones entre bounded contexts del backend

Contratos y adaptadores implementados en el backend C# de [molinex-platform](https://github.com/Vanguard-app-web/molinex-platform).

## Contratos publicados y consumidores

| Consumidor | Proveedor | Puerto y adaptador del consumidor | Fachada publicada | Uso |
| --- | --- | --- | --- | --- |
| Quality and Yield Control | Production Management | `IExternalProductionService` / `ExternalProductionService` | `IProductionContextFacade` / `ProductionContextFacade` | Validar registros y lotes; convertir `ProductionRecordSummary` en `ProductionRecordReference` con identificadores y `Weight` del consumidor. |
| Operational Intelligence | Asset and Maintenance Management | `IAssetLookup` / `AssetLookup` | `IAssetContextFacade` / `AssetContextFacade` | Validar mediante `MachineExists` la máquina de una lectura en el molino actual. |
| Reporting and Analytics | Production Management | `IReportSources` / `ReportSources` | `IProductionContextFacade` / `ProductionContextFacade` | Consultar registros por periodo y convertirlos en `ProductionPoint`, expresando el peso en kilogramos. |
| Reporting and Analytics | Quality and Yield Control | `IReportSources` / `ReportSources` | `IQualityContextFacade` / `QualityContextFacade` | Traducir `QualitySnapshot` a `QualityTotals` para el resumen del reporte. |
| Commercial Engagement | Identity and Access Management | `IAccountLookup` / `IamAccountLookup` | `IIamContextFacade` / `IamContextFacade` | Consultar `AccountExists` al preparar una compra. |
| Identity and Access Management | Commercial Engagement | `IPaidPurchaseService` / `PaidPurchaseService` | `IPaidPurchaseFacade` / `PaidPurchaseFacade` | Obtener el correo de la compra pagada y reclamarla al registrar el molino. |

El filtro de autorización de IAM también consulta `ISubscriptionAccessFacade.GetAccess` de Commercial Engagement para comprobar las funcionalidades incluidas en la suscripción del molino. Esta llamada se realiza desde `AuthorizeAttribute`.

## Ubicación en el código

Las interfaces publicadas y los contratos de lectura pertenecen al proveedor, en `Interfaces/Acl`. Los puertos y adaptadores pertenecen al contexto consumidor.

| Componente | Ubicación dentro de su bounded context |
| --- | --- |
| `IProductionContextFacade`, `ProductionRecordSummary` | `ProductionManagement/Interfaces/Acl` |
| `ProductionContextFacade` | `ProductionManagement/Application/Acl` |
| `IExternalProductionService` | `QualityAndYieldControl/Application/OutboundServices/Acl` |
| `ExternalProductionService` | `QualityAndYieldControl/Application/Internal/OutboundServices/Acl` |
| `IAssetContextFacade` | `AssetAndMaintenanceManagement/Interfaces/Acl` |
| `AssetContextFacade` | `AssetAndMaintenanceManagement/Application/Internal/QueryServices` |
| `IAssetLookup`, `IReportSources`, `IAccountLookup`, `IPaidPurchaseService` | `Application/OutboundServices` de sus respectivos consumidores |
| `AssetLookup`, `ReportSources`, `IamAccountLookup`, `PaidPurchaseService` | `Application/Internal/OutboundServices` de sus respectivos consumidores |
| `IQualityContextFacade`, `QualitySnapshot` | `QualityAndYieldControl/Interfaces/Acl` |
| `QualityContextFacade` | `QualityAndYieldControl/Application/Internal/QueryServices` |
| `IIamContextFacade` | `IdentityAndAccessManagement/Interfaces/Acl` |
| `IamContextFacade` | `IdentityAndAccessManagement/Application/Internal/QueryServices` |
| `IPaidPurchaseFacade`, `ISubscriptionAccessFacade`, `SubscriptionAccess` | `CommercialEngagement/Interfaces/Acl` |
| `PaidPurchaseFacade` | `CommercialEngagement/Application/Internal/OutboundServices` |
| `SubscriptionAccessFacade` | `CommercialEngagement/Application/Internal/QueryServices` |

Las fachadas y los adaptadores se registran con alcance `Scoped` en `Program.cs`. Los contratos intercambian primitivos y records de lectura; los periodos utilizan `DateTime` y los identificadores de producción, maquinaria y molino utilizan `long`.

## Reporting y eventos

Reporting obtiene sus datos mediante las fachadas de Producción y Calidad y persiste los reportes en `generated_reports`. `ReportSources` adapta las respuestas a `ProductionPoint` y `QualityTotals`.

El backend despacha eventos de dominio mediante Cortex.Mediator y dispone de un outbox compartido en `integration_outbox`. Producción registra `ProductionBatchRegisteredIntegrationEvent` en ese outbox. La integración implementada de Reporting utiliza consultas síncronas a sus proveedores.

## Referencias al código

- [Composición y registros de dependencias](https://github.com/Vanguard-app-web/molinex-platform/blob/develop/Program.cs).
- [ACL de Calidad hacia Producción](https://github.com/Vanguard-app-web/molinex-platform/blob/develop/QualityAndYieldControl/Application/Internal/OutboundServices/Acl/ExternalProductionService.cs).
- [Adaptador de fuentes de Reporting](https://github.com/Vanguard-app-web/molinex-platform/blob/develop/ReportingAndAnalytics/Application/Internal/OutboundServices/ReportSources.cs).
- [Filtro de autorización y acceso por suscripción](https://github.com/Vanguard-app-web/molinex-platform/blob/develop/IdentityAndAccessManagement/Infrastructure/Pipeline/Middleware/Attributes/AuthorizeAttribute.cs).
