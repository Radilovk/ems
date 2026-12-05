// XEMS Actiwear sniffer — finds what the XBody Actiwear G2 pack sends over Wi-Fi when its tablet is gone
// (docs/xems-actiwear.md, step 3). Board: Seeed XIAO ESP32-C5 (2.4 + 5 GHz); also builds for ESP32-S3 / C6
// (2.4 GHz only). Listen only: it never transmits.
//
// Use: flash, open the USB serial (115200; on Android "Serial USB Terminal" over OTG), wait ~20 s with the pack
// OFF (the board learns every device already around), then switch the pack ON. Lines marked NEW are devices that
// appeared after that — the pack. PROBE lines carry the network name it is looking for.
//   NEW  aa:bb:cc:dd:ee:ff ch 6 rssi -40 oui aa:bb:cc
//   PROBE aa:bb:cc:dd:ee:ff ch 6 rssi -40 ssid "XBody-1234"   (empty ssid = wildcard probe)
//   DATA aa:bb:cc:dd:ee:ff -> 11:22:33:44:55:66 bssid 11:22:33:44:55:66 ch 6   (it still talks to an AP)
// Command over serial: "c N" = stay on channel N (stop hopping), "h" = hop again, "r" = forget the learned list.
#include <WiFi.h>
#include "esp_wifi.h"

static const uint8_t CH24[] = {1, 6, 11, 2, 3, 4, 5, 7, 8, 9, 10, 12, 13};
#if SOC_WIFI_SUPPORT_5G
static const uint8_t CH5[] = {36, 40, 44, 48, 52, 56, 60, 64, 100, 104, 108, 112, 116, 120, 124, 128, 132, 136, 140,
                              144, 149, 153, 157, 161, 165};
#endif
static const int LEARN_MS = 20000, DWELL_MS = 250, MAX_DEV = 256;

struct Dev { uint8_t mac[6]; bool fresh; uint32_t probes; };
static Dev devs[MAX_DEV];
static volatile int ndev = 0;
static volatile uint8_t curCh = 1;
static uint32_t learnUntil;
static bool hopping = true;

// The radio callback runs in the Wi-Fi task: copy into a ring, print in loop().
struct Ev { uint8_t kind, ch; int8_t rssi; uint8_t a[6], b[6], c[6]; char ssid[33]; };
static Ev ring[64];
static volatile uint16_t rHead = 0, rTail = 0;

static int findOrAdd(const uint8_t *m, bool *added) {
  *added = false;
  for (int i = 0; i < ndev; i++) if (!memcmp(devs[i].mac, m, 6)) return i;
  if (ndev >= MAX_DEV) return -1;
  memcpy(devs[ndev].mac, m, 6);
  devs[ndev].fresh = millis() > learnUntil;
  devs[ndev].probes = 0;
  *added = true;
  return ndev++;
}

static void push(const Ev &e) {
  uint16_t n = (rHead + 1) % 64;
  if (n == rTail) return;  // full: drop
  ring[rHead] = e;
  rHead = n;
}

static void IRAM_ATTR onPkt(void *buf, wifi_promiscuous_pkt_type_t type) {
  const wifi_promiscuous_pkt_t *p = (const wifi_promiscuous_pkt_t *)buf;
  const uint8_t *f = p->payload;
  int len = p->rx_ctrl.sig_len;
  if (len < 24) return;
  uint8_t fc0 = f[0], ftype = (fc0 >> 2) & 3, sub = fc0 >> 4, fc1 = f[1];
  const uint8_t *a1 = f + 4, *a2 = f + 10, *a3 = f + 16;
  if (a2[0] & 1) return;  // group source: not a device
  bool added;
  int i = findOrAdd(a2, &added);
  Ev e;
  memset(&e, 0, sizeof e);
  e.ch = curCh;
  e.rssi = p->rx_ctrl.rssi;
  memcpy(e.a, a2, 6);
  if (added && i >= 0 && devs[i].fresh) { e.kind = 'N'; push(e); }
  if (i < 0 || !devs[i].fresh) return;  // only the newcomers matter
  if (ftype == 0 && sub == 4) {  // probe request: SSID element at +24
    if (len >= 26 && f[24] == 0) {
      int sl = f[25] > 32 ? 32 : f[25];
      if (26 + sl <= len) memcpy(e.ssid, f + 26, sl);
    }
    if (devs[i].probes++ % 20 == 0 || e.ssid[0]) { e.kind = 'P'; push(e); }
  } else if (ftype == 2) {  // data: who it talks to
    memcpy(e.b, a1, 6);
    // ToDS (bit 0): bssid = addr1; FromDS: bssid = addr2; neither: addr3
    memcpy(e.c, (fc1 & 1) ? a1 : (fc1 & 2) ? a2 : a3, 6);
    e.kind = 'D';
    push(e);
  } else if (ftype == 0 && (sub == 0 || sub == 11)) {  // assoc / auth request: the network it joins
    memcpy(e.b, a1, 6);
    memcpy(e.c, a3, 6);
    e.kind = sub == 0 ? 'A' : 'U';
    push(e);
  }
}

static void mac(const uint8_t *m) { Serial.printf("%02x:%02x:%02x:%02x:%02x:%02x", m[0], m[1], m[2], m[3], m[4], m[5]); }

static void setCh(uint8_t ch) {
  esp_wifi_set_channel(ch, WIFI_SECOND_CHAN_NONE);
  curCh = ch;
}

void setup() {
  Serial.begin(115200);
  delay(1500);
  WiFi.mode(WIFI_STA);
  WiFi.disconnect();
#if SOC_WIFI_SUPPORT_5G
  esp_wifi_set_band_mode(WIFI_BAND_MODE_AUTO);
#endif
  wifi_promiscuous_filter_t flt = {.filter_mask = WIFI_PROMIS_FILTER_MASK_MGMT | WIFI_PROMIS_FILTER_MASK_DATA};
  esp_wifi_set_promiscuous_filter(&flt);
  esp_wifi_set_promiscuous_rx_cb(&onPkt);
  esp_wifi_set_promiscuous(true);
  learnUntil = millis() + LEARN_MS;
  Serial.println("XEMS Actiwear sniffer. Pack OFF now; learning what is around for 20 s...");
}

void loop() {
  static uint32_t next = 0;
  static int idx = 0;
  static bool told = false;
  if (!told && millis() > learnUntil) {
    Serial.printf("Learned %d devices. Switch the pack ON now.\n", (int)ndev);
    told = true;
  }
  if (hopping && millis() > next) {
#if SOC_WIFI_SUPPORT_5G
    int n = sizeof CH24 + sizeof CH5;
    setCh(idx < (int)sizeof CH24 ? CH24[idx] : CH5[idx - sizeof CH24]);
#else
    int n = sizeof CH24;
    setCh(CH24[idx]);
#endif
    idx = (idx + 1) % n;
    next = millis() + DWELL_MS;
  }
  while (rTail != rHead) {
    Ev e = ring[rTail];
    rTail = (rTail + 1) % 64;
    switch (e.kind) {
      case 'N': Serial.print("NEW  "); mac(e.a); Serial.printf(" ch %d rssi %d oui %02x:%02x:%02x\n", e.ch, e.rssi, e.a[0], e.a[1], e.a[2]); break;
      case 'P': Serial.print("PROBE "); mac(e.a); Serial.printf(" ch %d rssi %d ssid \"%s\"\n", e.ch, e.rssi, e.ssid); break;
      case 'D': Serial.print("DATA "); mac(e.a); Serial.print(" -> "); mac(e.b); Serial.print(" bssid "); mac(e.c); Serial.printf(" ch %d\n", e.ch); break;
      default:  Serial.printf("%s ", e.kind == 'A' ? "ASSOC" : "AUTH"); mac(e.a); Serial.print(" -> "); mac(e.b); Serial.print(" bssid "); mac(e.c); Serial.printf(" ch %d\n", e.ch); break;
    }
  }
  if (Serial.available()) {
    String s = Serial.readStringUntil('\n');
    s.trim();
    if (s.startsWith("c ")) { hopping = false; setCh(s.substring(2).toInt()); Serial.printf("Fixed on ch %d\n", (int)curCh); }
    else if (s == "h") { hopping = true; Serial.println("Hopping"); }
    else if (s == "r") { ndev = 0; learnUntil = millis() + LEARN_MS; told = false; Serial.println("Relearning 20 s"); }
  }
}
