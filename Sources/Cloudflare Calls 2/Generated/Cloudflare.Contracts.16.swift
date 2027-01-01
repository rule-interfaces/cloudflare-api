public import Cloudflare_Calls_1
public import Cloudflare_Contracts_11
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339
public import JSON

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var datasets: Cloudflare.Path.Account.AiGateway.Gateway.Datasets { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Datasets {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        name: String? = nil,
        enable: Bool? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.datasets.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.ListQuery(page: page, perPage: perPage, name: name, enable: enable, search: search)
        )
    }

    public func create(enable: Bool, filters: [Cloudflare.Filters], name: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply {
        try await self.contract.accounts.aiGateway.gateways.datasets.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Create(enable: enable, filters: filters, name: name)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Evaluations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var evaluations: Cloudflare.Path.Account.AiGateway.Gateway.Evaluations { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Evaluations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        name: String? = nil,
        processed: Bool? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.evaluations.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.ListQuery(page: page, perPage: perPage, name: name, processed: processed, search: search)
        )
    }

    public func create(datasetIds: [String], evaluationTypeIds: [String], name: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply {
        try await self.contract.accounts.aiGateway.gateways.evaluations.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Evaluations.Request.Create(datasetIds: datasetIds, evaluationTypeIds: evaluationTypeIds, name: name)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var logs: Cloudflare.Path.Account.AiGateway.Gateway.Logs { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Logs {
    public func list(
        search: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderBy? = nil,
        orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.OrderByDirection? = nil,
        filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Filters]? = nil,
        metaInfo: Bool? = nil,
        direction: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Direction? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minCost: Double? = nil,
        maxCost: Double? = nil,
        minTokensIn: Int64? = nil,
        maxTokensIn: Int64? = nil,
        minTokensOut: Int64? = nil,
        maxTokensOut: Int64? = nil,
        minTotalTokens: Int64? = nil,
        maxTotalTokens: Int64? = nil,
        minDuration: Double? = nil,
        maxDuration: Double? = nil,
        feedback: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery.Feedback? = nil,
        success: Bool? = nil,
        cached: Bool? = nil,
        model: String? = nil,
        modelType: String? = nil,
        provider: String? = nil,
        requestContentType: String? = nil,
        responseContentType: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.logs.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.ListQuery(
                search: search,
                page: page,
                perPage: perPage,
                orderBy: orderBy,
                orderByDirection: orderByDirection,
                filters: filters,
                metaInfo: metaInfo,
                direction: direction,
                startDate: startDate,
                endDate: endDate,
                minCost: minCost,
                maxCost: maxCost,
                minTokensIn: minTokensIn,
                maxTokensIn: maxTokensIn,
                minTokensOut: minTokensOut,
                maxTokensOut: maxTokensOut,
                minTotalTokens: minTotalTokens,
                maxTotalTokens: maxTotalTokens,
                minDuration: minDuration,
                maxDuration: maxDuration,
                feedback: feedback,
                success: success,
                cached: cached,
                model: model,
                modelType: modelType,
                provider: provider,
                requestContentType: requestContentType,
                responseContentType: responseContentType
            )
        )
    }

    public func delete(
        orderBy: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderBy? = nil,
        orderByDirection: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.OrderByDirection? = nil,
        filters: [CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery.Filters]? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply {
        try await self.contract.accounts.aiGateway.gateways.logs.delete(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.DeleteQuery(orderBy: orderBy, orderByDirection: orderByDirection, filters: filters, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct ModelAliases: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var modelAliases: Cloudflare.Path.Account.AiGateway.Gateway.ModelAliases { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.ModelAliases {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.modelAliases.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(models: [Cloudflare.Models], name: String, routing: Cloudflare.Routing? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply {
        try await self.contract.accounts.aiGateway.gateways.modelAliases.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Create(models: models, name: name, routing: routing)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var policies: Cloudflare.Path.Account.AiGateway.Gateway.Policies { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policies {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigListPoliciesReply {
        try await self.contract.accounts.aiGateway.gateways.policies.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        action: Cloudflare.Action,
        actor: String,
        condition: String,
        name: String,
        resource: Cloudflare.Resource4,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policies.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Request.Create(action: action, actor: actor, condition: condition, name: name, resource: resource, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policies {
    public struct Simulate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policies {
    public var simulate: Cloudflare.Path.Account.AiGateway.Gateway.Policies.Simulate { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Policies.Simulate {
    public func create(
        identity: CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create.Identity,
        model: String,
        provider: String,
        draftIds: [String]? = nil,
        spent: [String: Double]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Reply.Create {
        try await self.contract.accounts.aiGateway.gateways.policies.simulate.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Policies.Simulate.Request.Create(identity: identity, model: model, provider: provider, draftIds: draftIds, spent: spent)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct PolicyDrafts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var policyDrafts: Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigListPoliciesReply {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        action: Cloudflare.Action,
        actor: String,
        condition: String,
        name: String,
        resource: Cloudflare.Resource4,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreatePolicyReply {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Request.Create(action: action, actor: actor, condition: condition, name: name, resource: resource, enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Reply.DeleteAccountIdGatewayId {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.delete(accountId: self.accountId, gatewayId: self.gatewayId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts {
    public struct Commit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts {
    public var commit: Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts.Commit { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.PolicyDrafts.Commit {
    public func create(ids: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Reply.Create {
        try await self.contract.accounts.aiGateway.gateways.policyDrafts.commit.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.PolicyDrafts.Commit.Request.Create(ids: ids)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct ProviderConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var providerConfigs: Cloudflare.Path.Account.AiGateway.Gateway.ProviderConfigs { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.ProviderConfigs {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(_ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply {
        try await self.contract.accounts.aiGateway.gateways.providerConfigs.create(accountId: self.accountId, gatewayId: self.gatewayId, request)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var routes: Cloudflare.Path.Account.AiGateway.Gateway.Routes { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Routes {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Reply.GetAccountIdGatewayIdQuery {
        try await self.contract.accounts.aiGateway.gateways.routes.get(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.GetAccountIdGatewayIdQuery(page: page, perPage: perPage)
        )
    }

    public func create(elements: [Cloudflare.Elements2], name: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPostGatewayDynamicRouteReply {
        try await self.contract.accounts.aiGateway.gateways.routes.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Routes.Request.Create(elements: elements, name: name)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Url: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var url: Cloudflare.Path.Account.AiGateway.Gateway.Url { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func hostname(_ hostname: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Hostname { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, hostname: hostname) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigFetchCustomDomainReply {
        try await self.contract.accounts.aiGateway.gateways.customDomains.get(accountId: self.accountId, gatewayId: self.gatewayId, hostname: self.hostname)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigFetchCustomDomainReply {
        try await self.contract.accounts.aiGateway.gateways.customDomains.delete(accountId: self.accountId, gatewayId: self.gatewayId, hostname: self.hostname)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func dataset(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Dataset { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Dataset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply {
        try await self.contract.accounts.aiGateway.gateways.datasets.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func replace(enable: Bool, filters: [Cloudflare.Filters], name: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply {
        try await self.contract.accounts.aiGateway.gateways.datasets.replace(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Datasets.Request.Replace(enable: enable, filters: filters, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateDatasetReply {
        try await self.contract.accounts.aiGateway.gateways.datasets.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Evaluation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func evaluation(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Evaluation { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Evaluation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply {
        try await self.contract.accounts.aiGateway.gateways.evaluations.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateEvaluationsReply {
        try await self.contract.accounts.aiGateway.gateways.evaluations.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct Log: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func log(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.Log { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.Reply.Get {
        try await self.contract.accounts.aiGateway.gateways.logs.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func update(
        feedback: Double? = nil,
        metadata: [String: CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update.Metadata]? = nil,
        score: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply {
        try await self.contract.accounts.aiGateway.gateways.logs.update(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Logs.RequestValues.Update(feedback: feedback, metadata: metadata, score: score)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log {
    public struct Request: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log {
    public var request: Cloudflare.Path.Account.AiGateway.Gateway.Log.Request { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log.Request {
    public func get() async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.aiGateway.gateways.logs.request.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log {
    public struct Response: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log {
    public var response: Cloudflare.Path.Account.AiGateway.Gateway.Log.Response { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.Log.Response {
    public func get() async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.aiGateway.gateways.logs.response.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct ModelAliase: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func modelAliase(_ id: String) -> Cloudflare.Path.Account.AiGateway.Gateway.ModelAliase { .init(contract: contract, accountId: accountId, gatewayId: gatewayId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.ModelAliase {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply {
        try await self.contract.accounts.aiGateway.gateways.modelAliases.get(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }

    public func replace(models: [Cloudflare.Models], name: String, routing: Cloudflare.Routing? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply {
        try await self.contract.accounts.aiGateway.gateways.modelAliases.replace(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.Gateways.ModelAliases.Request.Replace(models: models, name: name, routing: routing)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateModelAliasReply {
        try await self.contract.accounts.aiGateway.gateways.modelAliases.delete(accountId: self.accountId, gatewayId: self.gatewayId, id: self.id)
    }
}
