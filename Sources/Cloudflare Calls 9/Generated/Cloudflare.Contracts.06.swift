public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_41
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Cloudflare.Path.Zone.Settings {
    public struct Fonts: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var fonts: Cloudflare.Path.Zone.Settings.Fonts { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Fonts {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Fonts.Reply.Get { try await self.contract.zones.settings.fonts.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts41.Zones.Settings.Fonts.Request.Update.Value) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Fonts.Reply.Update {
        try await self.contract.zones.settings.fonts.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.Fonts.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct GoogleTagGateway: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var googleTagGateway: Cloudflare.Path.Zone.Settings.GoogleTagGateway { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.GoogleTagGateway {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.GoogleTagGateway {
    public var config: Cloudflare.Path.Zone.Settings.GoogleTagGateway.Config { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.GoogleTagGateway.Config {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get {
        try await self.contract.zones.settings.googleTagGateway.config.get(zoneId: self.zoneId)
    }

    public func replace(
        enabled: Bool,
        endpoint: String,
        measurementId: String,
        forwardClientIpHeaders: Bool? = nil,
        hideOriginalIp: Bool? = nil,
        setUpTag: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace {
        try await self.contract.zones.settings.googleTagGateway.config.replace(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Request.Replace(
                enabled: enabled,
                endpoint: endpoint,
                measurementId: measurementId,
                forwardClientIpHeaders: forwardClientIpHeaders,
                hideOriginalIp: hideOriginalIp,
                setUpTag: setUpTag
            )
        )
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct H2Prioritization: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var h2Prioritization: Cloudflare.Path.Zone.Settings.H2Prioritization { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.H2Prioritization {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Get {
        try await self.contract.zones.settings.h2Prioritization.get(zoneId: self.zoneId)
    }

    public func update(
        value: CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Update {
        try await self.contract.zones.settings.h2Prioritization.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct ImageResizing: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var imageResizing: Cloudflare.Path.Zone.Settings.ImageResizing { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.ImageResizing {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Get {
        try await self.contract.zones.settings.imageResizing.get(zoneId: self.zoneId)
    }

    public func update(
        value: CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Update {
        try await self.contract.zones.settings.imageResizing.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct Nel: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var nel: Cloudflare.Path.Zone.Settings.Nel { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Nel {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NelConfigNelSettingResponse { try await self.contract.zones.settings.nel.get(zoneId: self.zoneId) }

    public func update(value: Cloudflare.NelConfigNelValue) async throws(Cloudflare.Failure) -> Cloudflare.NelConfigNelSettingResponse {
        try await self.contract.zones.settings.nel.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.Nel.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct OhttpGateway: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var ohttpGateway: Cloudflare.Path.Zone.Settings.OhttpGateway { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.OhttpGateway {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayGetApiSuccessResponse { try await self.contract.zones.settings.ohttpGateway.get(zoneId: self.zoneId) }

    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayCreateApiSuccessResponse { try await self.contract.zones.settings.ohttpGateway.replace(zoneId: self.zoneId) }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayDeleteApiSuccessResponse { try await self.contract.zones.settings.ohttpGateway.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Settings {
    public struct OriginH2MaxStreams: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var originH2MaxStreams: Cloudflare.Path.Zone.Settings.OriginH2MaxStreams { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.OriginH2MaxStreams {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue {
        try await self.contract.zones.settings.originH2MaxStreams.get(zoneId: self.zoneId)
    }

    public func update(value: Int64) async throws(Cloudflare.Failure) -> Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue {
        try await self.contract.zones.settings.originH2MaxStreams.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct OriginMaxHttpVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var originMaxHttpVersion: Cloudflare.Path.Zone.Settings.OriginMaxHttpVersion { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.OriginMaxHttpVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get {
        try await self.contract.zones.settings.originMaxHttpVersion.get(zoneId: self.zoneId)
    }

    public func update(
        value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update {
        try await self.contract.zones.settings.originMaxHttpVersion.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct OriginTlsComplianceModes: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var originTlsComplianceModes: Cloudflare.Path.Zone.Settings.OriginTlsComplianceModes { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.OriginTlsComplianceModes {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get {
        try await self.contract.zones.settings.originTlsComplianceModes.get(zoneId: self.zoneId)
    }

    public func replace(value: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace {
        try await self.contract.zones.settings.originTlsComplianceModes.replace(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Replace(value: value))
    }

    public func update(value: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update {
        try await self.contract.zones.settings.originTlsComplianceModes.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Update(value: value))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete {
        try await self.contract.zones.settings.originTlsComplianceModes.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct Rum: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var rum: Cloudflare.Path.Zone.Settings.Rum { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Rum {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RumRumSiteResponseSingle { try await self.contract.zones.settings.rum.get(zoneId: self.zoneId) }

    public func update(value: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RumRumSiteResponseSingle {
        try await self.contract.zones.settings.rum.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.Rum.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct SpeedBrain: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var speedBrain: Cloudflare.Path.Zone.Settings.SpeedBrain { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.SpeedBrain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Get { try await self.contract.zones.settings.speedBrain.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update.Value) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Update {
        try await self.contract.zones.settings.speedBrain.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct SslAutomaticMode: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var sslAutomaticMode: Cloudflare.Path.Zone.Settings.SslAutomaticMode { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.SslAutomaticMode {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId { try await self.contract.zones.settings.sslAutomaticMode.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update.Value) async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId {
        try await self.contract.zones.settings.sslAutomaticMode.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct TransformationsAllowedOrigins: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var transformationsAllowedOrigins: Cloudflare.Path.Zone.Settings.TransformationsAllowedOrigins { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.TransformationsAllowedOrigins {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Get {
        try await self.contract.zones.settings.transformationsAllowedOrigins.get(zoneId: self.zoneId)
    }

    public func update(value: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Update {
        try await self.contract.zones.settings.transformationsAllowedOrigins.update(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Request.Update(value: value)
        )
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct TransformationsC2pa: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var transformationsC2pa: Cloudflare.Path.Zone.Settings.TransformationsC2pa { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.TransformationsC2pa {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Get {
        try await self.contract.zones.settings.transformationsC2pa.get(zoneId: self.zoneId)
    }

    public func update(
        value: CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update.Value
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Update {
        try await self.contract.zones.settings.transformationsC2pa.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct TransformationsConfig: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var transformationsConfig: Cloudflare.Path.Zone.Settings.TransformationsConfig { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.TransformationsConfig {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Get {
        try await self.contract.zones.settings.transformationsConfig.get(zoneId: self.zoneId)
    }

    public func update(value: Cloudflare.SpeedTransformationsConfigValue) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Update {
        try await self.contract.zones.settings.transformationsConfig.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.TransformationsConfig.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct Zaraz: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var zaraz: Cloudflare.Path.Zone.Settings.Zaraz { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var config: Cloudflare.Path.Zone.Settings.Zaraz.Config { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse { try await self.contract.zones.settings.zaraz.config.get(zoneId: self.zoneId) }

    public func replace(
        dataLayer: Bool,
        debugKey: String,
        settings: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Settings,
        triggers: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers],
        variables: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Variables],
        zarazVersion: Int64,
        tools: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Tools],
        analytics: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Analytics? = nil,
        consent: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent? = nil,
        historyChange: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse {
        try await self.contract.zones.settings.zaraz.config.replace(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace(
                dataLayer: dataLayer,
                debugKey: debugKey,
                settings: settings,
                triggers: triggers,
                variables: variables,
                zarazVersion: zarazVersion,
                tools: tools,
                analytics: analytics,
                consent: consent,
                historyChange: historyChange
            )
        )
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct Default: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var `default`: Cloudflare.Path.Zone.Settings.Zaraz.Default { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.Default {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse { try await self.contract.zones.settings.zaraz.`default`.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var export: Cloudflare.Path.Zone.Settings.Zaraz.Export { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.Export {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigReturn { try await self.contract.zones.settings.zaraz.export.get(zoneId: self.zoneId).body }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts41.Zones.Settings.Zaraz.Export.Reply.GetHeaders, Cloudflare.ZarazZarazConfigReturn> {
        try await self.contract.zones.settings.zaraz.export.get(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var history: Cloudflare.Path.Zone.Settings.Zaraz.History { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.History {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortField: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortField? = nil,
        sortOrder: CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery.SortOrder? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazHistoryResponse {
        try await self.contract.zones.settings.zaraz.history.list(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Settings.Zaraz.History.Request.ListQuery(offset: offset, limit: limit, sortField: sortField, sortOrder: sortOrder)
        )
    }

    public func replace(_ request: Int64) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse {
        try await self.contract.zones.settings.zaraz.history.replace(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.History {
    public struct Configs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.History {
    public var configs: Cloudflare.Path.Zone.Settings.Zaraz.History.Configs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.History.Configs {
    public func get(ids: Cloudflare.Joined<Int64>) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigHistoryResponse {
        try await self.contract.zones.settings.zaraz.history.configs.get(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.Zaraz.History.Configs.Request.GetQuery(ids: ids))
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct Publish: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var publish: Cloudflare.Path.Zone.Settings.Zaraz.Publish { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.Publish {
    public func create(_ request: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Zaraz.Publish.Reply.Create {
        try await self.contract.zones.settings.zaraz.publish.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public struct Workflow: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings.Zaraz {
    public var workflow: Cloudflare.Path.Zone.Settings.Zaraz.Workflow { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Zaraz.Workflow {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazWorkflowResponse { try await self.contract.zones.settings.zaraz.workflow.get(zoneId: self.zoneId) }

    public func replace(_ request: String) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazWorkflowResponse {
        try await self.contract.zones.settings.zaraz.workflow.replace(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct SmartShield: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var smartShield: Cloudflare.Path.Zone.SmartShield { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SmartShield {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.Reply.Get { try await self.contract.zones.smartShield.get(zoneId: self.zoneId) }

    public func update(
        cacheReserve: Cloudflare.CacheReserve2? = nil,
        regionalTieredCache: Cloudflare.CacheReserve2? = nil,
        smartRouting: Cloudflare.CacheReserve2? = nil,
        smartTieredCache: Cloudflare.CacheReserve2? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.Reply.Update {
        try await self.contract.zones.smartShield.update(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.SmartShield.Request.Update(cacheReserve: cacheReserve, regionalTieredCache: regionalTieredCache, smartRouting: smartRouting, smartTieredCache: smartTieredCache)
        )
    }
}

extension Cloudflare.Path.Zone.SmartShield {
    public struct CacheReserveClear: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SmartShield {
    public var cacheReserveClear: Cloudflare.Path.Zone.SmartShield.CacheReserveClear { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SmartShield.CacheReserveClear {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get {
        try await self.contract.zones.smartShield.cacheReserveClear.get(zoneId: self.zoneId)
    }

    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create {
        try await self.contract.zones.smartShield.cacheReserveClear.create(zoneId: self.zoneId)
    }
}
