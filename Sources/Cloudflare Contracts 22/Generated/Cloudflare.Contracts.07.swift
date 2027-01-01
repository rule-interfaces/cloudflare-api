public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts22.Accounts.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Datasets.Fields: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Datasets.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/datasets"
        \.datasetId
        "fields"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushFieldResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushFieldResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Datasets.Jobs: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logpush.Datasets.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logpush/datasets"
        \.datasetId
        "jobs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var fields: CloudflareContracts22.Accounts.Logpush.Datasets.Fields { get }
            var jobs: CloudflareContracts22.Accounts.Logpush.Datasets.Jobs { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logpush.Datasets: HTTP.Interface {}
