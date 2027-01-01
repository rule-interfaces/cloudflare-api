public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesConfigResponse
            func update(accountId: String, _ request: CloudflareContracts21.Accounts.Images.V1.Config.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesConfigResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Config: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImagesConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImagesConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "images/v1/config"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V1.Config.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImagesConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImagesConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Config {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V1.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var flexibleVariants: Bool?
        public var preserveContentCredentials: Bool?

        public init(flexibleVariants: Bool? = nil, preserveContentCredentials: Bool? = nil) {
            self.flexibleVariants = flexibleVariants
            self.preserveContentCredentials = preserveContentCredentials
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectUpload: DirectUpload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Images.V1.DirectUpload.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageDirectUploadResponseV1
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.DirectUpload: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.DirectUpload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v1/direct_upload"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V1.DirectUpload.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageDirectUploadResponseV1.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageDirectUploadResponseV1.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.DirectUpload {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V1.DirectUpload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiry = expiry
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection
            func replace(accountId: String, signingKeyName: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection
            func delete(accountId: String, signingKeyName: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Keys: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/keys"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageKeyResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageKeyResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Keys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "images/v1/keys"
        \.signingKeyName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageKeyResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageKeyResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "images/v1/keys"
        \.signingKeyName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageKeyResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageKeyResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesStatsResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Stats: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/stats"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImagesStatsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImagesStatsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flat: Flat.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, variantId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantFlatResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Flat: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Flat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
        \.variantId
        "flat"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageVariantFlatResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageVariantFlatResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            var flat: CloudflareContracts21.Accounts.Images.V1.Variants.Flat { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantListResponse
            func create(accountId: String, _ request: CloudflareContracts21.Accounts.Images.V1.Variants.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse
            func get(accountId: String, variantId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse
            func update(
                accountId: String,
                variantId: String,
                _ request: CloudflareContracts21.Accounts.Images.V1.Variants.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse
            func delete(accountId: String, variantId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageVariantListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageVariantListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V1.Variants.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageVariantSimpleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageVariantSimpleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountIdVariantId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
        \.variantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageVariantSimpleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageVariantSimpleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
        \.variantId
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V1.Variants.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageVariantSimpleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageVariantSimpleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "images/v1/variants"
        \.variantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var options: Cloudflare.ImagesImageVariantOptions
        @Named("neverRequireSignedURLs")
        public var neverRequireSignedUrls: Bool?

        public init(id: String, options: Cloudflare.ImagesImageVariantOptions, neverRequireSignedUrls: Bool? = nil) {
            self.id = id
            self.options = options
            self.neverRequireSignedUrls = neverRequireSignedUrls
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var options: Cloudflare.ImagesImageVariantOptions
        @Named("neverRequireSignedURLs")
        public var neverRequireSignedUrls: Bool?

        public init(options: Cloudflare.ImagesImageVariantOptions, neverRequireSignedUrls: Bool? = nil) {
            self.options = options
            self.neverRequireSignedUrls = neverRequireSignedUrls
        }
    }
}
