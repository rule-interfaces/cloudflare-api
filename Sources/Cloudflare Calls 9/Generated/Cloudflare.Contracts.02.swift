public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_38
public import Cloudflare_Contracts_39
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Zone.Logpush {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let jobId: Int64
    }
}

extension Cloudflare.Path.Zone.Logpush {
    public func job(_ jobId: Int64) -> Cloudflare.Path.Zone.Logpush.Job { .init(contract: contract, zoneId: zoneId, jobId: jobId) }
}

extension Cloudflare.Path.Zone.Logpush.Job {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle { try await self.contract.zones.logpush.jobs.get(zoneId: self.zoneId, jobId: self.jobId) }

    public func replace(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts38.Zones.Logpush.Jobs.Request.Replace.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.zones.logpush.jobs.replace(
            zoneId: self.zoneId,
            jobId: self.jobId,
            CloudflareContracts38.Zones.Logpush.Jobs.Request.Replace(
                destinationConf: destinationConf,
                enabled: enabled,
                filter: filter,
                filterAttackTraffic: filterAttackTraffic,
                frequency: frequency,
                kind: kind,
                logpullOptions: logpullOptions,
                maxUploadBytes: maxUploadBytes,
                maxUploadIntervalSeconds: maxUploadIntervalSeconds,
                maxUploadRecords: maxUploadRecords,
                name: name,
                outputOptions: outputOptions,
                ownershipChallenge: ownershipChallenge
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Logpush.Jobs.Reply.Delete {
        try await self.contract.zones.logpush.jobs.delete(zoneId: self.zoneId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var logs: Cloudflare.Path.Zone.Logs { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs {
    public struct Control: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs {
    public var control: Cloudflare.Path.Zone.Logs.Control { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Control {
    public struct Retention: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Control {
    public var retention: Cloudflare.Path.Zone.Logs.Control.Retention { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Control.Retention {
    public struct Flag: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Control.Retention {
    public var flag: Cloudflare.Path.Zone.Logs.Control.Retention.Flag { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Control.Retention.Flag {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolRetentionFlagResponseSingle { try await self.contract.zones.logs.control.retention.flag.get(zoneId: self.zoneId) }

    public func create(flag: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolRetentionFlagResponseSingle {
        try await self.contract.zones.logs.control.retention.flag.create(zoneId: self.zoneId, CloudflareContracts39.Zones.Logs.Control.Retention.Flag.Request.Create(flag: flag))
    }
}

extension Cloudflare.Path.Zone.Logs {
    public struct Explorer: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs {
    public var explorer: Cloudflare.Path.Zone.Logs.Explorer { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public var datasets: Cloudflare.Path.Zone.Logs.Explorer.Datasets { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Datasets {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse { try await self.contract.zones.logs.explorer.datasets.list(zoneId: self.zoneId) }

    public func create(
        dataset: String,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.zones.logs.explorer.datasets.create(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Create(dataset: dataset, fields: fields, filter: filter, filterAttackTraffic: filterAttackTraffic)
        )
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Datasets {
    public struct Available: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Datasets {
    public var available: Cloudflare.Path.Zone.Logs.Explorer.Datasets.Available { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Datasets.Available {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse { try await self.contract.zones.logs.explorer.datasets.available.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public var query: Cloudflare.Path.Zone.Logs.Explorer.Query { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Query {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Query {
    public var sql: Cloudflare.Path.Zone.Logs.Explorer.Query.Sql { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Query.Sql {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(query: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.zones.logs.explorer.query.sql.list(zoneId: self.zoneId, CloudflareContracts39.Zones.Logs.Explorer.Query.Sql.Request.ListQuery(query: query))
    }

    public func create(_ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.zones.logs.explorer.query.sql.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Explorer {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Zone.Logs.Explorer.Dataset { .init(contract: contract, zoneId: zoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Zone.Logs.Explorer.Dataset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.zones.logs.explorer.datasets.get(zoneId: self.zoneId, datasetId: self.datasetId)
    }

    public func replace(
        enabled: Bool,
        deletionProtection: Bool? = nil,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.zones.logs.explorer.datasets.replace(
            zoneId: self.zoneId,
            datasetId: self.datasetId,
            CloudflareContracts39.Zones.Logs.Explorer.Datasets.Request.Replace(
                enabled: enabled,
                deletionProtection: deletionProtection,
                fields: fields,
                filter: filter,
                filterAttackTraffic: filterAttackTraffic
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.zones.logs.explorer.datasets.delete(zoneId: self.zoneId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Zone.Logs {
    public struct Rayids: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs {
    public var rayids: Cloudflare.Path.Zone.Logs.Rayids { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs {
    public struct Received: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs {
    public var received: Cloudflare.Path.Zone.Logs.Received { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Received {
    public func get(
        end: Cloudflare.LogshareEndForm,
        start: Cloudflare.LogshareStartForm? = nil,
        fields: String? = nil,
        sample: Double? = nil,
        count: Int64? = nil,
        timestamps: CloudflareContracts39.Zones.Logs.Received.Request.GetQuery.Timestamps? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogshareLogsResponseJsonLines {
        try await self.contract.zones.logs.received.get(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Logs.Received.Request.GetQuery(end: end, start: start, fields: fields, sample: sample, count: count, timestamps: timestamps)
        )
    }
}

extension Cloudflare.Path.Zone.Logs.Received {
    public struct Fields: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Logs.Received {
    public var fields: Cloudflare.Path.Zone.Logs.Received.Fields { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Logs.Received.Fields {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogshareFieldsResponse { try await self.contract.zones.logs.received.fields.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Logs {
    public struct Ray: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rayId: String
    }
}

extension Cloudflare.Path.Zone.Logs {
    public func ray(_ rayId: String) -> Cloudflare.Path.Zone.Logs.Ray { .init(contract: contract, zoneId: zoneId, rayId: rayId) }
}

extension Cloudflare.Path.Zone.Logs.Ray {
    public func get(
        fields: String? = nil,
        timestamps: CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery.Timestamps? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogshareLogsResponseJsonLines {
        try await self.contract.zones.logs.rayids.get(zoneId: self.zoneId, rayId: self.rayId, CloudflareContracts39.Zones.Logs.Rayids.Request.GetQuery(fields: fields, timestamps: timestamps))
    }
}

extension Cloudflare.Path.Zone {
    public struct ManagedHeaders: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var managedHeaders: Cloudflare.Path.Zone.ManagedHeaders { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ManagedHeaders {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.ManagedHeaders.Reply.Get { try await self.contract.zones.managedHeaders.get(zoneId: self.zoneId) }

    public func update(
        managedRequestHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedRequestHeaders]? = nil,
        managedResponseHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedResponseHeaders]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.ManagedHeaders.Reply.Update {
        try await self.contract.zones.managedHeaders.update(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.ManagedHeaders.Request.Update(managedRequestHeaders: managedRequestHeaders, managedResponseHeaders: managedResponseHeaders)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.managedHeaders.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Media: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var media: Cloudflare.Path.Zone.Media { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Media {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Media {
    public var usage: Cloudflare.Path.Zone.Media.Usage { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Media.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts39.Zones.Media.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.zones.media.usage.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Media.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Monetization: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var monetization: Cloudflare.Path.Zone.Monetization { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Monetization {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse { try await self.contract.zones.monetization.get(zoneId: self.zoneId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationZoneEligibilityCheckResponse { try await self.contract.zones.monetization.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Monetization {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Monetization {
    public var rules: Cloudflare.Path.Zone.Monetization.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Monetization.Rules {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse { try await self.contract.zones.monetization.rules.get(zoneId: self.zoneId) }

    public func replace(rules: [Cloudflare.MonetizationMonetizationRuleInput]) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse {
        try await self.contract.zones.monetization.rules.replace(zoneId: self.zoneId, CloudflareContracts39.Zones.Monetization.Rules.Request.Replace(rules: rules))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse { try await self.contract.zones.monetization.rules.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Monetization {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.Monetization {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.Monetization.Rule { .init(contract: contract, zoneId: zoneId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.Monetization.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleResponse {
        try await self.contract.zones.monetization.rules.get(zoneId: self.zoneId, ruleId: self.ruleId)
    }

    public func update(
        address: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        expression: String? = nil,
        price: String? = nil,
        scheme: CloudflareContracts39.Zones.Monetization.Rules.Request.Update.Scheme? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse {
        try await self.contract.zones.monetization.rules.update(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts39.Zones.Monetization.Rules.Request.Update(address: address, description: description, enabled: enabled, expression: expression, price: price, scheme: scheme)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationRuleCollectionResponse {
        try await self.contract.zones.monetization.rules.delete(zoneId: self.zoneId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Observability: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var observability: Cloudflare.Path.Zone.Observability { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Observability {
    public struct Tracing: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Observability {
    public var tracing: Cloudflare.Path.Zone.Observability.Tracing { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Observability.Tracing {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Observability.Tracing {
    public var rules: Cloudflare.Path.Zone.Observability.Tracing.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Observability.Tracing.Rules {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply { try await self.contract.zones.observability.tracing.rules.get(zoneId: self.zoneId) }

    public func replace(rules: [Cloudflare.Rules]) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply {
        try await self.contract.zones.observability.tracing.rules.replace(zoneId: self.zoneId, CloudflareContracts39.Zones.Observability.Tracing.Rules.Request.Replace(rules: rules))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingRulesGetReply { try await self.contract.zones.observability.tracing.rules.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Observability.Tracing {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Observability.Tracing {
    public var settings: Cloudflare.Path.Zone.Observability.Tracing.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Observability.Tracing.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply { try await self.contract.zones.observability.tracing.settings.get(zoneId: self.zoneId) }

    public func update(
        destinations: [String]? = nil,
        enabled: Bool? = nil,
        forwardContext: Bool? = nil,
        persist: Bool? = nil,
        propagationPolicy: CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update.PropagationPolicy? = nil,
        samplingRatio: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply {
        try await self.contract.zones.observability.tracing.settings.update(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Observability.Tracing.Settings.Request.Update(
                destinations: destinations,
                enabled: enabled,
                forwardContext: forwardContext,
                persist: persist,
                propagationPolicy: propagationPolicy,
                samplingRatio: samplingRatio
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZoneObservabilityTracingSettingsGetReply {
        try await self.contract.zones.observability.tracing.settings.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var origin: Cloudflare.Path.Zone.Origin { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Origin {
    public struct CloudRegions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Origin {
    public var cloudRegions: Cloudflare.Path.Zone.Origin.CloudRegions { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.List {
        try await self.contract.zones.origin.cloudRegions.list(zoneId: self.zoneId, CloudflareContracts39.Zones.Origin.CloudRegions.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions {
    public var batch: Cloudflare.Path.Zone.Origin.CloudRegions.Batch { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions.Batch {
    public func replace(_ request: [Cloudflare.CacheSettingsOriginCloudRegionV2Request]) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Replace {
        try await self.contract.zones.origin.cloudRegions.batch.replace(zoneId: self.zoneId, request)
    }

    public func delete(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Batch.Reply.Delete {
        try await self.contract.zones.origin.cloudRegions.batch.delete(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions {
    public struct SupportedRegions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions {
    public var supportedRegions: Cloudflare.Path.Zone.Origin.CloudRegions.SupportedRegions { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Origin.CloudRegions.SupportedRegions {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.SupportedRegions.Reply.Get {
        try await self.contract.zones.origin.cloudRegions.supportedRegions.get(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Origin {
    public struct OriginIp: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let originIp: String
    }
}

extension Cloudflare.Path.Zone.Origin {
    public func originIp(_ originIp: String) -> Cloudflare.Path.Zone.Origin.OriginIp { .init(contract: contract, zoneId: zoneId, originIp: originIp) }
}

extension Cloudflare.Path.Zone.Origin.OriginIp {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Get {
        try await self.contract.zones.origin.cloudRegions.get(zoneId: self.zoneId, originIp: self.originIp)
    }

    public func replace(
        originIp: String,
        region: String,
        vendor: CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace.Vendor
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Replace {
        try await self.contract.zones.origin.cloudRegions.replace(
            zoneId: self.zoneId,
            originIp: self.originIp,
            CloudflareContracts39.Zones.Origin.CloudRegions.Request.Replace(originIp: originIp, region: region, vendor: vendor)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Origin.CloudRegions.Reply.Delete {
        try await self.contract.zones.origin.cloudRegions.delete(zoneId: self.zoneId, originIp: self.originIp)
    }
}
