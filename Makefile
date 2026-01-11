# Arduino ISP for ATtiny Programming
# Uses Arduino Mega 2560 as ISP programmer

.PHONY: help upload upload-uno upload-nano upload-leonardo clean monitor test

# Default target
help:
	@echo "Arduino ISP - PlatformIO Makefile"
	@echo ""
	@echo "Programmer boards:"
	@echo "  make upload           - Upload to Mega 2560 (default)"
	@echo "  make upload-uno       - Upload to Arduino Uno"
	@echo "  make upload-nano      - Upload to Arduino Nano"
	@echo "  make upload-leonardo  - Upload to Arduino Leonardo"
	@echo ""
	@echo "Testing:"
	@echo "  make test             - Self-test ISP (Mega only, requires jumper wire)"
	@echo "  make monitor          - Open serial monitor"
	@echo ""
	@echo "Other:"
	@echo "  make clean            - Clean build artifacts"
	@echo "  make help             - Show this help message"

# Upload to different programmer boards
upload:
	pio run -e megaatmega2560 -t upload

upload-uno:
	pio run -e uno -t upload

upload-nano:
	pio run -e nano -t upload

upload-leonardo:
	pio run -e leonardo -t upload

# Self-test (Mega 2560 only)
# IMPORTANT: Connect Pin 10 → RESET before running
test:
	@echo "⚠️  Connect jumper wire: Pin 10 → RESET"
	@echo "Press Enter to continue, Ctrl+C to cancel..."
	@read dummy
	pio run -c test_isp.ini -t upload
	@echo ""
	@echo "✅ Test complete. Remove jumper wire now!"

# Open serial monitor
monitor:
	pio device monitor -b 19200

# Clean build files
clean:
	pio run -t clean
