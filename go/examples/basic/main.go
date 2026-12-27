// Example: credentials come from HITECHCLOUD_ID_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	id "github.com/hitechcloudvn/hitechcloud-id-sdk/go"
)

func main() {
	client, err := id.NewClient(id.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Discovery.GetOpenidConfiguration(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
