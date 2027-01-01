public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionMembershipResponseWithPolicies: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionMembershipResponseWithPolicies.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamMembershipWithPolicies]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamMembershipWithPolicies]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionMembershipResponseWithPolicies.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamMembershipWithPolicies]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionMembershipResponseWithPolicies.Success {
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

extension Cloudflare.IamCollectionMembershipResponseWithPolicies {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleMembershipResponseWithPolicies: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleMembershipResponseWithPolicies.Success
        public var result: Cloudflare.IamMembershipWithPolicies?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamMembershipWithPolicies? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleMembershipResponseWithPolicies.Success, result: Cloudflare.IamMembershipWithPolicies?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleMembershipResponseWithPolicies.Success {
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

extension Cloudflare.IamSingleMembershipResponseWithPolicies {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiDashboardResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.ZoneAnalyticsApiDashboard
        public let success: Cloudflare.ZoneAnalyticsApiDashboardResponse.Success
        public var query: Cloudflare.ZoneAnalyticsApiQueryResponse?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZoneAnalyticsApiDashboard, query: Cloudflare.ZoneAnalyticsApiQueryResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.query = query
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.ZoneAnalyticsApiDashboard,
            success: Cloudflare.ZoneAnalyticsApiDashboardResponse.Success,
            query: Cloudflare.ZoneAnalyticsApiQueryResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.query = query
        }
    }
}

extension Cloudflare.ZoneAnalyticsApiDashboardResponse.Success {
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

extension Cloudflare.ZoneAnalyticsApiDashboardResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
