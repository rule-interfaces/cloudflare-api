public import Cloudflare_Calls_1
public import Cloudflare_Contracts_36
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Zone.ApiGateway.Operation {
    public struct SchemaValidation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation {
    public var schemaValidation: Cloudflare.Path.Zone.ApiGateway.Operation.SchemaValidation { .init(contract: contract, zoneId: zoneId, operationId: operationId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation.SchemaValidation {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldOperationSchemaValidationSettings {
        try await self.contract.zones.apiGateway.operations.schemaValidation.get(zoneId: self.zoneId, operationId: self.operationId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        mitigationAction: CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace.MitigationAction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldOperationSchemaValidationSettings {
        try await self.contract.zones.apiGateway.operations.schemaValidation.replace(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Request.Replace(mitigationAction: mitigationAction)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public func schema(_ schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Zone.ApiGateway.Schema { .init(contract: contract, zoneId: zoneId, schemaId: schemaId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Schema {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(omitSource: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Get {
        try await self.contract.zones.apiGateway.userSchemas.get(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.GetQuery(omitSource: omitSource)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(validationEnabled: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Update {
        try await self.contract.zones.apiGateway.userSchemas.update(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Update(validationEnabled: validationEnabled)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseSingle {
        try await self.contract.zones.apiGateway.userSchemas.delete(zoneId: self.zoneId, schemaId: self.schemaId)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Schema {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Schema {
    public var operations: Cloudflare.Path.Zone.ApiGateway.Schema.Operations { .init(contract: contract, zoneId: zoneId, schemaId: schemaId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Schema.Operations {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        feature: [CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.Feature]? = nil,
        host: [String]? = nil,
        method: [String]? = nil,
        endpoint: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        operationStatus: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery.OperationStatus? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Reply.List {
        try await self.contract.zones.apiGateway.userSchemas.operations.list(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts36.Zones.ApiGateway.UserSchemas.Operations.Request.ListQuery(
                feature: feature,
                host: host,
                method: method,
                endpoint: endpoint,
                page: page,
                perPage: perPage,
                operationStatus: operationStatus
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Argo: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var argo: Cloudflare.Path.Zone.Argo { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Argo {
    public struct SmartRouting: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Argo {
    public var smartRouting: Cloudflare.Path.Zone.Argo.SmartRouting { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Argo.SmartRouting {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigApiResponseSingle { try await self.contract.zones.argo.smartRouting.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update.Value) async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigApiResponseSingle {
        try await self.contract.zones.argo.smartRouting.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Argo.SmartRouting.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Argo {
    public struct TieredCaching: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Argo {
    public var tieredCaching: Cloudflare.Path.Zone.Argo.TieredCaching { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Argo.TieredCaching {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get { try await self.contract.zones.argo.tieredCaching.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update.Value) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update {
        try await self.contract.zones.argo.tieredCaching.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone {
    public struct AvailablePlans: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var availablePlans: Cloudflare.Path.Zone.AvailablePlans { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AvailablePlans {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.AvailablePlans.Reply.List { try await self.contract.zones.availablePlans.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct AvailableRatePlans: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var availableRatePlans: Cloudflare.Path.Zone.AvailableRatePlans { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AvailableRatePlans {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPlanResponseCollection { try await self.contract.zones.availableRatePlans.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct BotManagement: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var botManagement: Cloudflare.Path.Zone.BotManagement { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.BotManagement {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BotManagementBotManagementResponseBody { try await self.contract.zones.botManagement.get(zoneId: self.zoneId) }

    public func replace(_ request: Cloudflare.BotManagementConfigSingle) async throws(Cloudflare.Failure) -> Cloudflare.BotManagementBotManagementResponseBody {
        try await self.contract.zones.botManagement.replace(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.BotManagement {
    public struct Feedback: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.BotManagement {
    public var feedback: Cloudflare.Path.Zone.BotManagement.Feedback { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.BotManagement.Feedback {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.BotManagementFeedbackReport] { try await self.contract.zones.botManagement.feedback.list(zoneId: self.zoneId) }

    public func create(
        description: String,
        expression: String,
        firstRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        lastRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        requests: Int64,
        requestsByAttribute: [String: [Cloudflare.BotManagementMetricRequests]],
        requestsByScore: [String: Int64],
        requestsByScoreSrc: [String: Int64],
        type: CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create.TypeValue,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        subtype: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.zones.botManagement.feedback.create(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create(
                description: description,
                expression: expression,
                firstRequestSeenAt: firstRequestSeenAt,
                lastRequestSeenAt: lastRequestSeenAt,
                requests: requests,
                requestsByAttribute: requestsByAttribute,
                requestsByScore: requestsByScore,
                requestsByScoreSrc: requestsByScoreSrc,
                type: type,
                createdAt: createdAt,
                subtype: subtype
            )
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Cache: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var cache: Cloudflare.Path.Zone.Cache { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache {
    public struct CacheReserve: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var cacheReserve: Cloudflare.Path.Zone.Cache.CacheReserve { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.CacheReserve {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get { try await self.contract.zones.cache.cacheReserve.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update.Value) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update {
        try await self.contract.zones.cache.cacheReserve.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct CacheReserveClear: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var cacheReserveClear: Cloudflare.Path.Zone.Cache.CacheReserveClear { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.CacheReserveClear {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get {
        try await self.contract.zones.cache.cacheReserveClear.get(zoneId: self.zoneId)
    }

    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create {
        try await self.contract.zones.cache.cacheReserveClear.create(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct OriginCloudRegions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var originCloudRegions: Cloudflare.Path.Zone.Cache.OriginCloudRegions { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneId {
        try await self.contract.zones.cache.originCloudRegions.get(zoneId: self.zoneId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        ip: String,
        region: String,
        vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create.Vendor
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Create {
        try await self.contract.zones.cache.originCloudRegions.create(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Create(ip: ip, region: region, vendor: vendor))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        ip: String,
        region: String,
        vendor: CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update.Vendor
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Update {
        try await self.contract.zones.cache.originCloudRegions.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.OriginCloudRegions.Request.Update(ip: ip, region: region, vendor: vendor))
    }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions {
    public var batch: Cloudflare.Path.Zone.Cache.OriginCloudRegions.Batch { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions.Batch {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(_ request: [Cloudflare.CacheSettingsOriginCloudRegionRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Update {
        try await self.contract.zones.cache.originCloudRegions.batch.update(zoneId: self.zoneId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Batch.Reply.Delete {
        try await self.contract.zones.cache.originCloudRegions.batch.delete(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions {
    public struct SupportedRegions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions {
    public var supportedRegions: Cloudflare.Path.Zone.Cache.OriginCloudRegions.SupportedRegions { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.OriginCloudRegions.SupportedRegions {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.SupportedRegions.Reply.Get {
        try await self.contract.zones.cache.originCloudRegions.supportedRegions.get(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct OriginPostQuantumEncryption: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var originPostQuantumEncryption: Cloudflare.Path.Zone.Cache.OriginPostQuantumEncryption { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.OriginPostQuantumEncryption {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get {
        try await self.contract.zones.cache.originPostQuantumEncryption.get(zoneId: self.zoneId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace {
        try await self.contract.zones.cache.originPostQuantumEncryption.replace(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace(value: value))
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct RegionalTieredCache: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var regionalTieredCache: Cloudflare.Path.Zone.Cache.RegionalTieredCache { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.RegionalTieredCache {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.RegionalTieredCache.Reply.Get {
        try await self.contract.zones.cache.regionalTieredCache.get(zoneId: self.zoneId)
    }

    public func update(
        value: CloudflareContracts36.Zones.Cache.RegionalTieredCache.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.RegionalTieredCache.Reply.Update {
        try await self.contract.zones.cache.regionalTieredCache.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.RegionalTieredCache.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct TieredCacheSmartTopologyEnable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var tieredCacheSmartTopologyEnable: Cloudflare.Path.Zone.Cache.TieredCacheSmartTopologyEnable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.TieredCacheSmartTopologyEnable {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Reply.Get {
        try await self.contract.zones.cache.tieredCacheSmartTopologyEnable.get(zoneId: self.zoneId)
    }

    public func create(
        value: CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Request.Create.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Reply.Create {
        try await self.contract.zones.cache.tieredCacheSmartTopologyEnable.create(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Request.Create(value: value))
    }

    public func update(
        value: CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Reply.Update {
        try await self.contract.zones.cache.tieredCacheSmartTopologyEnable.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Request.Update(value: value))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.TieredCacheSmartTopologyEnable.Reply.Delete {
        try await self.contract.zones.cache.tieredCacheSmartTopologyEnable.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Cache {
    public struct Variants: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public var variants: Cloudflare.Path.Zone.Cache.Variants { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Cache.Variants {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Get { try await self.contract.zones.cache.variants.get(zoneId: self.zoneId) }

    public func update(value: Cloudflare.CacheSettingsVariantsValue) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Update {
        try await self.contract.zones.cache.variants.update(zoneId: self.zoneId, CloudflareContracts36.Zones.Cache.Variants.Request.Update(value: value))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.Variants.Reply.Delete { try await self.contract.zones.cache.variants.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Cache {
    public struct OriginIp: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let originIp: String
    }
}

extension Cloudflare.Path.Zone.Cache {
    public func originIp(_ originIp: String) -> Cloudflare.Path.Zone.Cache.OriginIp { .init(contract: contract, zoneId: zoneId, originIp: originIp) }
}

extension Cloudflare.Path.Zone.Cache.OriginIp {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.GetZoneIdOriginIp {
        try await self.contract.zones.cache.originCloudRegions.get(zoneId: self.zoneId, originIp: self.originIp)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginCloudRegions.Reply.Delete {
        try await self.contract.zones.cache.originCloudRegions.delete(zoneId: self.zoneId, originIp: self.originIp)
    }
}

extension Cloudflare.Path.Zone {
    public struct CertificateAuthorities: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var certificateAuthorities: Cloudflare.Path.Zone.CertificateAuthorities { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CertificateAuthorities {
    public struct HostnameAssociations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.CertificateAuthorities {
    public var hostnameAssociations: Cloudflare.Path.Zone.CertificateAuthorities.HostnameAssociations { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.CertificateAuthorities.HostnameAssociations {
    public func get(mtlsCertificateId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse {
        try await self.contract.zones.certificateAuthorities.hostnameAssociations.get(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.GetQuery(mtlsCertificateId: mtlsCertificateId)
        )
    }

    public func replace(hostnames: [String]? = nil, mtlsCertificateId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssociationsResponse {
        try await self.contract.zones.certificateAuthorities.hostnameAssociations.replace(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.CertificateAuthorities.HostnameAssociations.Request.Replace(hostnames: hostnames, mtlsCertificateId: mtlsCertificateId)
        )
    }
}
