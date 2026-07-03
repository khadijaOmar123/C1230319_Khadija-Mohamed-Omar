var builder = WebApplication.CreateBuilder(args);

// Add services to the container.

builder.Services.AddControllers();
builder.Services.AddCors(options =>
{
    options.AddPolicy("ReactClient", policy =>
        policy.SetIsOriginAllowed(origin =>
        {
            if (!Uri.TryCreate(origin, UriKind.Absolute, out var uri)) return false;

            return (uri.Host == "localhost" || uri.Host == "127.0.0.1" || uri.Host == "::1" || IsPrivateLanHost(uri.Host))
                && (uri.Scheme == "http" || uri.Scheme == "https");
        })
            .AllowAnyHeader()
            .AllowAnyMethod());
});
// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

if (!app.Environment.IsDevelopment())
{
    app.UseHttpsRedirection();
}

app.UseCors("ReactClient");

app.UseAuthorization();

app.MapControllers();

app.Run();

static bool IsPrivateLanHost(string host)
{
    if (!System.Net.IPAddress.TryParse(host, out var address)) return false;

    var bytes = address.GetAddressBytes();
    return bytes.Length == 4 && (
        bytes[0] == 10 ||
        (bytes[0] == 172 && bytes[1] >= 16 && bytes[1] <= 31) ||
        (bytes[0] == 192 && bytes[1] == 168)
    );
}
