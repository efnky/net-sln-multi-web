var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", () => "net-sln-multi-web :: WebA (deployable web project #1)");
app.Run();
