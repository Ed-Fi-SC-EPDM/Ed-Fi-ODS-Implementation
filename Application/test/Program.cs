using System;
using System.Reflection;

namespace AssemblyBrowser
{
    class Program
    {
        static void Main(string[] args)
        {
            //if (args.Length != 1)
            //{
            //    System.Console.WriteLine("Provide path to assmebly!");
            //    return;
            //}

            var path = @"C:\Users\Mark\.nuget\packages\edfi.suite3.ods.extensions.tpdm.community.1.1.0\6.1.1701\EdFi.Ods.Extensions.TPDM.dll";// args[0];

            try
            {
                var assembly = Assembly.LoadFrom(path);
                foreach (var name in assembly.GetManifestResourceNames())
                {
                    Console.WriteLine("Resource: {0}", name);
                }
            }
            catch (Exception e)
            {
                Console.WriteLine("Error: {0}", e.Message);
            }
        }
    }
}