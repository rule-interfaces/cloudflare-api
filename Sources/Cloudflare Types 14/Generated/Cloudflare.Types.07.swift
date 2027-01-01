public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarRegistrationContactsResult
        public let success: Cloudflare.RegistrarRegistrationContactsResponseSingle.Success

        @inline(never)
        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarRegistrationContactsResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarRegistrationContactsResult,
            success: Cloudflare.RegistrarRegistrationContactsResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsResponseSingle.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.RegistrarRegistrationContactsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsReportSingleResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.ReportsReportSingleResponse.Success
        public var errors: [Cloudflare.ReportsError]?
        public var messages: [Cloudflare.ReportsMessage]?
        public var result: Cloudflare.ReportsGetReportResponse?

        public init(errors: [Cloudflare.ReportsError]? = nil, messages: [Cloudflare.ReportsMessage]? = nil, result: Cloudflare.ReportsGetReportResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: Cloudflare.ReportsReportSingleResponse.Success,
            errors: [Cloudflare.ReportsError]?,
            messages: [Cloudflare.ReportsMessage]?,
            result: Cloudflare.ReportsGetReportResponse?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension Cloudflare.ReportsReportSingleResponse.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.ReportsReportSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum RulesetsRequestRule: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsBlockRule(Cloudflare.RulesetsBlockRule)
        indirect case rulesetsChallengeRule(Cloudflare.RulesetsChallengeRule)
        indirect case rulesetsCompressResponseRule(Cloudflare.RulesetsCompressResponseRule)
        indirect case rulesetsDdoSDynamicRule(Cloudflare.RulesetsDDoSDynamicRule)
        indirect case rulesetsExecuteRule(Cloudflare.RulesetsExecuteRule)
        indirect case rulesetsForceConnectionCloseRule(Cloudflare.RulesetsForceConnectionCloseRule)
        indirect case rulesetsJsChallengeRule(Cloudflare.RulesetsJsChallengeRule)
        indirect case rulesetsLogRule(Cloudflare.RulesetsLogRule)
        indirect case rulesetsLogCustomFieldRule(Cloudflare.RulesetsLogCustomFieldRule)
        indirect case rulesetsManagedChallengeRule(Cloudflare.RulesetsManagedChallengeRule)
        indirect case rulesetsRedirectRule(Cloudflare.RulesetsRedirectRule)
        indirect case rulesetsRewriteRule(Cloudflare.RulesetsRewriteRule)
        indirect case rulesetsRouteRule(Cloudflare.RulesetsRouteRule)
        indirect case rulesetsScoreRule(Cloudflare.RulesetsScoreRule)
        indirect case rulesetsServeErrorRule(Cloudflare.RulesetsServeErrorRule)
        indirect case rulesetsSetCacheControlRule(Cloudflare.RulesetsSetCacheControlRule)
        indirect case rulesetsSetCacheSettingsRule(Cloudflare.RulesetsSetCacheSettingsRule)
        indirect case rulesetsSetCacheTagsRule(Cloudflare.RulesetsSetCacheTagsRule)
        indirect case rulesetsSetConfigRule(Cloudflare.RulesetsSetConfigRule)
        indirect case rulesetsSkipRule(Cloudflare.RulesetsSkipRule)
        indirect case rulesetsTransformResponseHtmlRule(Cloudflare.RulesetsTransformResponseHTMLRule)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsRequestRule {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("block") { return .rulesetsBlockRule(try Cloudflare.RulesetsBlockRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("challenge") { return .rulesetsChallengeRule(try Cloudflare.RulesetsChallengeRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("compress_response") { return .rulesetsCompressResponseRule(try Cloudflare.RulesetsCompressResponseRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("ddos_dynamic") { return .rulesetsDdoSDynamicRule(try Cloudflare.RulesetsDDoSDynamicRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("execute") { return .rulesetsExecuteRule(try Cloudflare.RulesetsExecuteRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("force_connection_close") {
                    return .rulesetsForceConnectionCloseRule(try Cloudflare.RulesetsForceConnectionCloseRule.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("js_challenge") { return .rulesetsJsChallengeRule(try Cloudflare.RulesetsJsChallengeRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("log") { return .rulesetsLogRule(try Cloudflare.RulesetsLogRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("log_custom_field") { return .rulesetsLogCustomFieldRule(try Cloudflare.RulesetsLogCustomFieldRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("managed_challenge") { return .rulesetsManagedChallengeRule(try Cloudflare.RulesetsManagedChallengeRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("redirect") { return .rulesetsRedirectRule(try Cloudflare.RulesetsRedirectRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("rewrite") { return .rulesetsRewriteRule(try Cloudflare.RulesetsRewriteRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("route") { return .rulesetsRouteRule(try Cloudflare.RulesetsRouteRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("score") { return .rulesetsScoreRule(try Cloudflare.RulesetsScoreRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("serve_error") { return .rulesetsServeErrorRule(try Cloudflare.RulesetsServeErrorRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("set_cache_control") { return .rulesetsSetCacheControlRule(try Cloudflare.RulesetsSetCacheControlRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("set_cache_settings") { return .rulesetsSetCacheSettingsRule(try Cloudflare.RulesetsSetCacheSettingsRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("set_cache_tags") { return .rulesetsSetCacheTagsRule(try Cloudflare.RulesetsSetCacheTagsRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("set_config") { return .rulesetsSetConfigRule(try Cloudflare.RulesetsSetConfigRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("skip") { return .rulesetsSkipRule(try Cloudflare.RulesetsSkipRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("transform_response_html") {
                    return .rulesetsTransformResponseHtmlRule(try Cloudflare.RulesetsTransformResponseHTMLRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsBlockRule(let value): try Cloudflare.RulesetsBlockRule.coder.json(value)
                case .rulesetsChallengeRule(let value): try Cloudflare.RulesetsChallengeRule.coder.json(value)
                case .rulesetsCompressResponseRule(let value): try Cloudflare.RulesetsCompressResponseRule.coder.json(value)
                case .rulesetsDdoSDynamicRule(let value): try Cloudflare.RulesetsDDoSDynamicRule.coder.json(value)
                case .rulesetsExecuteRule(let value): try Cloudflare.RulesetsExecuteRule.coder.json(value)
                case .rulesetsForceConnectionCloseRule(let value): try Cloudflare.RulesetsForceConnectionCloseRule.coder.json(value)
                case .rulesetsJsChallengeRule(let value): try Cloudflare.RulesetsJsChallengeRule.coder.json(value)
                case .rulesetsLogRule(let value): try Cloudflare.RulesetsLogRule.coder.json(value)
                case .rulesetsLogCustomFieldRule(let value): try Cloudflare.RulesetsLogCustomFieldRule.coder.json(value)
                case .rulesetsManagedChallengeRule(let value): try Cloudflare.RulesetsManagedChallengeRule.coder.json(value)
                case .rulesetsRedirectRule(let value): try Cloudflare.RulesetsRedirectRule.coder.json(value)
                case .rulesetsRewriteRule(let value): try Cloudflare.RulesetsRewriteRule.coder.json(value)
                case .rulesetsRouteRule(let value): try Cloudflare.RulesetsRouteRule.coder.json(value)
                case .rulesetsScoreRule(let value): try Cloudflare.RulesetsScoreRule.coder.json(value)
                case .rulesetsServeErrorRule(let value): try Cloudflare.RulesetsServeErrorRule.coder.json(value)
                case .rulesetsSetCacheControlRule(let value): try Cloudflare.RulesetsSetCacheControlRule.coder.json(value)
                case .rulesetsSetCacheSettingsRule(let value): try Cloudflare.RulesetsSetCacheSettingsRule.coder.json(value)
                case .rulesetsSetCacheTagsRule(let value): try Cloudflare.RulesetsSetCacheTagsRule.coder.json(value)
                case .rulesetsSetConfigRule(let value): try Cloudflare.RulesetsSetConfigRule.coder.json(value)
                case .rulesetsSkipRule(let value): try Cloudflare.RulesetsSkipRule.coder.json(value)
                case .rulesetsTransformResponseHtmlRule(let value): try Cloudflare.RulesetsTransformResponseHTMLRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
