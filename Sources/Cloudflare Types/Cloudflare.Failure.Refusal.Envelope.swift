import Cloudflare_Namespace
import Cloudflare_Types_7
import Coder_Macros
import JSON
import JSON_Macros

extension Cloudflare.Failure.Refusal {
    @Coded(nulls: .omitted)
    struct Envelope: JSON.Coded, Hashable, Sendable {
        var success: Bool?
        @Absent([])
        var errors: [Cloudflare.Error]
        var error: Cloudflare.Error?

        var all: [Cloudflare.Error] { errors + (error.map { [$0] } ?? []) }
    }
}
