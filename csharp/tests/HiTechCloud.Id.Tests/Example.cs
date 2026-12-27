// Example (not a test): credentials come from HITECHCLOUD_ID_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Id;

namespace HiTechCloud.Id.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new IdClient();
            try
            {
                Console.WriteLine(await client.Discovery.GetOpenidConfigurationAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
