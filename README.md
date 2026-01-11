# Arduino ISP for ATtiny Programming

Turn any Arduino into an ISP (In-System Programmer) to flash ATtiny and other AVR microcontrollers.

## Quick Start

```bash
make upload          # Upload ISP firmware to Mega 2560
# Wire your target chip (see pinout below)
# Use examples/*.ini in your target project
```

## Supported Boards

### Programmer Boards

| Board | Command | MOSI | MISO | SCK | RESET |
|-------|---------|------|------|-----|-------|
| **Mega 2560** | `make upload` | 51 | 50 | 52 | 10 |
| **Uno/Nano** | `make upload-uno` / `make upload-nano` | 11 | 12 | 13 | 10 |
| **Leonardo** | `make upload-leonardo` | ICSP-4 | ICSP-1 | ICSP-3 | 10 |

❌ **Not supported:** ESP8266, ESP32, ARM-based boards

### Target Chips (AVR only)

✅ ATtiny: 25, 45, 85, 24, 44, 84, 13, 2313, 4313  
✅ ATmega: 328P, 168, 8, 16, 32  
✅ Other AVR chips with ISP support

## Wiring

**Mega 2560 → ATtiny85 example:**

```
Mega Pin 51 (MOSI) → ATtiny Pin 5
Mega Pin 50 (MISO) → ATtiny Pin 6
Mega Pin 52 (SCK)  → ATtiny Pin 7
Mega Pin 10 (RST)  → ATtiny Pin 1 (RESET)
Mega 5V            → ATtiny Pin 8 (VCC)
Mega GND           → ATtiny Pin 4 (GND)
```

**ATtiny85 Pinout:**
```
    ┌─────┐
RST ┤1   8├ VCC
 A3 ┤2   7├ SCK
 A2 ┤3   6├ MISO
GND ┤4   5├ MOSI
    └─────┘
```

## Programming Target Chips

### 1. Create Target Project

```bash
mkdir my-attiny-project && cd my-attiny-project
pio init
```

### 2. Copy Configuration

```bash
# Copy the config for your target chip (e.g., attiny85):
cat ../arduino-isp-platformio/examples/targets.ini | sed -n '/\[env:attiny85\]/,/^$/p' >> platformio.ini

# Or manually copy the [env:attiny85] section from examples/targets.ini
# Adjust upload_port for your OS
```

### 3. Flash Your Code

```bash
pio run -t upload    # Upload code
pio run -t fuses     # Set fuses (if configured)
```

## Testing

### Visual Check (Optional LEDs)

Connect LEDs with 220Ω resistors to programmer board:
- **Pin 9**: Heartbeat (pulsing = ISP active)
- **Pin 8**: Error (should be OFF)
- **Pin 7**: Programming (flashes during upload)

### Self-Test (Mega 2560 only)

```bash
# 1. Connect jumper: Pin 10 → RESET
# 2. Run test
make test
# 3. Remove jumper
```

## Configuration Files

| File | Purpose |
## Configuration Files

| File | Purpose |
|------|---------|
| `platformio.ini` | Programmer board configurations (Mega, Uno, Nano, Leonardo) |
| `examples/targets.ini` | All target chip configurations (ATtiny, ATmega) |
| `test_isp.ini` | Self-test configuration (Mega 2560) |
| Command | Description |
|---------|-------------|
| `make upload` | Upload to Mega 2560 (default) |
| `make upload-uno` | Upload to Arduino Uno |
| `make upload-nano` | Upload to Arduino Nano |
| `make upload-leonardo` | Upload to Arduino Leonardo |
| `make test` | Self-test ISP (Mega only, requires jumper) |
| `make monitor` | Open serial monitor (19200 baud) |
| `make clean` | Clean build artifacts |

## Customization

### Change RESET Pin

Edit `src/main.cpp`:
```cpp
#define RESET     10  // Change to any digital pin
```

### Add New Target Chip

### Add New Target Chip

1. Check available boards: `pio boards atmelavr`
2. Add a new `[env:*]` section in `examples/targets.ini`
3. Set `board`, `board_build.f_cpu`, and fuses
4. Keep `upload_protocol = custom` and ISP settings

| Issue | Solution |
|-------|----------|
| "Device signature incorrect" | Check wiring, verify target chip type in platformio.ini |
| "Not in sync" errors | Verify upload_port, check baud rate (19200), reset programmer |
| Error LED lit (pin 8) | Check SPI connections (MOSI/MISO/SCK/RESET), verify common ground |
| No heartbeat LED | ISP firmware not uploaded or programmer not powered |

## Requirements

- PlatformIO Core or IDE
- Arduino board (Mega 2560, Uno, Nano, or Leonardo)
- AVR target chip
- Jumper wires
- (Optional) LEDs + resistors for status

## License

Based on ArduinoISP by Randall Bohn, BSD licensed.

## Resources

- [PlatformIO ATtiny Platform](https://docs.platformio.org/en/latest/platforms/atmelavr.html)
- [AVR Fuse Calculator](https://www.engbedded.com/fusecalc/)
- [ATtinyCore](https://github.com/SpenceKonde/ATTinyCore)
