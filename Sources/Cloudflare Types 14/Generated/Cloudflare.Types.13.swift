public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse18: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse18.Success
        public var result: Cloudflare.AccessGroups3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessGroups3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse18.Success, result: Cloudflare.AccessGroups3?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse18.Success {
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

extension Cloudflare.AccessSingleResponse18 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldMultipleOperationResponsePaginated: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldMultipleOperationResponsePaginated.Success
        public var result: [Cloudflare.ApiShieldOperation]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOperation], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldMultipleOperationResponsePaginated.Success,
            result: [Cloudflare.ApiShieldOperation],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ApiShieldMultipleOperationResponsePaginated.Success {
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

extension Cloudflare.ApiShieldMultipleOperationResponsePaginated {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldMultipleOperationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldMultipleOperationResponse.Success
        public var result: [Cloudflare.ApiShieldOperation]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldOperation]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldMultipleOperationResponse.Success, result: [Cloudflare.ApiShieldOperation]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldMultipleOperationResponse.Success {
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

extension Cloudflare.ApiShieldMultipleOperationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RlanalyticsRateLimitAnalytics: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timeDelta: Int64
        public var timeseries: [Cloudflare.RlanalyticsRateLimitAnalyticsTimeseriesPoint]
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var zoneId: Int64?

        public init(
            labels: [String: String],
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timeDelta: Int64,
            timeseries: [Cloudflare.RlanalyticsRateLimitAnalyticsTimeseriesPoint],
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            zoneId: Int64? = nil
        ) {
            self.labels = labels
            self.since = since
            self.timeDelta = timeDelta
            self.timeseries = timeseries
            self.until = until
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSessionIdentifierResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldSessionIdentifierResponse.Success
        public var result: Cloudflare.ApiShieldSessionIdentifier

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldSessionIdentifier) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldSessionIdentifierResponse.Success, result: Cloudflare.ApiShieldSessionIdentifier) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldSessionIdentifierResponse.Success {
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

extension Cloudflare.ApiShieldSessionIdentifierResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
