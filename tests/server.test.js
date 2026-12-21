const request = require("supertest");
const app = require("../src/server");

describe("NEXUS API Tests", () => {

    test("Home route should return application details", async () => {
        const response = await request(app).get("/");

        expect(response.status).toBe(200);
        expect(response.body.application).toBe("NEXUS CI/CD");
    });

    test("Health endpoint should return healthy", async () => {
        const response = await request(app).get("/health");

        expect(response.status).toBe(200);
        expect(response.body.status).toBe("healthy");
    });

    test("Info endpoint should return version", async () => {
        const response = await request(app).get("/api/info");

        expect(response.status).toBe(200);
        expect(response.body.version).toBe("1.0.0");
    });

});