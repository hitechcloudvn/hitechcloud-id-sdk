# HiTechCloud ID (OAuth 2.0 / OpenID Connect) — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-id:0.2.1` (Java 17+).

```java
IdClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_ID_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
