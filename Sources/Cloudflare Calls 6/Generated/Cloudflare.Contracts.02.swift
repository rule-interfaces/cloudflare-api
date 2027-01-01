public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_21
public import Cloudflare_Contracts_22
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Account.K2 {
    public struct Streams: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.K2 {
    public var streams: Cloudflare.Path.Account.K2.Streams { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.K2.Streams {
    public func list(name: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamListResponse {
        try await self.contract.accounts.k2.streams.list(accountId: self.accountId, CloudflareContracts21.Accounts.K2.Streams.Request.ListQuery(name: name, page: page, perPage: perPage))
    }

    public func create(
        name: String,
        http: Cloudflare.CloudflareK2K2StreamHttpInput? = nil,
        retentionSeconds: Int64? = nil,
        workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse {
        try await self.contract.accounts.k2.streams.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.K2.Streams.Request.Create(name: name, http: http, retentionSeconds: retentionSeconds, workerBinding: workerBinding)
        )
    }
}

extension Cloudflare.Path.Account.K2 {
    public struct Stream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let streamId: String
    }
}

extension Cloudflare.Path.Account.K2 {
    public func stream(_ streamId: String) -> Cloudflare.Path.Account.K2.Stream { .init(contract: contract, accountId: accountId, streamId: streamId) }
}

extension Cloudflare.Path.Account.K2.Stream {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse {
        try await self.contract.accounts.k2.streams.get(accountId: self.accountId, streamId: self.streamId)
    }

    public func update(
        http: Cloudflare.CloudflareK2K2StreamHttpInput? = nil,
        retentionSeconds: Int64? = nil,
        workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse {
        try await self.contract.accounts.k2.streams.update(
            accountId: self.accountId,
            streamId: self.streamId,
            CloudflareContracts21.Accounts.K2.Streams.Request.Update(http: http, retentionSeconds: retentionSeconds, workerBinding: workerBinding)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.K2.Streams.Reply.Delete {
        try await self.contract.accounts.k2.streams.delete(accountId: self.accountId, streamId: self.streamId)
    }
}

extension Cloudflare.Path.Account.K2.Stream {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let streamId: String
    }
}

extension Cloudflare.Path.Account.K2.Stream {
    public var subscriptions: Cloudflare.Path.Account.K2.Stream.Subscriptions { .init(contract: contract, accountId: accountId, streamId: streamId) }
}

extension Cloudflare.Path.Account.K2.Stream.Subscriptions {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse {
        try await self.contract.accounts.k2.streams.subscriptions.list(accountId: self.accountId, streamId: self.streamId)
    }
}

extension Cloudflare.Path.Account {
    public struct LoadBalancers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var loadBalancers: Cloudflare.Path.Account.LoadBalancers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasResponseCollection {
        try await self.contract.accounts.loadBalancers.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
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
        rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Create.Rules]? = nil,
        sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Create.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Request.Create(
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

extension Cloudflare.Path.Account.LoadBalancers {
    public struct MonitorGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var monitorGroups: Cloudflare.Path.Account.LoadBalancers.MonitorGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.MonitorGroups {
    public func list(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupResponseCollection {
        try await self.contract.accounts.loadBalancers.monitorGroups.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(
        description: String,
        id: String,
        members: [Cloudflare.LoadBalancingMonitorGroupMember],
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Create(description: description, id: id, members: members, createdOn: createdOn, modifiedOn: modifiedOn)
        )
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Monitors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var monitors: Cloudflare.Path.Account.LoadBalancers.Monitors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Monitors {
    public func list(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseCollection {
        try await self.contract.accounts.loadBalancers.monitors.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(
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
        type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.accounts.loadBalancers.monitors.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create(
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

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Pools: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var pools: Cloudflare.Path.Account.LoadBalancers.Pools { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Pools {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        monitor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasResponseCollection {
        try await self.contract.accounts.loadBalancers.pools.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset, monitor: monitor)
        )
    }

    public func create(
        name: String,
        origins: [Cloudflare.LoadBalancingOrigin],
        checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.CheckRegions]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.HealthSources]? = nil,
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
        try await self.contract.accounts.loadBalancers.pools.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create(
                name: name,
                origins: origins,
                checkRegions: checkRegions,
                description: description,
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
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        notificationEmail: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasResponseCollection {
        try await self.contract.accounts.loadBalancers.pools.update(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery2(page: page, perPage: perPage, limit: limit, offset: offset),
            CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery(notificationEmail: notificationEmail)
        )
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var preview: Cloudflare.Path.Account.LoadBalancers.Preview { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var regions: Cloudflare.Path.Account.LoadBalancers.Regions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Regions {
    public func get(
        subdivisionCode: String? = nil,
        subdivisionCodeA2: String? = nil,
        countryCodeA2: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection {
        try await self.contract.accounts.loadBalancers.regions.get(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Regions.Request.GetAccountIdQuery(subdivisionCode: subdivisionCode, subdivisionCodeA2: subdivisionCodeA2, countryCodeA2: countryCodeA2)
        )
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var search: Cloudflare.Path.Account.LoadBalancers.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Search {
    public func get(
        query: String? = nil,
        references: Cloudflare.Change<CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery.References>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.LoadBalancers.Search.Reply.Get {
        try await self.contract.accounts.loadBalancers.search.get(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.LoadBalancers.Search.Request.GetQuery(query: query, references: references, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public var usage: Cloudflare.Path.Account.LoadBalancers.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Usage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasUsageResponse {
        try await self.contract.accounts.loadBalancers.usage.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct MonitorGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let monitorGroupId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func monitorGroup(_ monitorGroupId: String) -> Cloudflare.Path.Account.LoadBalancers.MonitorGroup { .init(contract: contract, accountId: accountId, monitorGroupId: monitorGroupId) }
}

extension Cloudflare.Path.Account.LoadBalancers.MonitorGroup {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.get(accountId: self.accountId, monitorGroupId: self.monitorGroupId)
    }

    public func replace(
        description: String,
        id: String,
        members: [Cloudflare.LoadBalancingMonitorGroupMember],
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.replace(
            accountId: self.accountId,
            monitorGroupId: self.monitorGroupId,
            CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Replace(description: description, id: id, members: members, createdOn: createdOn, modifiedOn: modifiedOn)
        )
    }

    public func update(
        description: String,
        id: String,
        members: [Cloudflare.LoadBalancingMonitorGroupMember],
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.update(
            accountId: self.accountId,
            monitorGroupId: self.monitorGroupId,
            CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Update(description: description, id: id, members: members, createdOn: createdOn, modifiedOn: modifiedOn)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.delete(accountId: self.accountId, monitorGroupId: self.monitorGroupId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers.MonitorGroup {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let monitorGroupId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers.MonitorGroup {
    public var references: Cloudflare.Path.Account.LoadBalancers.MonitorGroup.References { .init(contract: contract, accountId: accountId, monitorGroupId: monitorGroupId) }
}

extension Cloudflare.Path.Account.LoadBalancers.MonitorGroup.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupReferencesResponse {
        try await self.contract.accounts.loadBalancers.monitorGroups.references.list(accountId: self.accountId, monitorGroupId: self.monitorGroupId)
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public struct Monitor: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let monitorId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers {
    public func monitor(_ monitorId: String) -> Cloudflare.Path.Account.LoadBalancers.Monitor { .init(contract: contract, accountId: accountId, monitorId: monitorId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Monitor {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.accounts.loadBalancers.monitors.get(accountId: self.accountId, monitorId: self.monitorId)
    }

    public func replace(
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
        type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.accounts.loadBalancers.monitors.replace(
            accountId: self.accountId,
            monitorId: self.monitorId,
            CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace(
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

    public func update(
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
        type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.accounts.loadBalancers.monitors.update(
            accountId: self.accountId,
            monitorId: self.monitorId,
            CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingIdResponse {
        try await self.contract.accounts.loadBalancers.monitors.delete(accountId: self.accountId, monitorId: self.monitorId)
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
        type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse {
        try await self.contract.accounts.loadBalancers.monitors.preview(
            accountId: self.accountId,
            monitorId: self.monitorId,
            CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview(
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

extension Cloudflare.Path.Account.LoadBalancers.Monitor {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let monitorId: String
    }
}

extension Cloudflare.Path.Account.LoadBalancers.Monitor {
    public var references: Cloudflare.Path.Account.LoadBalancers.Monitor.References { .init(contract: contract, accountId: accountId, monitorId: monitorId) }
}

extension Cloudflare.Path.Account.LoadBalancers.Monitor.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorReferencesResponse {
        try await self.contract.accounts.loadBalancers.monitors.references.list(accountId: self.accountId, monitorId: self.monitorId)
    }
}
