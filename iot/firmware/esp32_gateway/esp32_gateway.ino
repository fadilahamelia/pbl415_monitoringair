#include <ArduinoJson.h>

HardwareSerial MySerial(2);

String buffer = "";
bool receiving = false;

void setup() {
  Serial.begin(115200);
  MySerial.begin(4800, SERIAL_8N1, 16, 17);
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
      } else {
        Serial.print("JSON parse failed: ");
        Serial.println(error.c_str());
      }

      buffer = "";
    }
  }
}
