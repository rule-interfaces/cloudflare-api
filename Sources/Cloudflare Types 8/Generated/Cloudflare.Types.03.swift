public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters3: Hashable, Sendable, JSON.Coded {
        public var stringMatches: [Cloudflare.StringMatches2]
        public var maxTime: String?
        public var minTime: String?

        public init(stringMatches: [Cloudflare.StringMatches2], maxTime: String? = nil, minTime: String? = nil) {
            self.stringMatches = stringMatches
            self.maxTime = maxTime
            self.minTime = minTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RssArticleTagAddReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: Cloudflare.Tags4
        public let success: Cloudflare.RssArticleTagAddReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Tags4) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Tags4, success: Cloudflare.RssArticleTagAddReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RssArticleTagAddReply.Success {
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

extension Cloudflare.RssArticleTagAddReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RssFeedCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: Cloudflare.Feeds
        public let success: Cloudflare.RssFeedCreateReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Feeds) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Feeds, success: Cloudflare.RssFeedCreateReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RssFeedCreateReply.Success {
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

extension Cloudflare.RssFeedCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RssSkillTagCategoriesGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: Cloudflare.RssSkillTagCategoriesGetReply.Result
        public let success: Cloudflare.RssSkillTagCategoriesGetReply.Success

        public init(errors: [Cloudflare.Errors5], result: Cloudflare.RssSkillTagCategoriesGetReply.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], result: Cloudflare.RssSkillTagCategoriesGetReply.Result, success: Cloudflare.RssSkillTagCategoriesGetReply.Success) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RssSkillTagCategoriesGetReply.Result.SkillId {
    public var description: String { rawValue }
}

extension Cloudflare.RssSkillTagCategoriesGetReply.Result {
    public enum SkillId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTaggingSkill = "default-tagging-skill"
    }
}

extension Cloudflare.RssSkillTagCategoriesGetReply.Success {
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

extension Cloudflare.RssSkillTagCategoriesGetReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public let skillId: Cloudflare.RssSkillTagCategoriesGetReply.Result.SkillId

        public init(categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.categoryUuids = categoryUuids
            self.skillId = .defaultTaggingSkill
        }

        private init(categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], skillId: Cloudflare.RssSkillTagCategoriesGetReply.Result.SkillId) {
            self.categoryUuids = categoryUuids
            self.skillId = skillId
        }
    }
}

extension Cloudflare.RssSkillTagCategoriesGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RssSkillCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: Cloudflare.Skills
        public let success: Cloudflare.RssSkillCreateReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Skills) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: Cloudflare.Skills, success: Cloudflare.RssSkillCreateReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RssSkillCreateReply.Success {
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

extension Cloudflare.RssSkillCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscCni: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var custIp: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var interconnect: String
        public var magic: Cloudflare.NscMagicSettings
        public var p2pIp: String
        public var bgp: Cloudflare.NscCni.Bgp?
        public var bgpMode: Cloudflare.NscCni.BgpMode?

        public init(
            account: String,
            custIp: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            interconnect: String,
            magic: Cloudflare.NscMagicSettings,
            p2pIp: String,
            bgp: Cloudflare.NscCni.Bgp? = nil,
            bgpMode: Cloudflare.NscCni.BgpMode? = nil
        ) {
            self.account = account
            self.custIp = custIp
            self.id = id
            self.interconnect = interconnect
            self.magic = magic
            self.p2pIp = p2pIp
            self.bgp = bgp
            self.bgpMode = bgpMode
        }
    }
}

extension Cloudflare.NscCni.BgpMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamic_route_exchange": .dynamicRouteExchange
            case "advertise_only": .advertiseOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamicRouteExchange: "dynamic_route_exchange"
        case .advertiseOnly: "advertise_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.NscCni {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bgp: Hashable, Sendable, JSON.Coded {
        public var customerAsn: Int32
        public var extraPrefixes: [String]
        public var md5Key: String?

        public init(customerAsn: Int32, extraPrefixes: [String], md5Key: String? = nil) {
            self.customerAsn = customerAsn
            self.extraPrefixes = extraPrefixes
            self.md5Key = md5Key
        }
    }
}

extension Cloudflare.NscCni {
    public enum BgpMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamicRouteExchange
        case advertiseOnly
        case other(String)
    }
}

extension Cloudflare {
    public enum NscInterconnectCreate: Hashable, Sendable, JSON.Coded {
        indirect case nscInterconnectCreatePhysicalBody(Cloudflare.NscInterconnectCreatePhysicalBody)
        indirect case nscInterconnectCreateGcpPartnerBody(Cloudflare.NscInterconnectCreateGcpPartnerBody)
        case other(JSON)
    }
}

extension Cloudflare.NscInterconnectCreate {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gcp_partner") { return .nscInterconnectCreateGcpPartnerBody(try Cloudflare.NscInterconnectCreateGcpPartnerBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("direct") { return .nscInterconnectCreatePhysicalBody(try Cloudflare.NscInterconnectCreatePhysicalBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .nscInterconnectCreatePhysicalBody(let value): try Cloudflare.NscInterconnectCreatePhysicalBody.coder.json(value)
                case .nscInterconnectCreateGcpPartnerBody(let value): try Cloudflare.NscInterconnectCreateGcpPartnerBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscSlotInfo: Hashable, Sendable, JSON.Coded {
        public var facility: Cloudflare.NscFacilityInfo
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var occupied: Bool
        public var site: String
        public var speed: String
        public var account: String?
        public var ccrDeviceName: String?

        public init(
            facility: Cloudflare.NscFacilityInfo,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            occupied: Bool,
            site: String,
            speed: String,
            account: String? = nil,
            ccrDeviceName: String? = nil
        ) {
            self.facility = facility
            self.id = id
            self.occupied = occupied
            self.site = site
            self.speed = speed
            self.account = account
            self.ccrDeviceName = ccrDeviceName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetActionTypePaginatedListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureAssetActionTypePaginatedListResponse.Errors]
        public var messages: [Cloudflare.PostureAssetActionTypePaginatedListResponse.Messages]
        public var success: Bool
        public var result: [Cloudflare.PostureAssetActionType]
        public var resultInfo: Cloudflare.PostureAssetActionTypePaginatedListResponse.ResultInfo

        public init(
            errors: [Cloudflare.PostureAssetActionTypePaginatedListResponse.Errors],
            messages: [Cloudflare.PostureAssetActionTypePaginatedListResponse.Messages],
            success: Bool,
            result: [Cloudflare.PostureAssetActionType],
            resultInfo: Cloudflare.PostureAssetActionTypePaginatedListResponse.ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.PostureAssetActionTypePaginatedListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureAssetActionTypePaginatedListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureAssetActionTypePaginatedListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetSchemaResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureAssetSchemaResponse.Errors]
        public var messages: [Cloudflare.PostureAssetSchemaResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureAssetSchemaDetail?

        public init(
            errors: [Cloudflare.PostureAssetSchemaResponse.Errors],
            messages: [Cloudflare.PostureAssetSchemaResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureAssetSchemaDetail? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureAssetSchemaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureAssetSchemaResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureDLPProfile: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.PostureDLPProfileEntry]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(entries: [Cloudflare.PostureDLPProfileEntry], id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.entries = entries
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureExportJobResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureExportJobResponse.Errors]
        public var messages: [Cloudflare.PostureExportJobResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureExportJob?

        public init(errors: [Cloudflare.PostureExportJobResponse.Errors], messages: [Cloudflare.PostureExportJobResponse.Messages], success: Bool, result: Cloudflare.PostureExportJob? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureExportJobResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureExportJobResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedExportJobList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedExportJobList.Errors]
        public var messages: [Cloudflare.PosturePaginatedExportJobList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureExportJob]?

        public init(
            errors: [Cloudflare.PosturePaginatedExportJobList.Errors],
            messages: [Cloudflare.PosturePaginatedExportJobList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureExportJob]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedExportJobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedExportJobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedRemediationTypeList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedRemediationTypeList.Errors]
        public var messages: [Cloudflare.PosturePaginatedRemediationTypeList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureRemediationType]?

        public init(
            errors: [Cloudflare.PosturePaginatedRemediationTypeList.Errors],
            messages: [Cloudflare.PosturePaginatedRemediationTypeList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureRemediationType]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedRemediationTypeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedRemediationTypeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedFindingTypeList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedFindingTypeList.Errors]
        public var messages: [Cloudflare.PosturePaginatedFindingTypeList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureBaseFindingType]?

        public init(
            errors: [Cloudflare.PosturePaginatedFindingTypeList.Errors],
            messages: [Cloudflare.PosturePaginatedFindingTypeList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureBaseFindingType]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedFindingTypeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedFindingTypeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureCustomFindingTypeSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureCustomFindingTypeSingleResponse.Errors]
        public var messages: [Cloudflare.PostureCustomFindingTypeSingleResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureCustomFindingTypeResponse?

        public init(
            errors: [Cloudflare.PostureCustomFindingTypeSingleResponse.Errors],
            messages: [Cloudflare.PostureCustomFindingTypeSingleResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureCustomFindingTypeResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureCustomFindingTypeSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingTypeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureFindingTypeResponse.Errors]
        public var messages: [Cloudflare.PostureFindingTypeResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureBaseFindingType?

        public init(
            errors: [Cloudflare.PostureFindingTypeResponse.Errors],
            messages: [Cloudflare.PostureFindingTypeResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureBaseFindingType? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureFindingTypeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureFindingTypeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyActionsInput: Hashable, Sendable, JSON.Coded {
        public var remediationTypes: [Cloudflare.PosturePolicyRemediationActionInput]?
        public var webhookConfigs: [Cloudflare.PosturePolicyWebhookActionInput]?

        public init(remediationTypes: [Cloudflare.PosturePolicyRemediationActionInput]? = nil, webhookConfigs: [Cloudflare.PosturePolicyWebhookActionInput]? = nil) {
            self.remediationTypes = remediationTypes
            self.webhookConfigs = webhookConfigs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureWebhookListResponse.Errors]
        public var messages: [Cloudflare.PostureWebhookListResponse.Messages]
        public var success: Bool
        public var result: [Cloudflare.PostureWebhook]?

        public init(errors: [Cloudflare.PostureWebhookListResponse.Errors], messages: [Cloudflare.PostureWebhookListResponse.Messages], success: Bool, result: [Cloudflare.PostureWebhook]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureWebhookListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureWebhookListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureWebhookResponse.Errors]
        public var messages: [Cloudflare.PostureWebhookResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureWebhook?

        public init(errors: [Cloudflare.PostureWebhookResponse.Errors], messages: [Cloudflare.PostureWebhookResponse.Messages], success: Bool, result: Cloudflare.PostureWebhook? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureWebhookResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureWebhookResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureApiResponseCommon.Errors]
        public var messages: [Cloudflare.PostureApiResponseCommon.Messages]
        public var success: Bool

        public init(errors: [Cloudflare.PostureApiResponseCommon.Errors], messages: [Cloudflare.PostureApiResponseCommon.Messages], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.PostureApiResponseCommon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureApiResponseCommon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}
