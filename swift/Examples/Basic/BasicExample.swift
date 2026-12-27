// Example: credentials come from HITECHCLOUD_ID_KEY.
// Run: swift run HiTechCloudIdExample
import Foundation
import HiTechCloudId

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Id()
            let result = try await client.discovery.getOpenidConfiguration()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
