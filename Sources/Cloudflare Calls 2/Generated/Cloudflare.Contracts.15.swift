public import Cloudflare_Calls_1
public import Cloudflare_Contracts_11
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct SpendingLimit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var spendingLimit: Cloudflare.Path.Account.AiGateway.Billing.SpendingLimit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.SpendingLimit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetSpendingLimitResponse {
        try await self.contract.accounts.aiGateway.billing.spendingLimit.get(accountId: self.accountId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        amount: Int64,
        duration: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Duration,
        strategy: CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create.Strategy
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingSetSpendingLimitResponse {
        try await self.contract.accounts.aiGateway.billing.spendingLimit.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Billing.SpendingLimit.Request.Create(amount: amount, duration: duration, strategy: strategy)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingDeleteSpendingLimitResponse {
        try await self.contract.accounts.aiGateway.billing.spendingLimit.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct Topup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var topup: Cloudflare.Path.Account.AiGateway.Billing.Topup { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public func create(amount: Int64, paymentMethodId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingCreateTopupResponse {
        try await self.contract.accounts.aiGateway.billing.topup.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Request.Create(amount: amount, paymentMethodId: paymentMethodId)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public var config: Cloudflare.Path.Account.AiGateway.Billing.Topup.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup.Config {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupConfigResponse {
        try await self.contract.accounts.aiGateway.billing.topup.config.get(accountId: self.accountId)
    }

    public func create(_ request: CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Config.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingSetTopupConfigResponse {
        try await self.contract.accounts.aiGateway.billing.topup.config.create(accountId: self.accountId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingDeleteTopupConfigResponse {
        try await self.contract.accounts.aiGateway.billing.topup.config.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public struct Eligibility: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public var eligibility: Cloudflare.Path.Account.AiGateway.Billing.Topup.Eligibility { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup.Eligibility {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupEligibilityV2Response {
        try await self.contract.accounts.aiGateway.billing.topup.eligibility.get(accountId: self.accountId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        contractVersion: Int64? = nil,
        paymentMethods: [CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create.PaymentMethods]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupEligibilityResponse {
        try await self.contract.accounts.aiGateway.billing.topup.eligibility.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Eligibility.Request.Create(contractVersion: contractVersion, paymentMethods: paymentMethods)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public struct Limits: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public var limits: Cloudflare.Path.Account.AiGateway.Billing.Topup.Limits { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup.Limits {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetTopupLimitsResponse {
        try await self.contract.accounts.aiGateway.billing.topup.limits.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup {
    public var status: Cloudflare.Path.Account.AiGateway.Billing.Topup.Status { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.Topup.Status {
    public func create(paymentIntentId: String) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingTopupStatusResponse {
        try await self.contract.accounts.aiGateway.billing.topup.status.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Billing.Topup.Status.Request.Create(paymentIntentId: paymentIntentId)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct UsageHistory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var usageHistory: Cloudflare.Path.Account.AiGateway.Billing.UsageHistory { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.UsageHistory {
    public func get(
        valueGroupingWindow: CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery.ValueGroupingWindow,
        startTime: Double? = nil,
        endTime: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetUsageHistoryResponse {
        try await self.contract.accounts.aiGateway.billing.usageHistory.get(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Billing.UsageHistory.Request.GetQuery(valueGroupingWindow: valueGroupingWindow, startTime: startTime, endTime: endTime)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct CustomProviders: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public var customProviders: Cloudflare.Path.Account.AiGateway.CustomProviders { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        beta: Bool? = nil,
        enable: Bool? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.CustomProviders.Reply.List {
        try await self.contract.accounts.aiGateway.customProviders.list(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.ListQuery(page: page, perPage: perPage, beta: beta, enable: enable, search: search)
        )
    }

    public func create(
        baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        name: String,
        slug: String,
        beta: Bool? = nil,
        curlExample: String? = nil,
        description: String? = nil,
        enable: Bool? = nil,
        headers: String? = nil,
        jsExample: String? = nil,
        link: String? = nil,
        position: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply {
        try await self.contract.accounts.aiGateway.customProviders.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Create(
                baseUrl: baseUrl,
                name: name,
                slug: slug,
                beta: beta,
                curlExample: curlExample,
                description: description,
                enable: enable,
                headers: headers,
                jsExample: jsExample,
                link: link,
                position: position
            )
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders {
    public struct Costs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders {
    public var costs: Cloudflare.Path.Account.AiGateway.CustomProviders.Costs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders.Costs {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        enable: Bool? = nil,
        accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery.ModelRule? = nil,
        costType: String? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Reply.List {
        try await self.contract.accounts.aiGateway.customProviders.costs.list(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.ListQuery(
                page: page,
                perPage: perPage,
                enable: enable,
                accountProviderId: accountProviderId,
                modelRule: modelRule,
                costType: costType,
                search: search
            )
        )
    }

    public func create(
        accountProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        model: String,
        costIn: Double? = nil,
        costOut: Double? = nil,
        costType: String? = nil,
        enable: Bool? = nil,
        modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create.ModelRule? = nil,
        tokenPricing: Cloudflare.TokenPricing? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply {
        try await self.contract.accounts.aiGateway.customProviders.costs.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Create(
                accountProviderId: accountProviderId,
                model: model,
                costIn: costIn,
                costOut: costOut,
                costType: costType,
                enable: enable,
                modelRule: modelRule,
                tokenPricing: tokenPricing
            )
        )
    }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders {
    public struct Cost: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders {
    public func cost(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.AiGateway.CustomProviders.Cost { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.CustomProviders.Cost {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply {
        try await self.contract.accounts.aiGateway.customProviders.costs.get(accountId: self.accountId, id: self.id)
    }

    public func update(
        costIn: Double? = nil,
        costOut: Double? = nil,
        costType: String? = nil,
        enable: Bool? = nil,
        model: String? = nil,
        modelRule: CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update.ModelRule? = nil,
        tokenPricing: Cloudflare.TokenPricing? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply {
        try await self.contract.accounts.aiGateway.customProviders.costs.update(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Costs.Request.Update(
                costIn: costIn,
                costOut: costOut,
                costType: costType,
                enable: enable,
                model: model,
                modelRule: modelRule,
                tokenPricing: tokenPricing
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderCostReply {
        try await self.contract.accounts.aiGateway.customProviders.costs.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct EvaluationTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public var evaluationTypes: Cloudflare.Path.Account.AiGateway.EvaluationTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.EvaluationTypes {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: String? = nil,
        orderByDirection: CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery.OrderByDirection? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Reply.List {
        try await self.contract.accounts.aiGateway.evaluationTypes.list(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.EvaluationTypes.Request.ListQuery(page: page, perPage: perPage, orderBy: orderBy, orderByDirection: orderByDirection)
        )
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct Gateways: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public var gateways: Cloudflare.Path.Account.AiGateway.Gateways { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateways {
    public func list(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.list(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Request.ListQuery(page: page, perPage: perPage, search: search)
        )
    }

    public func create(
        cacheInvalidateOnUpdate: Bool,
        collectLogs: Bool,
        id: String,
        authentication: Bool? = nil,
        byokOnly: Bool? = nil,
        cacheTtl: Int64? = nil,
        dlp: Cloudflare.Dlp? = nil,
        guardrails: Cloudflare.Guardrails? = nil,
        logClassification: Bool? = nil,
        logManagement: Int64? = nil,
        logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.LogManagementStrategy? = nil,
        logpush: Bool? = nil,
        logpushPublicKey: String? = nil,
        multiproviderEnabled: Bool? = nil,
        otel: [Cloudflare.Otel]? = nil,
        rateLimitingInterval: Int64? = nil,
        rateLimitingLimit: Int64? = nil,
        rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RateLimitingTechnique? = nil,
        retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.RetryBackoff? = nil,
        retryDelay: Int64? = nil,
        retryMaxAttempts: Int64? = nil,
        spendLimits: Cloudflare.SpendLimits? = nil,
        storeId: String? = nil,
        stripe: Cloudflare.Stripe? = nil,
        workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create.WorkersAiBillingMode? = nil,
        zdr: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply {
        try await self.contract.accounts.aiGateway.gateways.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Create(
                cacheInvalidateOnUpdate: cacheInvalidateOnUpdate,
                collectLogs: collectLogs,
                id: id,
                authentication: authentication,
                byokOnly: byokOnly,
                cacheTtl: cacheTtl,
                dlp: dlp,
                guardrails: guardrails,
                logClassification: logClassification,
                logManagement: logManagement,
                logManagementStrategy: logManagementStrategy,
                logpush: logpush,
                logpushPublicKey: logpushPublicKey,
                multiproviderEnabled: multiproviderEnabled,
                otel: otel,
                rateLimitingInterval: rateLimitingInterval,
                rateLimitingLimit: rateLimitingLimit,
                rateLimitingTechnique: rateLimitingTechnique,
                retryBackoff: retryBackoff,
                retryDelay: retryDelay,
                retryMaxAttempts: retryMaxAttempts,
                spendLimits: spendLimits,
                storeId: storeId,
                stripe: stripe,
                workersAiBillingMode: workersAiBillingMode,
                zdr: zdr
            )
        )
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct LoggingState: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public var loggingState: Cloudflare.Path.Account.AiGateway.LoggingState { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.LoggingState {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigGetLoggingStateReply { try await self.contract.accounts.aiGateway.loggingState.get(accountId: self.accountId) }

    public func update() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigGetLoggingStateReply { try await self.contract.accounts.aiGateway.loggingState.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct CustomProvider: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public func customProvider(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.AiGateway.CustomProvider { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.AiGateway.CustomProvider {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply {
        try await self.contract.accounts.aiGateway.customProviders.get(accountId: self.accountId, id: self.id)
    }

    public func update(
        baseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        beta: Bool? = nil,
        curlExample: String? = nil,
        description: String? = nil,
        enable: Bool? = nil,
        headers: String? = nil,
        jsExample: String? = nil,
        link: String? = nil,
        logo: String? = nil,
        name: String? = nil,
        position: Int64? = nil,
        slug: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply {
        try await self.contract.accounts.aiGateway.customProviders.update(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts11.Accounts.AiGateway.CustomProviders.Request.Update(
                baseUrl: baseUrl,
                beta: beta,
                curlExample: curlExample,
                description: description,
                enable: enable,
                headers: headers,
                jsExample: jsExample,
                link: link,
                logo: logo,
                name: name,
                position: position,
                slug: slug
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateAccountProviderReply {
        try await self.contract.accounts.aiGateway.customProviders.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct Gateway: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public func gateway(_ gatewayId: String) -> Cloudflare.Path.Account.AiGateway.Gateway { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply {
        try await self.contract.accounts.aiGateway.gateways.get(accountId: self.accountId, gatewayId: self.gatewayId)
    }

    public func replace(
        cacheInvalidateOnUpdate: Bool,
        collectLogs: Bool,
        authentication: Bool? = nil,
        byokOnly: Bool? = nil,
        cacheTtl: Int64? = nil,
        dlp: Cloudflare.Dlp? = nil,
        guardrails: Cloudflare.Guardrails? = nil,
        logClassification: Bool? = nil,
        logManagement: Int64? = nil,
        logManagementStrategy: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.LogManagementStrategy? = nil,
        logpush: Bool? = nil,
        logpushPublicKey: String? = nil,
        multiproviderEnabled: Bool? = nil,
        otel: [Cloudflare.Otel]? = nil,
        rateLimitingInterval: Int64? = nil,
        rateLimitingLimit: Int64? = nil,
        rateLimitingTechnique: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RateLimitingTechnique? = nil,
        retryBackoff: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.RetryBackoff? = nil,
        retryDelay: Int64? = nil,
        retryMaxAttempts: Int64? = nil,
        spendLimits: Cloudflare.SpendLimits? = nil,
        storeId: String? = nil,
        stripe: Cloudflare.Stripe? = nil,
        workersAiBillingMode: CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace.WorkersAiBillingMode? = nil,
        zdr: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply {
        try await self.contract.accounts.aiGateway.gateways.replace(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.Request.Replace(
                cacheInvalidateOnUpdate: cacheInvalidateOnUpdate,
                collectLogs: collectLogs,
                authentication: authentication,
                byokOnly: byokOnly,
                cacheTtl: cacheTtl,
                dlp: dlp,
                guardrails: guardrails,
                logClassification: logClassification,
                logManagement: logManagement,
                logManagementStrategy: logManagementStrategy,
                logpush: logpush,
                logpushPublicKey: logpushPublicKey,
                multiproviderEnabled: multiproviderEnabled,
                otel: otel,
                rateLimitingInterval: rateLimitingInterval,
                rateLimitingLimit: rateLimitingLimit,
                rateLimitingTechnique: rateLimitingTechnique,
                retryBackoff: retryBackoff,
                retryDelay: retryDelay,
                retryMaxAttempts: retryMaxAttempts,
                spendLimits: spendLimits,
                storeId: storeId,
                stripe: stripe,
                workersAiBillingMode: workersAiBillingMode,
                zdr: zdr
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateGatewayReply {
        try await self.contract.accounts.aiGateway.gateways.delete(accountId: self.accountId, gatewayId: self.gatewayId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public struct CustomDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let gatewayId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Gateway {
    public var customDomains: Cloudflare.Path.Account.AiGateway.Gateway.CustomDomains { .init(contract: contract, accountId: accountId, gatewayId: gatewayId) }
}

extension Cloudflare.Path.Account.AiGateway.Gateway.CustomDomains {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery.Status? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.List {
        try await self.contract.accounts.aiGateway.gateways.customDomains.list(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.ListQuery(page: page, perPage: perPage, status: status, search: search)
        )
    }

    public func create(
        domain: String,
        zoneId: String,
        minTls: CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create.MinTLS? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Reply.Create {
        try await self.contract.accounts.aiGateway.gateways.customDomains.create(
            accountId: self.accountId,
            gatewayId: self.gatewayId,
            CloudflareContracts11.Accounts.AiGateway.Gateways.CustomDomains.Request.Create(domain: domain, zoneId: zoneId, minTls: minTls)
        )
    }
}
