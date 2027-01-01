public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_22
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Pool: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let poolId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func pool(_ poolId: String) -> Cloudflare.Path.Account.LoadBalancers.Pool { .init(contract: contract, accountId: accountId, poolId: poolId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.pools.get(accountId: self.accountId, poolId: self.poolId)
    }

    public func replace(
        name: String,
        origins: [Cloudflare.LoadBalancingOrigin],
        checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.CheckRegions]? = nil,
        description: String? = nil,
        disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.HealthSources]? = nil,
        latitude: Double? = nil,
        loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
        longitude: Double? = nil,
        minimumOrigins: Int64? = nil,
        monitor: String? = nil,
        monitorGroup: String? = nil,
        networks: [String]? = nil,
        notificationEmail: String? = nil,
        notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
        originSteering: Cloudflare.LoadBalancingOriginSteering? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.pools.replace(
            accountId: self.accountId,
            poolId: self.poolId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace(
                name: name,
                origins: origins,
                checkRegions: checkRegions,
                description: description,
                disabledAt: disabledAt,
                enabled: enabled,
                healthSources: healthSources,
                latitude: latitude,
                loadShedding: loadShedding,
                longitude: longitude,
                minimumOrigins: minimumOrigins,
                monitor: monitor,
                monitorGroup: monitorGroup,
                networks: networks,
                notificationEmail: notificationEmail,
                notificationFilter: notificationFilter,
                originSteering: originSteering
            )
        )
    }

    public func update(
        checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.CheckRegions]? = nil,
        description: String? = nil,
        disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.HealthSources]? = nil,
        latitude: Double? = nil,
        loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
        longitude: Double? = nil,
        minimumOrigins: Int64? = nil,
        monitor: String? = nil,
        monitorGroup: String? = nil,
        name: String? = nil,
        networks: [String]? = nil,
        notificationEmail: String? = nil,
        notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
        originSteering: Cloudflare.LoadBalancingOriginSteering? = nil,
        origins: [Cloudflare.LoadBalancingOrigin]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.pools.update(
            accountId: self.accountId,
            poolId: self.poolId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId(
                checkRegions: checkRegions,
                description: description,
                disabledAt: disabledAt,
                enabled: enabled,
                healthSources: healthSources,
                latitude: latitude,
                loadShedding: loadShedding,
                longitude: longitude,
                minimumOrigins: minimumOrigins,
                monitor: monitor,
                monitorGroup: monitorGroup,
                name: name,
                networks: networks,
                notificationEmail: notificationEmail,
                notificationFilter: notificationFilter,
                originSteering: originSteering,
                origins: origins
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasIdResponse {
        try await self.contract.accounts.loadBalancers.pools.delete(accountId: self.accountId, poolId: self.poolId)
    }

    public func preview(
        allowInsecure: Bool? = nil,
        consecutiveDown: Int64? = nil,
        consecutiveUp: Int64? = nil,
        description: String? = nil,
        expectedBody: String? = nil,
        expectedCodes: String? = nil,
        followRedirects: Bool? = nil,
        header: [String: [String]]? = nil,
        interval: Int64? = nil,
        method: String? = nil,
        path: String? = nil,
        port: Int64? = nil,
        probeZone: String? = nil,
        retries: Int64? = nil,
        timeout: Int64? = nil,
        type: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse {
        try await self.contract.accounts.loadBalancers.pools.preview(
            accountId: self.accountId,
            poolId: self.poolId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview(
                allowInsecure: allowInsecure,
                consecutiveDown: consecutiveDown,
                consecutiveUp: consecutiveUp,
                description: description,
                expectedBody: expectedBody,
                expectedCodes: expectedCodes,
                followRedirects: followRedirects,
                header: header,
                interval: interval,
                method: method,
                path: path,
                port: port,
                probeZone: probeZone,
                retries: retries,
                timeout: timeout,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool {
    public struct Health: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let poolId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool {
    public var health: Cloudflare.Path.Account.LoadBalancers.Pool.Health { .init(contract: contract, accountId: accountId, poolId: poolId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool.Health {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingHealthDetails {
        try await self.contract.accounts.loadBalancers.pools.health.get(accountId: self.accountId, poolId: self.poolId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let poolId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool {
    public var references: Cloudflare.Path.Account.LoadBalancers.Pool.References { .init(contract: contract, accountId: accountId, poolId: poolId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Pool.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPoolsReferencesResponse {
        try await self.contract.accounts.loadBalancers.pools.references.list(accountId: self.accountId, poolId: self.poolId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct PreviewStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func preview(_ previewId: String) -> Cloudflare.Path.Account.LoadBalancers.PreviewStep { .init(contract: contract, accountId: accountId, previewId: previewId) }
}

extension Cloudflare.Path.Account.LoadBalancers.PreviewStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResultResponse {
        try await self.contract.accounts.loadBalancers.preview.get(accountId: self.accountId, previewId: self.previewId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Region: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let regionId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func region(_ regionId: String) -> Cloudflare.Path.Account.LoadBalancers.Region { .init(contract: contract, accountId: accountId, regionId: regionId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Region {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.regions.get(accountId: self.accountId, regionId: self.regionId)
    }
}

extension Cloudflare.Path.Account {
    public struct Logpush: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var logpush: Cloudflare.Path.Account.Logpush { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public var datasets: Cloudflare.Path.Account.Logpush.Datasets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public var jobs: Cloudflare.Path.Account.Logpush.Jobs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection { try await self.contract.accounts.logpush.jobs.list(accountId: self.accountId) }

    public func create(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        dataset: CloudflareContracts22.Accounts.Logpush.Jobs.Request.Create.Dataset? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts22.Accounts.Logpush.Jobs.Request.Create.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.accounts.logpush.jobs.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Jobs.Request.Create(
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

extension Cloudflare.Path.Account.Logpush {
    public struct Ownership: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public var ownership: Cloudflare.Path.Account.Logpush.Ownership { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Ownership {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse {
        try await self.contract.accounts.logpush.ownership.create(accountId: self.accountId, CloudflareContracts22.Accounts.Logpush.Ownership.Request.Create(destinationConf: destinationConf))
    }
}

extension Cloudflare.Path.Account.Logpush.Ownership {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Ownership {
    public var validate: Cloudflare.Path.Account.Logpush.Ownership.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Ownership.Validate {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse {
        try await self.contract.accounts.logpush.ownership.validate.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Ownership.Validate.Request.Create(destinationConf: destinationConf, ownershipChallenge: ownershipChallenge)
        )
    }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Transformers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public var transformers: Cloudflare.Path.Account.Logpush.Transformers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Transformers {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseCollection { try await self.contract.accounts.logpush.transformers.list(accountId: self.accountId) }

    public func create(code: String, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle {
        try await self.contract.accounts.logpush.transformers.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Transformers.Request.Create(code: code, name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Logpush.Transformers {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Transformers {
    public var preview: Cloudflare.Path.Account.Logpush.Transformers.Preview { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Transformers.Preview {
    public func create(input: JSON, sql: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerPreviewResponse {
        try await self.contract.accounts.logpush.transformers.preview.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Transformers.Preview.Request.Create(input: input, sql: sql)
        )
    }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public var validate: Cloudflare.Path.Account.Logpush.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Validate {
    public struct Destination: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Validate {
    public var destination: Cloudflare.Path.Account.Logpush.Validate.Destination { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Validate.Destination {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.accounts.logpush.validate.destination.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Validate.Destination.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Account.Logpush.Validate.Destination {
    public struct Exists: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Validate.Destination {
    public var exists: Cloudflare.Path.Account.Logpush.Validate.Destination.Exists { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Validate.Destination.Exists {
    public func create(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse {
        try await self.contract.accounts.logpush.validate.destination.exists.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Validate.Destination.Exists.Request.Create(destinationConf: destinationConf)
        )
    }
}

extension Cloudflare.Path.Account.Logpush.Validate {
    public struct Origin: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Validate {
    public var origin: Cloudflare.Path.Account.Logpush.Validate.Origin { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logpush.Validate.Origin {
    public func create(logpullOptions: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse {
        try await self.contract.accounts.logpush.validate.origin.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logpush.Validate.Origin.Request.Create(logpullOptions: logpullOptions)
        )
    }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.Logpush {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Account.Logpush.Dataset { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Logpush.Dataset {
    public struct Fields: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Dataset {
    public var fields: Cloudflare.Path.Account.Logpush.Dataset.Fields { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Logpush.Dataset.Fields {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection {
        try await self.contract.accounts.logpush.datasets.fields.get(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.Logpush.Dataset {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.Logpush.Dataset {
    public var jobs: Cloudflare.Path.Account.Logpush.Dataset.Jobs { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Logpush.Dataset.Jobs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection {
        try await self.contract.accounts.logpush.datasets.jobs.list(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: Int64
    }
}

extension Cloudflare.Path.Account.Logpush {
    public func job(_ jobId: Int64) -> Cloudflare.Path.Account.Logpush.Job { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Logpush.Job {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.accounts.logpush.jobs.get(accountId: self.accountId, jobId: self.jobId)
    }

    public func replace(
        destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        enabled: Bool? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil,
        frequency: CloudflareContracts22.Accounts.Logpush.Jobs.Request.Replace.Frequency? = nil,
        kind: String? = nil,
        logpullOptions: String? = nil,
        maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
        maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
        maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
        name: String? = nil,
        outputOptions: Cloudflare.LogpushOutputOptions? = nil,
        ownershipChallenge: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle {
        try await self.contract.accounts.logpush.jobs.replace(
            accountId: self.accountId,
            jobId: self.jobId,
            CloudflareContracts22.Accounts.Logpush.Jobs.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.Logpush.Jobs.Reply.Delete {
        try await self.contract.accounts.logpush.jobs.delete(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Logpush {
    public struct Transformer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let transformerId: Int64
    }
}

extension Cloudflare.Path.Account.Logpush {
    public func transformer(_ transformerId: Int64) -> Cloudflare.Path.Account.Logpush.Transformer { .init(contract: contract, accountId: accountId, transformerId: transformerId) }
}

extension Cloudflare.Path.Account.Logpush.Transformer {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle {
        try await self.contract.accounts.logpush.transformers.get(accountId: self.accountId, transformerId: self.transformerId)
    }

    public func replace(name: String, code: String? = nil, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerResponseSingle {
        try await self.contract.accounts.logpush.transformers.replace(
            accountId: self.accountId,
            transformerId: self.transformerId,
            CloudflareContracts22.Accounts.Logpush.Transformers.Request.Replace(name: name, code: code, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerDeleteResponse {
        try await self.contract.accounts.logpush.transformers.delete(accountId: self.accountId, transformerId: self.transformerId)
    }
}

extension Cloudflare.Path.Account.Logpush.Transformer {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let transformerId: Int64
    }
}

extension Cloudflare.Path.Account.Logpush.Transformer {
    public var content: Cloudflare.Path.Account.Logpush.Transformer.Content { .init(contract: contract, accountId: accountId, transformerId: transformerId) }
}

extension Cloudflare.Path.Account.Logpush.Transformer.Content {
    public func get(versionId: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerContentResponse {
        try await self.contract.accounts.logpush.transformers.content.get(
            accountId: self.accountId,
            transformerId: self.transformerId,
            CloudflareContracts22.Accounts.Logpush.Transformers.Content.Request.GetQuery(versionId: versionId)
        )
    }
}

extension Cloudflare.Path.Account.Logpush.Transformer {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let transformerId: Int64
    }
}

extension Cloudflare.Path.Account.Logpush.Transformer {
    public var versions: Cloudflare.Path.Account.Logpush.Transformer.Versions { .init(contract: contract, accountId: accountId, transformerId: transformerId) }
}

extension Cloudflare.Path.Account.Logpush.Transformer.Versions {
    public func list(limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogpushTransformerVersionResponseCollection {
        try await self.contract.accounts.logpush.transformers.versions.list(
            accountId: self.accountId,
            transformerId: self.transformerId,
            CloudflareContracts22.Accounts.Logpush.Transformers.Versions.Request.ListQuery(limit: limit)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var logs: Cloudflare.Path.Account.Logs { .init(contract: contract, accountId: accountId) }
}
