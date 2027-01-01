public import Cloudflare_Calls_1
public import Cloudflare_Contracts_44
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3339

extension Cloudflare.Path.User.Argo {
    public struct CountZonesEnabled: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Argo {
    public var countZonesEnabled: Cloudflare.Path.User.Argo.CountZonesEnabled { .init(contract: contract) }
}

extension Cloudflare.Path.User.Argo.CountZonesEnabled {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ArgoConfigCountZonesResponse { try await self.contract.user.argo.countZonesEnabled.get() }
}

extension Cloudflare.Path.User {
    public struct AuditLogs: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var auditLogs: Cloudflare.Path.User.AuditLogs { .init(contract: contract) }
}

extension Cloudflare.Path.User.AuditLogs {
    public func get(
        id: String? = nil,
        export: Bool? = nil,
        actionType: String? = nil,
        actorIp: String? = nil,
        actorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        since: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Since? = nil,
        before: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Before? = nil,
        zoneName: String? = nil,
        direction: CloudflareContracts44.User.AuditLogs.Request.GetQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        hideUserLogs: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsResponseCollection {
        try await self.contract.user.auditLogs.get(
            CloudflareContracts44.User.AuditLogs.Request.GetQuery(
                id: id,
                export: export,
                actionType: actionType,
                actorIp: actorIp,
                actorEmail: actorEmail,
                since: since,
                before: before,
                zoneName: zoneName,
                direction: direction,
                perPage: perPage,
                page: page,
                hideUserLogs: hideUserLogs
            )
        )
    }
}

extension Cloudflare.Path.User {
    public struct Billing: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var billing: Cloudflare.Path.User.Billing { .init(contract: contract) }
}

extension Cloudflare.Path.User.Billing {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Billing {
    public var history: Cloudflare.Path.User.Billing.History { .init(contract: contract) }
}

extension Cloudflare.Path.User.Billing.History {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts44.User.Billing.History.Request.ListQuery.Order? = nil,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        type: String? = nil,
        action: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingHistoryCollection {
        try await self.contract.user.billing.history.list(
            CloudflareContracts44.User.Billing.History.Request.ListQuery(page: page, perPage: perPage, order: order, occurredAt: occurredAt, type: type, action: action)
        )
    }
}

extension Cloudflare.Path.User.Billing {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Billing {
    public var profile: Cloudflare.Path.User.Billing.Profile { .init(contract: contract) }
}

extension Cloudflare.Path.User.Billing.Profile {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBillingResponseSingle { try await self.contract.user.billing.profile.get() }
}

extension Cloudflare.Path.User {
    public struct CommunicationPreferences: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var communicationPreferences: Cloudflare.Path.User.CommunicationPreferences { .init(contract: contract) }
}

extension Cloudflare.Path.User.CommunicationPreferences {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CpsCommunicationPreferencesResponse { try await self.contract.user.communicationPreferences.get() }

    public func replace(
        languageLocale: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.LanguageLocale? = nil,
        preferences: [String: CloudflareContracts44.User.CommunicationPreferences.Request.Replace.Preferences]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CpsCommunicationPreferencesResponse {
        try await self.contract.user.communicationPreferences.replace(CloudflareContracts44.User.CommunicationPreferences.Request.Replace(languageLocale: languageLocale, preferences: preferences))
    }
}

extension Cloudflare.Path.User {
    public struct Firewall: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var firewall: Cloudflare.Path.User.Firewall { .init(contract: contract) }
}

extension Cloudflare.Path.User.Firewall {
    public struct AccessRules: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Firewall {
    public var accessRules: Cloudflare.Path.User.Firewall.AccessRules { .init(contract: contract) }
}

extension Cloudflare.Path.User.Firewall.AccessRules {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Firewall.AccessRules {
    public var rules: Cloudflare.Path.User.Firewall.AccessRules.Rules { .init(contract: contract) }
}

extension Cloudflare.Path.User.Firewall.AccessRules.Rules {
    public func list(
        mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
        configurationTarget: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
        configurationValue: String? = nil,
        notes: String? = nil,
        match: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleCollectionResponse {
        try await self.contract.user.firewall.accessRules.rules.list(
            CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.ListQuery(
                mode: mode,
                configurationTarget: configurationTarget,
                configurationValue: configurationValue,
                notes: notes,
                match: match,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        configuration: Cloudflare.FirewallConfiguration,
        mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create.Mode,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse {
        try await self.contract.user.firewall.accessRules.rules.create(CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Create(configuration: configuration, mode: mode, notes: notes))
    }
}

extension Cloudflare.Path.User.Firewall.AccessRules {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let ruleId: String
    }
}

extension Cloudflare.Path.User.Firewall.AccessRules {
    public func rule(_ ruleId: String) -> Cloudflare.Path.User.Firewall.AccessRules.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Cloudflare.Path.User.Firewall.AccessRules.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse { try await self.contract.user.firewall.accessRules.rules.get(ruleId: self.ruleId) }

    public func update(
        mode: CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update.Mode? = nil,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse {
        try await self.contract.user.firewall.accessRules.rules.update(ruleId: self.ruleId, CloudflareContracts44.User.Firewall.AccessRules.Rules.Request.Update(mode: mode, notes: notes))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleIdResponse { try await self.contract.user.firewall.accessRules.rules.delete(ruleId: self.ruleId) }
}

extension Cloudflare.Path.User {
    public struct Invites: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var invites: Cloudflare.Path.User.Invites { .init(contract: contract) }
}

extension Cloudflare.Path.User.Invites {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IamSchemasCollectionInviteResponse { try await self.contract.user.invites.list() }
}

extension Cloudflare.Path.User {
    public struct LoadBalancers: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var loadBalancers: Cloudflare.Path.User.LoadBalancers { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct Monitors: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public var monitors: Cloudflare.Path.User.LoadBalancers.Monitors { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancers.Monitors {
    public func list(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseCollection {
        try await self.contract.user.loadBalancers.monitors.list(CloudflareContracts44.User.LoadBalancers.Monitors.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset))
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
        type: CloudflareContracts44.User.LoadBalancers.Monitors.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.user.loadBalancers.monitors.create(
            CloudflareContracts44.User.LoadBalancers.Monitors.Request.Create(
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

extension Cloudflare.Path.User.LoadBalancers {
    public struct Pools: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public var pools: Cloudflare.Path.User.LoadBalancers.Pools { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancers.Pools {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        monitor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasResponseCollection {
        try await self.contract.user.loadBalancers.pools.list(
            CloudflareContracts44.User.LoadBalancers.Pools.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset, monitor: monitor)
        )
    }

    public func create(
        name: String,
        origins: [Cloudflare.LoadBalancingOrigin],
        checkRegions: [CloudflareContracts44.User.LoadBalancers.Pools.Request.Create.CheckRegions]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts44.User.LoadBalancers.Pools.Request.Create.HealthSources]? = nil,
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
        try await self.contract.user.loadBalancers.pools.create(
            CloudflareContracts44.User.LoadBalancers.Pools.Request.Create(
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
        try await self.contract.user.loadBalancers.pools.update(
            CloudflareContracts44.User.LoadBalancers.Pools.Request.UpdateQuery2(page: page, perPage: perPage, limit: limit, offset: offset),
            CloudflareContracts44.User.LoadBalancers.Pools.Request.UpdateQuery(notificationEmail: notificationEmail)
        )
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public var preview: Cloudflare.Path.User.LoadBalancers.Preview { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public var regions: Cloudflare.Path.User.LoadBalancers.Regions { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancers.Regions {
    public func get(subdivisionCode: String? = nil, countryCode: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection {
        try await self.contract.user.loadBalancers.regions.get(CloudflareContracts44.User.LoadBalancers.Regions.Request.GetQuery(subdivisionCode: subdivisionCode, countryCode: countryCode))
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct Monitor: Sendable {
        package let contract: CloudflareContracts.API
        package let monitorId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public func monitor(_ monitorId: String) -> Cloudflare.Path.User.LoadBalancers.Monitor { .init(contract: contract, monitorId: monitorId) }
}

extension Cloudflare.Path.User.LoadBalancers.Monitor {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle { try await self.contract.user.loadBalancers.monitors.get(monitorId: self.monitorId) }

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
        type: CloudflareContracts44.User.LoadBalancers.Monitors.Request.Replace.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.user.loadBalancers.monitors.replace(
            monitorId: self.monitorId,
            CloudflareContracts44.User.LoadBalancers.Monitors.Request.Replace(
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
        type: CloudflareContracts44.User.LoadBalancers.Monitors.Request.Update.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle {
        try await self.contract.user.loadBalancers.monitors.update(
            monitorId: self.monitorId,
            CloudflareContracts44.User.LoadBalancers.Monitors.Request.Update(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingIdResponse { try await self.contract.user.loadBalancers.monitors.delete(monitorId: self.monitorId) }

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
        type: CloudflareContracts44.User.LoadBalancers.Monitors.Request.Preview.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse {
        try await self.contract.user.loadBalancers.monitors.preview(
            monitorId: self.monitorId,
            CloudflareContracts44.User.LoadBalancers.Monitors.Request.Preview(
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

extension Cloudflare.Path.User.LoadBalancers.Monitor {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let monitorId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers.Monitor {
    public var references: Cloudflare.Path.User.LoadBalancers.Monitor.References { .init(contract: contract, monitorId: monitorId) }
}

extension Cloudflare.Path.User.LoadBalancers.Monitor.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorReferencesResponse {
        try await self.contract.user.loadBalancers.monitors.references.list(monitorId: self.monitorId)
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct Pool: Sendable {
        package let contract: CloudflareContracts.API
        package let poolId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public func pool(_ poolId: String) -> Cloudflare.Path.User.LoadBalancers.Pool { .init(contract: contract, poolId: poolId) }
}

extension Cloudflare.Path.User.LoadBalancers.Pool {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse { try await self.contract.user.loadBalancers.pools.get(poolId: self.poolId) }

    public func replace(
        name: String,
        origins: [Cloudflare.LoadBalancingOrigin],
        checkRegions: [CloudflareContracts44.User.LoadBalancers.Pools.Request.Replace.CheckRegions]? = nil,
        description: String? = nil,
        disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts44.User.LoadBalancers.Pools.Request.Replace.HealthSources]? = nil,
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
        try await self.contract.user.loadBalancers.pools.replace(
            poolId: self.poolId,
            CloudflareContracts44.User.LoadBalancers.Pools.Request.Replace(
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
        checkRegions: [CloudflareContracts44.User.LoadBalancers.Pools.Request.UpdatePoolId.CheckRegions]? = nil,
        description: String? = nil,
        disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enabled: Bool? = nil,
        healthSources: [CloudflareContracts44.User.LoadBalancers.Pools.Request.UpdatePoolId.HealthSources]? = nil,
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
        try await self.contract.user.loadBalancers.pools.update(
            poolId: self.poolId,
            CloudflareContracts44.User.LoadBalancers.Pools.Request.UpdatePoolId(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasIdResponse { try await self.contract.user.loadBalancers.pools.delete(poolId: self.poolId) }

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
        type: CloudflareContracts44.User.LoadBalancers.Pools.Request.Preview.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse {
        try await self.contract.user.loadBalancers.pools.preview(
            poolId: self.poolId,
            CloudflareContracts44.User.LoadBalancers.Pools.Request.Preview(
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

extension Cloudflare.Path.User.LoadBalancers.Pool {
    public struct Health: Sendable {
        package let contract: CloudflareContracts.API
        package let poolId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers.Pool {
    public var health: Cloudflare.Path.User.LoadBalancers.Pool.Health { .init(contract: contract, poolId: poolId) }
}

extension Cloudflare.Path.User.LoadBalancers.Pool.Health {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingHealthDetails { try await self.contract.user.loadBalancers.pools.health.get(poolId: self.poolId) }
}
