msbuild ..\Application\EdFi.Ods.WebApi\EdFi.Ods.WebApi.csproj /t:Publish /p:Configuration=Release
rd /S /Q development\EdFi.Ods.WebApi
xcopy ..\Application\EdFi.Ods.WebApi\bin\Release\net8.0\publish development\EdFi.Ods.WebApi\ /E /H

msbuild ..\Application\EdFi.Ods.SandboxAdmin\EdFi.Ods.SandboxAdmin.csproj /t:Publish /p:Configuration=Release
rd /S /Q development\EdFi.Ods.SandboxAdmin
xcopy ..\Application\EdFi.Ods.SandboxAdmin\bin\Release\net8.0\publish development\EdFi.Ods.SandboxAdmin\ /E /H

msbuild ..\Application\EdFi.Ods.SwaggerUI\EdFi.Ods.SwaggerUI.csproj /t:Publish /p:Configuration=Release
rd /S /Q development\EdFi.Ods.SwaggerUI
xcopy ..\Application\EdFi.Ods.SwaggerUI\bin\Release\net8.0\publish development\EdFi.Ods.SwaggerUI\ /E /H

del development.zip

tar -acf development.zip -C development *.*