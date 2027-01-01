public import Cloudflare_Calls_1
public import Cloudflare_Contracts_45
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Scope.Firewall.AccessRules {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Scope.Firewall.AccessRules {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Scope.Firewall.AccessRules.Rule { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, ruleId: ruleId) }
}

extension Cloudflare.Path.Scope.Firewall.AccessRules.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.firewall.accessRules.rules.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, ruleId: self.ruleId)
    }

    public func update(
        allowedModes: [CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.AllowedModes],
        configuration: Cloudflare.FirewallConfiguration,
        id: String,
        mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Mode,
        scope: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update.Scope,
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.firewall.accessRules.rules.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            ruleId: self.ruleId,
            CloudflareContracts45.Firewall.AccessRules.Rules.Request.Update(
                allowedModes: allowedModes,
                configuration: configuration,
                id: id,
                mode: mode,
                scope: scope,
                createdOn: createdOn,
                modifiedOn: modifiedOn,
                notes: notes
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallApiResponseSingleId {
        try await self.contract.firewall.accessRules.rules.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Scope.Firewall {
    public struct PayloadLogging: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Firewall {
    public var payloadLogging: Cloudflare.Path.Scope.Firewall.PayloadLogging { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Firewall.PayloadLogging {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Firewall.PayloadLogging {
    public var key: Cloudflare.Path.Scope.Firewall.PayloadLogging.Key { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Firewall.PayloadLogging.Key {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.firewall.payloadLogging.key.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func replace(publicKey: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.firewall.payloadLogging.key.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Firewall.PayloadLogging.Key.Request.Replace(publicKey: publicKey)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.firewall.payloadLogging.key.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }
}

extension Cloudflare.Path.Scope {
    public struct Intel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var intel: Cloudflare.Path.Scope.Intel { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Intel {
    public struct Sinkholes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Intel {
    public var sinkholes: Cloudflare.Path.Scope.Intel.Sinkholes { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Intel {
    public struct Sinkhole: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Scope.Intel {
    public func sinkhole(_ sinkholeId: String) -> Cloudflare.Path.Scope.Intel.Sinkhole {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, sinkholeId: sinkholeId)
    }
}

extension Cloudflare.Path.Scope.Intel.Sinkhole {
    public struct Ingresses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Scope.Intel.Sinkhole {
    public var ingresses: Cloudflare.Path.Scope.Intel.Sinkhole.Ingresses { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, sinkholeId: sinkholeId) }
}

extension Cloudflare.Path.Scope.Intel.Sinkhole.Ingresses {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressCollectionResponse {
        try await self.contract.intel.sinkholes.ingresses.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, sinkholeId: self.sinkholeId)
    }
}

extension Cloudflare.Path.Scope {
    public struct LoadBalancers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var loadBalancers: Cloudflare.Path.Scope.LoadBalancers { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.LoadBalancers {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection {
        try await self.contract.loadBalancers.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.LoadBalancers.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(
        defaultPools: [String],
        fallbackPool: String,
        name: String,
        adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
        countryPools: [String: [String]]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
        networks: [String]? = nil,
        poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
        popPools: [String: [String]]? = nil,
        proxied: Bool? = nil,
        randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
        regionPools: [String: [String]]? = nil,
        rules: [CloudflareContracts45.LoadBalancers.Request.Create.Rules]? = nil,
        sessionAffinity: CloudflareContracts45.LoadBalancers.Request.Create.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts45.LoadBalancers.Request.Create.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.loadBalancers.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.LoadBalancers.Request.Create(
                defaultPools: defaultPools,
                fallbackPool: fallbackPool,
                name: name,
                adaptiveRouting: adaptiveRouting,
                countryPools: countryPools,
                description: description,
                enabled: enabled,
                locationStrategy: locationStrategy,
                networks: networks,
                poolSets: poolSets,
                popPools: popPools,
                proxied: proxied,
                randomSteering: randomSteering,
                regionPools: regionPools,
                rules: rules,
                sessionAffinity: sessionAffinity,
                sessionAffinityAttributes: sessionAffinityAttributes,
                sessionAffinityTtl: sessionAffinityTtl,
                steeringPolicy: steeringPolicy,
                ttl: ttl
            )
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Logpush: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var logpush: Cloudflare.Path.Scope.Logpush { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public var datasets: Cloudflare.Path.Scope.Logpush.Datasets { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public var jobs: Cloudflare.Path.Scope.Logpush.Jobs { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection {
        try await self.contract.logpush.jobs.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func create(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        dataset: CloudflareContracts45.Logpush.Jobs.Request.Create.Dataset? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts45.Logpush.Jobs.Request.Create.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.logpush.jobs.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Jobs.Request.Create(
                destinationConf: destinationConf,
                dataset: dataset,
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
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Ownership: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public var ownership: Cloudflare.Path.Scope.Logpush.Ownership { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Ownership {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse {
        try await self.contract.logpush.ownership.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Ownership.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Scope.Logpush.Ownership {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Ownership {
    public var validate: Cloudflare.Path.Scope.Logpush.Ownership.Validate { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Ownership.Validate {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse {
        try await self.contract.logpush.ownership.validate.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Ownership.Validate.Request.Create(destinationConf: destinationConf, ownershipChallenge: ownershipChallenge)
        )
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public var validate: Cloudflare.Path.Scope.Logpush.Validate { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Validate {
    public struct Destination: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Validate {
    public var destination: Cloudflare.Path.Scope.Logpush.Validate.Destination { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Validate.Destination {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.logpush.validate.destination.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Validate.Destination.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Scope.Logpush.Validate.Destination {
    public struct Exists: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Validate.Destination {
    public var exists: Cloudflare.Path.Scope.Logpush.Validate.Destination.Exists { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Validate.Destination.Exists {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse {
        try await self.contract.logpush.validate.destination.exists.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Validate.Destination.Exists.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Scope.Logpush.Validate {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Validate {
    public var origin: Cloudflare.Path.Scope.Logpush.Validate.Origin { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logpush.Validate.Origin {
    public func create(logpullOptions: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.logpush.validate.origin.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logpush.Validate.Origin.Request.Create(logpullOptions: logpullOptions)
        )
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Scope.Logpush.Dataset {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, datasetId: datasetId)
    }
}

extension Cloudflare.Path.Scope.Logpush.Dataset {
    public struct Fields: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Dataset {
    public var fields: Cloudflare.Path.Scope.Logpush.Dataset.Fields { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Scope.Logpush.Dataset.Fields {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection {
        try await self.contract.logpush.datasets.fields.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Scope.Logpush.Dataset {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Scope.Logpush.Dataset {
    public var jobs: Cloudflare.Path.Scope.Logpush.Dataset.Jobs { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, datasetId: datasetId) }
}

extension Cloudflare.Path.Scope.Logpush.Dataset.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection {
        try await self.contract.logpush.datasets.jobs.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let jobId: Int64
    }
}

extension Cloudflare.Path.Scope.Logpush {
    public func job(_ jobId: Int64) -> Cloudflare.Path.Scope.Logpush.Job { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, jobId: jobId) }
}

extension Cloudflare.Path.Scope.Logpush.Job {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.logpush.jobs.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, jobId: self.jobId)
    }

    public func replace(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts45.Logpush.Jobs.Request.Replace.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.logpush.jobs.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            jobId: self.jobId,
            CloudflareContracts45.Logpush.Jobs.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts45.Logpush.Jobs.Reply.Delete {
        try await self.contract.logpush.jobs.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Scope {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var logs: Cloudflare.Path.Scope.Logs { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logs {
    public struct Explorer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logs {
    public var explorer: Cloudflare.Path.Scope.Logs.Explorer { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public var datasets: Cloudflare.Path.Scope.Logs.Explorer.Datasets { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Datasets {
    public func list(includeZones: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse {
        try await self.contract.logs.explorer.datasets.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logs.Explorer.Datasets.Request.ListQuery(includeZones: includeZones)
        )
    }

    public func create(
        dataset: String,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.logs.explorer.datasets.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logs.Explorer.Datasets.Request.Create(dataset: dataset, fields: fields, filter: filter, filterAttackTraffic: filterAttackTraffic)
        )
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Datasets {
    public struct Available: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Datasets {
    public var available: Cloudflare.Path.Scope.Logs.Explorer.Datasets.Available { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Datasets.Available {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse {
        try await self.contract.logs.explorer.datasets.available.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public var query: Cloudflare.Path.Scope.Logs.Explorer.Query { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}
