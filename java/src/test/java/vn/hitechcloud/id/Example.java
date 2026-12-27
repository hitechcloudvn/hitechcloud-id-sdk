// Example (not a test): credentials come from HITECHCLOUD_ID_KEY.
package vn.hitechcloud.id;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        IdClient client = IdClient.fromEnvironment();
        try {
            System.out.println(client.discovery().getOpenidConfiguration());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
