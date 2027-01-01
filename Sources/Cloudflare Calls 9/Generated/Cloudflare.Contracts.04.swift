public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_39
public import Cloudflare_Contracts_40
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Zone {
    public struct RateLimits: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var rateLimits: Cloudflare.Path.Zone.RateLimits { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.RateLimits {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.zones.rateLimits.get(zoneId: self.zoneId, CloudflareContracts39.Zones.RateLimits.Request.GetZoneIdQuery(page: page, perPage: perPage))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        action: CloudflareContracts39.Zones.RateLimits.Request.Create.Action,
        match: CloudflareContracts39.Zones.RateLimits.Request.Create.Match,
        period: Int64,
        threshold: Double
    ) async throws(Cloudflare.Failure) {
        try await self.contract.zones.rateLimits.create(zoneId: self.zoneId, CloudflareContracts39.Zones.RateLimits.Request.Create(action: action, match: match, period: period, threshold: threshold))
    }
}

extension Cloudflare.Path.Zone {
    public struct Rulesets: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var rulesets: Cloudflare.Path.Zone.Rulesets { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Rulesets {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Reply.List {
        try await self.contract.zones.rulesets.list(zoneId: self.zoneId, CloudflareContracts40.Zones.Rulesets.Request.ListQuery(cursor: cursor, perPage: perPage))
    }

    public func create(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        name: String,
        version: String,
        kind: CloudflareContracts40.Zones.Rulesets.Request.Create.Kind,
        phase: CloudflareContracts40.Zones.Rulesets.Request.Create.Phase,
        dryRun: Bool? = nil,
        description: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Reply.Create {
        try await self.contract.zones.rulesets.create(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.Rulesets.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts40.Zones.Rulesets.Request.Create(id: id, lastUpdated: lastUpdated, name: name, version: version, kind: kind, phase: phase, description: description, rules: rules)
        )
    }
}

extension Cloudflare.Path.Zone.Rulesets {
    public struct Phases: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Rulesets {
    public var phases: Cloudflare.Path.Zone.Rulesets.Phases { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Rulesets {
    public struct RulesetPhase: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Zone.Rulesets {
    public func rulesetPhase(_ rulesetPhase: String) -> Cloudflare.Path.Zone.Rulesets.RulesetPhase { .init(contract: contract, zoneId: zoneId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase {
    public struct Entrypoint: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase {
    public var entrypoint: Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint { .init(contract: contract, zoneId: zoneId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Get {
        try await self.contract.zones.rulesets.phases.entrypoint.get(zoneId: self.zoneId, rulesetPhase: self.rulesetPhase)
    }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Reply.Replace {
        try await self.contract.zones.rulesets.phases.entrypoint.replace(
            zoneId: self.zoneId,
            rulesetPhase: self.rulesetPhase,
            CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, rules: rules)
        )
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint {
    public var versions: Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint.Versions { .init(contract: contract, zoneId: zoneId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.List {
        try await self.contract.zones.rulesets.phases.entrypoint.versions.list(zoneId: self.zoneId, rulesetPhase: self.rulesetPhase)
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetPhase: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
        .init(contract: contract, zoneId: zoneId, rulesetPhase: rulesetPhase, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Zone.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
        try await self.contract.zones.rulesets.phases.entrypoint.versions.get(zoneId: self.zoneId, rulesetPhase: self.rulesetPhase, rulesetVersion: self.rulesetVersion)
    }
}

extension Cloudflare.Path.Zone {
    public struct SchemaValidation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var schemaValidation: Cloudflare.Path.Zone.SchemaValidation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public struct Schemas: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public var schemas: Cloudflare.Path.Zone.SchemaValidation.Schemas { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schemas {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        omitSource: Bool? = nil,
        validationEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.List {
        try await self.contract.zones.schemaValidation.schemas.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.ListQuery(page: page, perPage: perPage, omitSource: omitSource, validationEnabled: validationEnabled)
        )
    }

    public func create(name: String, source: String, validationEnabled: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Create {
        try await self.contract.zones.schemaValidation.schemas.create(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Create(name: name, source: source, validationEnabled: validationEnabled)
        )
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schemas {
    public struct Hosts: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schemas {
    public var hosts: Cloudflare.Path.Zone.SchemaValidation.Schemas.Hosts { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schemas.Hosts {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Reply.List {
        try await self.contract.zones.schemaValidation.schemas.hosts.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Hosts.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public var settings: Cloudflare.Path.Zone.SchemaValidation.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Get {
        try await self.contract.zones.schemaValidation.settings.get(zoneId: self.zoneId)
    }

    public func replace(
        validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace.ValidationDefaultMitigationAction,
        validationOverrideMitigationAction: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Replace {
        try await self.contract.zones.schemaValidation.settings.replace(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Replace(
                validationDefaultMitigationAction: validationDefaultMitigationAction,
                validationOverrideMitigationAction: validationOverrideMitigationAction
            )
        )
    }

    public func update(
        validationDefaultMitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update.ValidationDefaultMitigationAction? = nil,
        validationOverrideMitigationAction: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Reply.Update {
        try await self.contract.zones.schemaValidation.settings.update(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Settings.Request.Update(
                validationDefaultMitigationAction: validationDefaultMitigationAction,
                validationOverrideMitigationAction: validationOverrideMitigationAction
            )
        )
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings {
    public var operations: Cloudflare.Path.Zone.SchemaValidation.Settings.Operations { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings.Operations {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.List {
        try await self.contract.zones.schemaValidation.settings.operations.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func update(
        _ request: [String: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.UpdateBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Update {
        try await self.contract.zones.schemaValidation.settings.operations.update(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings {
    public func operation(_ operationId: String) -> Cloudflare.Path.Zone.SchemaValidation.Settings.Operation { .init(contract: contract, zoneId: zoneId, operationId: operationId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Settings.Operation {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Get {
        try await self.contract.zones.schemaValidation.settings.operations.get(zoneId: self.zoneId, operationId: self.operationId)
    }

    public func replace(
        mitigationAction: CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace.MitigationAction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Replace {
        try await self.contract.zones.schemaValidation.settings.operations.replace(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Request.Replace(mitigationAction: mitigationAction)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Settings.Operations.Reply.Delete {
        try await self.contract.zones.schemaValidation.settings.operations.delete(zoneId: self.zoneId, operationId: self.operationId)
    }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Zone.SchemaValidation {
    public func schema(_ schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Zone.SchemaValidation.Schema { .init(contract: contract, zoneId: zoneId, schemaId: schemaId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schema {
    public func get(omitSource: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPublicSchemaSuccessResult {
        try await self.contract.zones.schemaValidation.schemas.get(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.GetQuery(omitSource: omitSource)
        )
    }

    public func update(validationEnabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPublicSchemaSuccessResult {
        try await self.contract.zones.schemaValidation.schemas.update(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Request.Update(validationEnabled: validationEnabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Reply.Delete {
        try await self.contract.zones.schemaValidation.schemas.delete(zoneId: self.zoneId, schemaId: self.schemaId)
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schema {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schema {
    public var operations: Cloudflare.Path.Zone.SchemaValidation.Schema.Operations { .init(contract: contract, zoneId: zoneId, schemaId: schemaId) }
}

extension Cloudflare.Path.Zone.SchemaValidation.Schema.Operations {
    public func list(
        feature: [CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.Feature]? = nil,
        host: [String]? = nil,
        method: [String]? = nil,
        endpoint: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        operationStatus: CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery.OperationStatus? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Reply.List {
        try await self.contract.zones.schemaValidation.schemas.operations.list(
            zoneId: self.zoneId,
            schemaId: self.schemaId,
            CloudflareContracts40.Zones.SchemaValidation.Schemas.Operations.Request.ListQuery(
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
    public struct SecondaryDns: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var secondaryDns: Cloudflare.Path.Zone.SecondaryDns { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public struct ForceAxfr: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public var forceAxfr: Cloudflare.Path.Zone.SecondaryDns.ForceAxfr { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.ForceAxfr {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsForceResponse { try await self.contract.zones.secondaryDns.forceAxfr.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public struct Incoming: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public var incoming: Cloudflare.Path.Zone.SecondaryDns.Incoming { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Incoming {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming { try await self.contract.zones.secondaryDns.incoming.get(zoneId: self.zoneId) }

    public func create(autoRefreshSeconds: Int64, id: String, name: String, peers: [String]) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming {
        try await self.contract.zones.secondaryDns.incoming.create(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Create(autoRefreshSeconds: autoRefreshSeconds, id: id, name: name, peers: peers)
        )
    }

    public func replace(autoRefreshSeconds: Int64, id: String, name: String, peers: [String]) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseIncoming {
        try await self.contract.zones.secondaryDns.incoming.replace(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecondaryDns.Incoming.Request.Replace(autoRefreshSeconds: autoRefreshSeconds, id: id, name: name, peers: peers)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse { try await self.contract.zones.secondaryDns.incoming.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public struct Outgoing: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns {
    public var outgoing: Cloudflare.Path.Zone.SecondaryDns.Outgoing { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing { try await self.contract.zones.secondaryDns.outgoing.get(zoneId: self.zoneId) }

    public func create(id: String, name: String, peers: [String]) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing {
        try await self.contract.zones.secondaryDns.outgoing.create(zoneId: self.zoneId, CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Create(id: id, name: name, peers: peers))
    }

    public func replace(id: String, name: String, peers: [String]) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponseOutgoing {
        try await self.contract.zones.secondaryDns.outgoing.replace(zoneId: self.zoneId, CloudflareContracts40.Zones.SecondaryDns.Outgoing.Request.Replace(id: id, name: name, peers: peers))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse { try await self.contract.zones.secondaryDns.outgoing.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public struct Disable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public var disable: Cloudflare.Path.Zone.SecondaryDns.Outgoing.Disable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing.Disable {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsDisableTransferResponse { try await self.contract.zones.secondaryDns.outgoing.disable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public struct Enable: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public var enable: Cloudflare.Path.Zone.SecondaryDns.Outgoing.Enable { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing.Enable {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsEnableTransferResponse { try await self.contract.zones.secondaryDns.outgoing.enable.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public struct ForceNotify: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public var forceNotify: Cloudflare.Path.Zone.SecondaryDns.Outgoing.ForceNotify { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing.ForceNotify {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsForceResponse2 { try await self.contract.zones.secondaryDns.outgoing.forceNotify.create(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing {
    public var status: Cloudflare.Path.Zone.SecondaryDns.Outgoing.Status { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecondaryDns.Outgoing.Status {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsEnableTransferResponse { try await self.contract.zones.secondaryDns.outgoing.status.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct SecurityCenter: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var securityCenter: Cloudflare.Path.Zone.SecurityCenter { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public struct Insights: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public var insights: Cloudflare.Path.Zone.SecurityCenter.Insights { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public func get(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Source]? = nil,
        severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Insights.Reply.Get {
        try await self.contract.zones.securityCenter.insights.get(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.Request.GetQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq,
                page: page,
                perPage: perPage
            )
        )
    }
}
