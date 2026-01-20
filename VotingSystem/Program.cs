using KQZConsoleApp.UI;
using System;
using System.Threading.Tasks;

namespace KQZConsoleApp
{
    internal class Program
    {
        static async Task Main(string[] args)
        {
            var menu = new Menu();
            await menu.StartAsync();
        }

    }
}
