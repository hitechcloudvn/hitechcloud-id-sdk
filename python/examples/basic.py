"""Example: credentials come from HITECHCLOUD_ID_KEY."""

from hitechcloud_id import ApiError, Id


def main() -> None:
    client = Id()
    try:
        print(client.discovery.get_openid_configuration())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
