#!/bin/bash

# Cal.com Service Setup Script
# Run with: sudo bash setup-calcom-service.sh

set -e

echo "=== Cal.com Service Setup ==="

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root (sudo bash setup-calcom-service.sh)"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${YELLOW}Step 1: Copying Apache virtual host configuration...${NC}"
cp "$SCRIPT_DIR/cal.defintek.io-le-ssl.conf" /etc/apache2/sites-available/
echo -e "${GREEN}✓ Apache config copied${NC}"

echo -e "${YELLOW}Step 2: Enabling required Apache modules...${NC}"
a2enmod proxy proxy_http proxy_wstunnel rewrite headers ssl
echo -e "${GREEN}✓ Apache modules enabled${NC}"

echo -e "${YELLOW}Step 3: Enabling cal.defintek.io site...${NC}"
a2ensite cal.defintek.io-le-ssl.conf
echo -e "${GREEN}✓ Site enabled${NC}"

echo -e "${YELLOW}Step 4: Testing Apache configuration...${NC}"
apache2ctl configtest
echo -e "${GREEN}✓ Apache config valid${NC}"

echo -e "${YELLOW}Step 5: Installing systemd service...${NC}"
cp "$SCRIPT_DIR/calcom.service" /etc/systemd/system/
systemctl daemon-reload
echo -e "${GREEN}✓ Systemd service installed${NC}"

echo -e "${YELLOW}Step 6: Enabling calcom service to start on boot...${NC}"
systemctl enable calcom.service
echo -e "${GREEN}✓ Service enabled${NC}"

echo -e "${YELLOW}Step 7: Reloading Apache...${NC}"
systemctl reload apache2
echo -e "${GREEN}✓ Apache reloaded${NC}"

echo ""
echo -e "${GREEN}=== Setup Complete ===${NC}"
echo ""
echo "Next steps:"
echo "1. Build and start Cal.com:"
echo "   cd $SCRIPT_DIR"
echo "   docker-compose build"
echo "   sudo systemctl start calcom"
echo ""
echo "2. Check status:"
echo "   sudo systemctl status calcom"
echo "   docker-compose ps"
echo ""
echo "3. View logs:"
echo "   docker-compose logs -f"
echo ""
echo "Cal.com will be available at: https://cal.defintek.io"
echo "Port: 3055 (主機和容器都使用 3055)"

