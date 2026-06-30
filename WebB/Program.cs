var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", () => "net-sln-multi-web :: WebB (deployable web project #2)");
app.Run();
