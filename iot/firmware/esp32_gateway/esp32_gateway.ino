#include <ArduinoJson.h>
#include <WiFi.h>
#include <HTTPClient.h>

HardwareSerial MySerial(2);

const char* WIFI_SSID = "PELANGI 5";
const char* WIFI_PASSWORD = "87654321";
const char* BACKEND_URL = "http://localhost:3000/api/v1/telemetry";
const char* DEVICE_ID = "esp32-01";

String buffer = "";
bool receiving = false;

void connectWiFi() {
  if (WiFi.status() == WL_CONNECTED) {
    return;
  }

  Serial.print("Connecting to WiFi");
  WiFi.mode(WIFI_STA);
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);

  unsigned long start = millis();
  while (WiFi.status() != WL_CONNECTED && millis() - start < 15000) {
    delay(500);
    Serial.print(".");
  }

  Serial.println();

  if (WiFi.status() == WL_CONNECTED) {
    Serial.print("WiFi connected, IP: ");
    Serial.println(WiFi.localIP());
  } else {
    Serial.println("WiFi connection failed");
  }
}

bool postTelemetry(float temp, float ph, int tds, int turb, const char* status) {
  if (WiFi.status() != WL_CONNECTED) {
    connectWiFi();
  }

  if (WiFi.status() != WL_CONNECTED) {
    Serial.println("Skip POST because WiFi is offline");
    return false;
  }

  HTTPClient http;
  http.begin(BACKEND_URL);
  http.addHeader("Content-Type", "application/json");

  StaticJsonDocument<256> payload;
  payload["deviceId"] = DEVICE_ID;
  payload["temperature"] = temp;
  payload["ph"] = ph;
  payload["tds"] = tds;
  payload["turbidity"] = turb;
  if (status != nullptr) {
    payload["status"] = status;
  }

  String body;
  serializeJson(payload, body);

  int httpCode = http.POST(body);
  String response = http.getString();

  Serial.print("POST code: ");
  Serial.println(httpCode);
  if (response.length() > 0) {
    Serial.println(response);
  }

  http.end();
  return httpCode >= 200 && httpCode < 300;
}

void setup() {
  Serial.begin(115200);
  MySerial.begin(4800, SERIAL_8N1, 16, 17);
  connectWiFi();
  Serial.println("ESP32 Ready...");
}

void loop() {
  while (MySerial.available()) {
    char c = MySerial.read();

    // Mulai kumpulkan hanya dari '{'
    if (c == '{') {
      buffer = "{";
      receiving = true;
      continue;
    }

    if (!receiving) continue;

    // Hanya terima karakter printable + newline
    if (c >= 32 && c <= 126) {
      buffer += c;
    }

    // Selesai saat ketemu '}'
    if (c == '}') {
      receiving = false;

      Serial.println("RAW: " + buffer);

      // Validasi dasar: harus ada key-key penting
      if (buffer.indexOf("\"temp\"") < 0 ||
          buffer.indexOf("\"ph\"")   < 0 ||
          buffer.indexOf("\"tds\"")  < 0 ||
          buffer.indexOf("\"turb\"") < 0) {
        Serial.println("JSON incomplete, skip");
        buffer = "";
        receiving = false;
        continue;
      }

      StaticJsonDocument<256> doc;
      DeserializationError error = deserializeJson(doc, buffer);

      if (!error) {
        float temp = doc["temp"];
        float ph = doc["ph"];
        int tds = doc["tds"];
        int turb = doc["turb"];
        const char* status = doc["status"];

        Serial.println("===== PARSED DATA =====");
        Serial.print("Temp: ");
        Serial.println(temp);
        Serial.print("pH: ");
        Serial.println(ph);
        Serial.print("TDS: ");
        Serial.println(tds);
        Serial.print("Turbidity: ");
        Serial.println(turb);
        Serial.print("Status: ");
        Serial.println(status);
        Serial.println("=======================");

        bool sent = postTelemetry(temp, ph, tds, turb, status);
        Serial.println(sent ? "Telemetry sent to backend" : "Telemetry send failed");
      } else {
        Serial.print("JSON parse failed: ");
        Serial.println(error.c_str());
      }

      buffer = "";
    }
  }
}
