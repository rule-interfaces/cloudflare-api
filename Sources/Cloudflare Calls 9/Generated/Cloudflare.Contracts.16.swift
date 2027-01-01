public import Cloudflare_Calls_1
public import Cloudflare_Contracts_45
public import Cloudflare_Contracts_46
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public var auditLog: Cloudflare.Path.Scope.SecurityCenter.Issue.AuditLog { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, issueId: issueId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.securityCenter.insights.auditLog.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            issueId: self.issueId,
            CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdIssueIdQuery(
                perPage: perPage,
                cursor: cursor,
                fieldChanged: fieldChanged,
                changedBy: changedBy,
                since: since,
                before: before,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public struct Classification: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public var classification: Cloudflare.Path.Scope.SecurityCenter.Issue.Classification {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, issueId: issueId)
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue.Classification {
    public func update(
        classification: CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil,
        rationale: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.securityCenter.insights.classification.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            issueId: self.issueId,
            CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update(classification: classification, rationale: rationale)
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public struct Dismiss: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue {
    public var dismiss: Cloudflare.Path.Scope.SecurityCenter.Issue.Dismiss { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, issueId: issueId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Issue.Dismiss {
    public func replace(dismiss: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.securityCenter.insights.dismiss.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            issueId: self.issueId,
            CloudflareContracts46.SecurityCenter.Insights.Dismiss.Request.Replace(dismiss: dismiss)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Stream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var stream: Cloudflare.Path.Scope.Stream { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Stream {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Stream {
    public var usage: Cloudflare.Path.Scope.Stream.Usage { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Stream.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts46.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.stream.usage.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.Stream.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var tags: Cloudflare.Path.Scope.Tags { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Tags {
    public func get(
        resourceId: String,
        resourceType: CloudflareContracts46.Tags.Request.GetQuery.ResourceType,
        workerId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.tags.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId)
        ).body
    }

    public func replace(
        _ headers: CloudflareContracts46.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestAccountLevel
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.tags.replace(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, headers, request).body
    }

    public func delete(
        resourceId: String,
        resourceType: CloudflareContracts46.Tags.Request.DeleteQuery.ResourceType,
        workerId: String? = nil,
        ifMatch: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.tags.delete(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.Tags.Request.DeleteQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId),
            CloudflareContracts46.Tags.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply(
        resourceId: String,
        resourceType: CloudflareContracts46.Tags.Request.GetQuery.ResourceType,
        workerId: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts46.Tags.Reply.GetHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.tags.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, workerId: workerId)
        )
    }

    public func replaceReply(
        _ headers: CloudflareContracts46.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestAccountLevel
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts46.Tags.Reply.ReplaceHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.tags.replace(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, headers, request)
    }
}

extension Cloudflare.Path.Scope {
    public struct WaitingRooms: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var waitingRooms: Cloudflare.Path.Scope.WaitingRooms { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.WaitingRooms {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection {
        try await self.contract.waitingRooms.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.WaitingRooms.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct CustomCsr: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let customCsrId: String
    }
}

extension Cloudflare.Path.Scope {
    public func customCsr(_ customCsrId: String) -> Cloudflare.Path.Scope.CustomCsr {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, customCsrId: customCsrId)
    }
}

extension Cloudflare.Path.Scope.CustomCsr {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2 {
        try await self.contract.customCsrs.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, customCsrId: self.customCsrId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly {
        try await self.contract.customCsrs.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, customCsrId: self.customCsrId)
    }
}

extension Cloudflare.Path.Scope {
    public struct CustomPage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Scope {
    public func customPage(_ identifier: String) -> Cloudflare.Path.Scope.CustomPage {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, identifier: identifier)
    }
}

extension Cloudflare.Path.Scope.CustomPage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult {
        try await self.contract.customPages.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, identifier: self.identifier)
    }

    public func replace(
        state: CloudflareContracts45.CustomPages.Request.Replace.State,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
    ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult {
        try await self.contract.customPages.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            identifier: self.identifier,
            CloudflareContracts45.CustomPages.Request.Replace(state: state, url: url)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct LoadBalancer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let loadBalancerId: String
    }
}

extension Cloudflare.Path.Scope {
    public func loadBalancer(_ loadBalancerId: String) -> Cloudflare.Path.Scope.LoadBalancer {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, loadBalancerId: loadBalancerId)
    }
}

extension Cloudflare.Path.Scope.LoadBalancer {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.loadBalancers.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, loadBalancerId: self.loadBalancerId)
    }

    public func replace(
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
        rules: [CloudflareContracts45.LoadBalancers.Request.Replace.Rules]? = nil,
        sessionAffinity: CloudflareContracts45.LoadBalancers.Request.Replace.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts45.LoadBalancers.Request.Replace.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.loadBalancers.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts45.LoadBalancers.Request.Replace(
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

    public func update(
        adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
        countryPools: [String: [String]]? = nil,
        defaultPools: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        fallbackPool: String? = nil,
        locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
        name: String? = nil,
        networks: [String]? = nil,
        poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
        popPools: [String: [String]]? = nil,
        proxied: Bool? = nil,
        randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
        regionPools: [String: [String]]? = nil,
        rules: [CloudflareContracts45.LoadBalancers.Request.Update.Rules]? = nil,
        sessionAffinity: CloudflareContracts45.LoadBalancers.Request.Update.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts45.LoadBalancers.Request.Update.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.loadBalancers.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts45.LoadBalancers.Request.Update(
                adaptiveRouting: adaptiveRouting,
                countryPools: countryPools,
                defaultPools: defaultPools,
                description: description,
                enabled: enabled,
                fallbackPool: fallbackPool,
                locationStrategy: locationStrategy,
                name: name,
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasIdResponse {
        try await self.contract.loadBalancers.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, loadBalancerId: self.loadBalancerId)
    }
}

extension Cloudflare.Path.Scope {
    public struct Ruleset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Scope {
    public func ruleset(_ rulesetId: String) -> Cloudflare.Path.Scope.Ruleset { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Scope.Ruleset {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Reply.Get {
        try await self.contract.rulesets.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, rulesetId: self.rulesetId)
    }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        kind: CloudflareContracts45.Rulesets.Request.Replace.Kind? = nil,
        phase: CloudflareContracts45.Rulesets.Request.Replace.Phase? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Reply.Replace {
        try await self.contract.rulesets.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            CloudflareContracts45.Rulesets.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts45.Rulesets.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, kind: kind, phase: phase, rules: rules)
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.rulesets.delete(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            CloudflareContracts45.Rulesets.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public var rules: Cloudflare.Path.Scope.Ruleset.Rules { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Scope.Ruleset.Rules {
    public func create(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts45.Rulesets.Rules.Request.Create.Position? = nil,
        action: CloudflareContracts45.Rulesets.Rules.Request.Create.Action? = nil,
        actionParameters: CloudflareContracts45.Rulesets.Rules.Request.Create.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Rules.Reply.Create {
        try await self.contract.rulesets.rules.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            CloudflareContracts45.Rulesets.Rules.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts45.Rulesets.Rules.Request.Create(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public var versions: Cloudflare.Path.Scope.Ruleset.Versions { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Scope.Ruleset.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Versions.Reply.List {
        try await self.contract.rulesets.versions.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, rulesetId: self.rulesetId)
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Scope.Ruleset.Rule {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId, ruleId: ruleId)
    }
}

extension Cloudflare.Path.Scope.Ruleset.Rule {
    public func update(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts45.Rulesets.Rules.Request.Update.Position? = nil,
        action: CloudflareContracts45.Rulesets.Rules.Request.Update.Action? = nil,
        actionParameters: CloudflareContracts45.Rulesets.Rules.Request.Update.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Rules.Reply.Update {
        try await self.contract.rulesets.rules.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts45.Rulesets.Rules.Request.UpdateQuery(dryRun: dryRun),
            CloudflareContracts45.Rulesets.Rules.Request.Update(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Rules.Reply.Delete {
        try await self.contract.rulesets.rules.delete(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts45.Rulesets.Rules.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Scope.Ruleset {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Scope.Ruleset.RulesetVersion {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Versions.Reply.Get {
        try await self.contract.rulesets.versions.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, rulesetId: self.rulesetId, rulesetVersion: self.rulesetVersion)
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.rulesets.versions.delete(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetId: self.rulesetId,
            rulesetVersion: self.rulesetVersion,
            CloudflareContracts45.Rulesets.Versions.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion {
    public struct ByTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Scope.Ruleset.RulesetVersion {
    public var byTag: Cloudflare.Path.Scope.Ruleset.RulesetVersion.ByTag {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetId: rulesetId, rulesetVersion: rulesetVersion)
    }
}
