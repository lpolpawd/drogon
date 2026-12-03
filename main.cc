#include <drogon/drogon.h>
#include <cstdlib>
using namespace drogon;

int main() {
    app().registerHandler(
        "/",
        [](const HttpRequestPtr &req,
           std::function<void(const HttpResponsePtr &)> &&callback) {
            auto resp = HttpResponse::newHttpResponse();
            resp->setBody("Hello, Drogon on Render!");
            callback(resp);
        });

    app().registerHandler(
        "/hello/{name}",
        [](const HttpRequestPtr &req,
           std::function<void(const HttpResponsePtr &)> &&callback,
           const std::string &name) {
            Json::Value json;
            json["message"] = "Halo, " + name;
            callback(HttpResponse::newHttpJsonResponse(json));
        },
        {Get});

    const char *p = std::getenv("PORT");
    int port = p ? std::atoi(p) : 8080;

    app().addListener("0.0.0.0", port).run();
}