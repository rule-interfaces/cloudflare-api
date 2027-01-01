public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimUserSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessScimUserSingleResponse.Success
        public var result: Cloudflare.AccessScimUser?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessScimUser? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessScimUserSingleResponse.Success, result: Cloudflare.AccessScimUser?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessScimUserSingleResponse.Success {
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

extension Cloudflare.AccessScimUserSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection3.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessUserPopulation]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessUserPopulation]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection3.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessUserPopulation]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection3.Success {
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

extension Cloudflare.AccessResponseCollection3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse5: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse5.Success
        public var result: Cloudflare.AccessUserPopulation?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessUserPopulation? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse5.Success, result: Cloudflare.AccessUserPopulation?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse5.Success {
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

extension Cloudflare.AccessSingleResponse5 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection24: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection24.Success
        public var resultInfo: Cloudflare.AccessResponseCollection24.ResultInfo?
        public var result: [Cloudflare.AccessUsers2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.AccessResponseCollection24.ResultInfo? = nil, result: [Cloudflare.AccessUsers2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection24.Success,
            resultInfo: Cloudflare.AccessResponseCollection24.ResultInfo?,
            result: [Cloudflare.AccessUsers2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection24.Success {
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

extension Cloudflare.AccessResponseCollection24 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessResponseCollection24 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleUserResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleUserResponse.Success
        public var result: Cloudflare.AccessUsers2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessUsers2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleUserResponse.Success, result: Cloudflare.AccessUsers2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleUserResponse.Success {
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

extension Cloudflare.AccessSingleUserResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingApiResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingApiResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingApiResponseCollection.Success, resultInfo: Cloudflare.ResultInfo?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AddressingApiResponseCollection.Success {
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

extension Cloudflare.AddressingApiResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingResponseCollection3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingResponseCollection3.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AddressingAddressMaps]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AddressingAddressMaps]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AddressingResponseCollection3.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AddressingAddressMaps]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AddressingResponseCollection3.Success {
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

extension Cloudflare.AddressingResponseCollection3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingFullResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingFullResponse.Success
        public var result: Cloudflare.AddressingFullResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingFullResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingFullResponse.Success, result: Cloudflare.AddressingFullResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingFullResponse.Success {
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

extension Cloudflare.AddressingFullResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AddressingFullResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var canDelete: Bool?
        public var canModifyIps: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultSni: String?
        public var description: String?
        public var enabled: Bool?
        public var id: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ips: [Cloudflare.AddressingAddressMapsIp]?
        public var memberships: [Cloudflare.AddressingAddressMapsMembership]?

        public init(
            canDelete: Bool? = nil,
            canModifyIps: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultSni: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ips: [Cloudflare.AddressingAddressMapsIp]? = nil,
            memberships: [Cloudflare.AddressingAddressMapsMembership]? = nil
        ) {
            self.canDelete = canDelete
            self.canModifyIps = canModifyIps
            self.createdAt = createdAt
            self.defaultSni = defaultSni
            self.description = description
            self.enabled = enabled
            self.id = id
            self.modifiedAt = modifiedAt
            self.ips = ips
            self.memberships = memberships
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingSingleResponse3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingSingleResponse3.Success
        public var result: Cloudflare.AddressingAddressMaps?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingAddressMaps? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingSingleResponse3.Success, result: Cloudflare.AddressingAddressMaps?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingSingleResponse3.Success {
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

extension Cloudflare.AddressingSingleResponse3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingResponseCollection4: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingResponseCollection4.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AddressingLease]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AddressingLease]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AddressingResponseCollection4.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AddressingLease]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AddressingResponseCollection4.Success {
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

extension Cloudflare.AddressingResponseCollection4 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingLoaDocumentCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingLoaDocumentCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AddressingLoaDocument]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AddressingLoaDocument]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AddressingLoaDocumentCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AddressingLoaDocument]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AddressingLoaDocumentCollection.Success {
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

extension Cloudflare.AddressingLoaDocumentCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingLoaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingLoaUploadResponse.Success
        public var result: Cloudflare.AddressingLoaUploadResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingLoaUploadResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingLoaUploadResponse.Success, result: Cloudflare.AddressingLoaUploadResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingLoaUploadResponse.Success {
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

extension Cloudflare.AddressingLoaUploadResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AddressingLoaUploadResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var autoGenerated: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filename: String?
        public var id: String?
        public var sizeBytes: Int64?
        public var verified: Bool?
        public var verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountId: String? = nil,
            autoGenerated: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filename: String? = nil,
            id: String? = nil,
            sizeBytes: Int64? = nil,
            verified: Bool? = nil,
            verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountId = accountId
            self.autoGenerated = autoGenerated
            self.created = created
            self.filename = filename
            self.id = id
            self.sizeBytes = sizeBytes
            self.verified = verified
            self.verifiedAt = verifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingResponseCollectionBgp: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingResponseCollectionBgp.Success
        public var result: [Cloudflare.AddressingIpamBgpPrefixes]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.AddressingIpamBgpPrefixes]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingResponseCollectionBgp.Success, result: [Cloudflare.AddressingIpamBgpPrefixes]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingResponseCollectionBgp.Success {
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

extension Cloudflare.AddressingResponseCollectionBgp {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingSingleResponseBgp: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingSingleResponseBgp.Success
        public var result: Cloudflare.AddressingIpamBgpPrefixes?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingIpamBgpPrefixes? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingSingleResponseBgp.Success, result: Cloudflare.AddressingIpamBgpPrefixes?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingSingleResponseBgp.Success {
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

extension Cloudflare.AddressingSingleResponseBgp {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.AddressingApiResponseCommon.Success {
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

extension Cloudflare.AddressingApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingAdvertisedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingAdvertisedResponse.Success
        public var result: Cloudflare.AddressingAdvertisedResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingAdvertisedResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingAdvertisedResponse.Success, result: Cloudflare.AddressingAdvertisedResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingAdvertisedResponse.Success {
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

extension Cloudflare.AddressingAdvertisedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AddressingAdvertisedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var advertised: Bool?
        public var advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(advertised: Bool? = nil, advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.advertised = advertised
            self.advertisedModifiedAt = advertisedModifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingResponseCollection2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingResponseCollection2.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AddressingIpamDelegations]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AddressingIpamDelegations]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AddressingResponseCollection2.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AddressingIpamDelegations]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AddressingResponseCollection2.Success {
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

extension Cloudflare.AddressingResponseCollection2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingSingleResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingSingleResponse2.Success
        public var result: Cloudflare.AddressingIpamDelegations?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingIpamDelegations? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingSingleResponse2.Success, result: Cloudflare.AddressingIpamDelegations?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingSingleResponse2.Success {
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

extension Cloudflare.AddressingSingleResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingIdResponse.Success
        public var result: Cloudflare.AddressingIdResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingIdResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingIdResponse.Success, result: Cloudflare.AddressingIdResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingIdResponse.Success {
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

extension Cloudflare.AddressingIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AddressingIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AddressingResponseCollection.Success
        public var result: [Cloudflare.AddressingIpamPrefixes]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.AddressingIpamPrefixes]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AddressingResponseCollection.Success, result: [Cloudflare.AddressingIpamPrefixes]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AddressingResponseCollection.Success {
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

extension Cloudflare.AddressingResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
