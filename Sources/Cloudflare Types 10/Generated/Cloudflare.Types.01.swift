public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection5.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessCa]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessCa]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection5.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessCa]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection5.Success {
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

extension Cloudflare.AccessResponseCollection5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse6: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse6.Success
        public var result: Cloudflare.AccessCa?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCa? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse6.Success, result: Cloudflare.AccessCa?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse6.Success {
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

extension Cloudflare.AccessSingleResponse6 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponseUpdate: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponseUpdate.Success
        public var result: Cloudflare.AccessAppSettingsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessAppSettingsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponseUpdate.Success, result: Cloudflare.AccessAppSettingsResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponseUpdate.Success {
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

extension Cloudflare.AccessSingleResponseUpdate {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection16: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection16.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessAuthenticatorDeviceAaguid]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessAuthenticatorDeviceAaguid]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection16.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessAuthenticatorDeviceAaguid]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection16.Success {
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

extension Cloudflare.AccessResponseCollection16 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection14: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection14.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessBookmarks]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessBookmarks]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection14.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessBookmarks]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection14.Success {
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

extension Cloudflare.AccessResponseCollection14 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse14: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse14.Success
        public var result: Cloudflare.AccessBookmarks?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessBookmarks? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse14.Success, result: Cloudflare.AccessBookmarks?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse14.Success {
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

extension Cloudflare.AccessSingleResponse14 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollectionHostnames: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollectionHostnames.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessSettings]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessSettings]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollectionHostnames.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessSettings]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollectionHostnames.Success {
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

extension Cloudflare.AccessResponseCollectionHostnames {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection6: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection6.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessCertificates]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessCertificates]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection6.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessCertificates]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection6.Success {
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

extension Cloudflare.AccessResponseCollection6 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse7: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse7.Success
        public var result: Cloudflare.AccessCertificates?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCertificates? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse7.Success, result: Cloudflare.AccessCertificates?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse7.Success {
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

extension Cloudflare.AccessSingleResponse7 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessValidateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessValidateResponse.Success
        public var result: Cloudflare.AccessValidationResult?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessValidationResult? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessValidateResponse.Success, result: Cloudflare.AccessValidationResult?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessValidateResponse.Success {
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

extension Cloudflare.AccessValidateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection10: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection10.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessCustomPageWithoutHtml]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessCustomPageWithoutHtml]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection10.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessCustomPageWithoutHtml]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection10.Success {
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

extension Cloudflare.AccessResponseCollection10 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponseWithoutHtml: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponseWithoutHtml.Success
        public var result: Cloudflare.AccessCustomPageWithoutHtml?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCustomPageWithoutHtml? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponseWithoutHtml.Success, result: Cloudflare.AccessCustomPageWithoutHtml?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponseWithoutHtml.Success {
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

extension Cloudflare.AccessSingleResponseWithoutHtml {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse12: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse12.Success
        public var result: Cloudflare.AccessCustomPage?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCustomPage? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse12.Success, result: Cloudflare.AccessCustomPage?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse12.Success {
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

extension Cloudflare.AccessSingleResponse12 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse8: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse8.Success
        public var result: Cloudflare.AccessCertificates2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCertificates2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse8.Success, result: Cloudflare.AccessCertificates2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse8.Success {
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

extension Cloudflare.AccessSingleResponse8 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum AccessRule: Hashable, Sendable, JSON.Coded {
        indirect case accessAccessGroupRule(Cloudflare.AccessAccessGroupRule)
        indirect case accessAnyValidServiceTokenRule(Cloudflare.AccessAnyValidServiceTokenRule)
        indirect case accessAuthContextRule(Cloudflare.AccessAuthContextRule)
        indirect case accessAuthenticationMethodRule(Cloudflare.AccessAuthenticationMethodRule)
        indirect case accessAzureGroupRule(Cloudflare.AccessAzureGroupRule)
        indirect case accessCertificateRule(Cloudflare.AccessCertificateRule)
        indirect case accessCommonNameRule(Cloudflare.AccessCommonNameRule)
        indirect case accessCountryRule(Cloudflare.AccessCountryRule)
        indirect case accessDevicePostureRule(Cloudflare.AccessDevicePostureRule)
        indirect case accessDomainRule(Cloudflare.AccessDomainRule)
        indirect case accessEmailListRule(Cloudflare.AccessEmailListRule)
        indirect case accessEmailRule(Cloudflare.AccessEmailRule)
        indirect case accessEveryoneRule(Cloudflare.AccessEveryoneRule)
        indirect case accessExternalEvaluationRule(Cloudflare.AccessExternalEvaluationRule)
        indirect case accessGithubOrganizationRule(Cloudflare.AccessGithubOrganizationRule)
        indirect case accessGsuiteGroupRule(Cloudflare.AccessGsuiteGroupRule)
        indirect case accessLoginMethodRule(Cloudflare.AccessLoginMethodRule)
        indirect case accessIpListRule(Cloudflare.AccessIpListRule)
        indirect case accessIpRule(Cloudflare.AccessIpRule)
        indirect case accessOktaGroupRule(Cloudflare.AccessOktaGroupRule)
        indirect case accessSamlGroupRule(Cloudflare.AccessSamlGroupRule)
        indirect case accessOidcClaimRule(Cloudflare.AccessOidcClaimRule)
        indirect case accessServiceTokenRule(Cloudflare.AccessServiceTokenRule)
        indirect case accessServiceTokenTagRule(Cloudflare.AccessServiceTokenTagRule)
        indirect case accessLinkedAppTokenRule(Cloudflare.AccessLinkedAppTokenRule)
        indirect case accessUserRiskScoreRule(Cloudflare.AccessUserRiskScoreRule)
        indirect case accessCloudflareAccountMemberRule(Cloudflare.AccessCloudflareAccountMemberRule)
        case other(JSON)
    }
}

extension Cloudflare.AccessRule {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["group"]) { return .accessAccessGroupRule(try Cloudflare.AccessAccessGroupRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["any_valid_service_token"]) { return .accessAnyValidServiceTokenRule(try Cloudflare.AccessAnyValidServiceTokenRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["auth_context"]) { return .accessAuthContextRule(try Cloudflare.AccessAuthContextRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["auth_method"]) { return .accessAuthenticationMethodRule(try Cloudflare.AccessAuthenticationMethodRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["azureAD"]) { return .accessAzureGroupRule(try Cloudflare.AccessAzureGroupRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["certificate"]) { return .accessCertificateRule(try Cloudflare.AccessCertificateRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["common_name"]) { return .accessCommonNameRule(try Cloudflare.AccessCommonNameRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["geo"]) { return .accessCountryRule(try Cloudflare.AccessCountryRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["device_posture"]) { return .accessDevicePostureRule(try Cloudflare.AccessDevicePostureRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["email_domain"]) { return .accessDomainRule(try Cloudflare.AccessDomainRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["email_list"]) { return .accessEmailListRule(try Cloudflare.AccessEmailListRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["email"]) { return .accessEmailRule(try Cloudflare.AccessEmailRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["everyone"]) { return .accessEveryoneRule(try Cloudflare.AccessEveryoneRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["external_evaluation"]) { return .accessExternalEvaluationRule(try Cloudflare.AccessExternalEvaluationRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["github-organization"]) { return .accessGithubOrganizationRule(try Cloudflare.AccessGithubOrganizationRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["gsuite"]) { return .accessGsuiteGroupRule(try Cloudflare.AccessGsuiteGroupRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["login_method"]) { return .accessLoginMethodRule(try Cloudflare.AccessLoginMethodRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["ip_list"]) { return .accessIpListRule(try Cloudflare.AccessIpListRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["ip"]) { return .accessIpRule(try Cloudflare.AccessIpRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["okta"]) { return .accessOktaGroupRule(try Cloudflare.AccessOktaGroupRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["saml"]) { return .accessSamlGroupRule(try Cloudflare.AccessSamlGroupRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["oidc"]) { return .accessOidcClaimRule(try Cloudflare.AccessOidcClaimRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["service_token"]) { return .accessServiceTokenRule(try Cloudflare.AccessServiceTokenRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["service_token_tag"]) { return .accessServiceTokenTagRule(try Cloudflare.AccessServiceTokenTagRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["linked_app_token"]) { return .accessLinkedAppTokenRule(try Cloudflare.AccessLinkedAppTokenRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["user_risk_score"]) { return .accessUserRiskScoreRule(try Cloudflare.AccessUserRiskScoreRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["cloudflare_account_member"]) {
                    return .accessCloudflareAccountMemberRule(try Cloudflare.AccessCloudflareAccountMemberRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAccessGroupRule(let value): try Cloudflare.AccessAccessGroupRule.coder.json(value)
                case .accessAnyValidServiceTokenRule(let value): try Cloudflare.AccessAnyValidServiceTokenRule.coder.json(value)
                case .accessAuthContextRule(let value): try Cloudflare.AccessAuthContextRule.coder.json(value)
                case .accessAuthenticationMethodRule(let value): try Cloudflare.AccessAuthenticationMethodRule.coder.json(value)
                case .accessAzureGroupRule(let value): try Cloudflare.AccessAzureGroupRule.coder.json(value)
                case .accessCertificateRule(let value): try Cloudflare.AccessCertificateRule.coder.json(value)
                case .accessCommonNameRule(let value): try Cloudflare.AccessCommonNameRule.coder.json(value)
                case .accessCountryRule(let value): try Cloudflare.AccessCountryRule.coder.json(value)
                case .accessDevicePostureRule(let value): try Cloudflare.AccessDevicePostureRule.coder.json(value)
                case .accessDomainRule(let value): try Cloudflare.AccessDomainRule.coder.json(value)
                case .accessEmailListRule(let value): try Cloudflare.AccessEmailListRule.coder.json(value)
                case .accessEmailRule(let value): try Cloudflare.AccessEmailRule.coder.json(value)
                case .accessEveryoneRule(let value): try Cloudflare.AccessEveryoneRule.coder.json(value)
                case .accessExternalEvaluationRule(let value): try Cloudflare.AccessExternalEvaluationRule.coder.json(value)
                case .accessGithubOrganizationRule(let value): try Cloudflare.AccessGithubOrganizationRule.coder.json(value)
                case .accessGsuiteGroupRule(let value): try Cloudflare.AccessGsuiteGroupRule.coder.json(value)
                case .accessLoginMethodRule(let value): try Cloudflare.AccessLoginMethodRule.coder.json(value)
                case .accessIpListRule(let value): try Cloudflare.AccessIpListRule.coder.json(value)
                case .accessIpRule(let value): try Cloudflare.AccessIpRule.coder.json(value)
                case .accessOktaGroupRule(let value): try Cloudflare.AccessOktaGroupRule.coder.json(value)
                case .accessSamlGroupRule(let value): try Cloudflare.AccessSamlGroupRule.coder.json(value)
                case .accessOidcClaimRule(let value): try Cloudflare.AccessOidcClaimRule.coder.json(value)
                case .accessServiceTokenRule(let value): try Cloudflare.AccessServiceTokenRule.coder.json(value)
                case .accessServiceTokenTagRule(let value): try Cloudflare.AccessServiceTokenTagRule.coder.json(value)
                case .accessLinkedAppTokenRule(let value): try Cloudflare.AccessLinkedAppTokenRule.coder.json(value)
                case .accessUserRiskScoreRule(let value): try Cloudflare.AccessUserRiskScoreRule.coder.json(value)
                case .accessCloudflareAccountMemberRule(let value): try Cloudflare.AccessCloudflareAccountMemberRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessScimGroupsResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessGroups]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessGroups]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessScimGroupsResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessGroups]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessScimGroupsResponse.Success {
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

extension Cloudflare.AccessScimGroupsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimGroupResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessScimGroupResponse.Success
        public var result: Cloudflare.AccessGroupDetails?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessGroupDetails? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessScimGroupResponse.Success, result: Cloudflare.AccessGroupDetails?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessScimGroupResponse.Success {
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

extension Cloudflare.AccessScimGroupResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
