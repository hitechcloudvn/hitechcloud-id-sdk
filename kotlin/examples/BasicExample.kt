// Example: credentials come from HITECHCLOUD_ID_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-id-kotlin:0.2.0.
package vn.hitechcloud.kotlin.id.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.id.ApiException
import vn.hitechcloud.kotlin.id.Id

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Id()
        try {
            val result = client.discovery.getOpenidConfiguration()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
