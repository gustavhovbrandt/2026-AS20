

#!/bin/bash
# script.sh - Informationsinsamling i Linux (Övning 0)
# Samlar info om användare, system, hårdvara och nätverk.

echo "========================================="
echo "   RECON-SKRIPT  -  $(date '+%Y-%m-%d %H:%M')"
echo "========================================="

echo ""
echo "===== ANVÄNDARE ====="
echo "Inloggad som: $USER"
echo "Användare med skal:"
cat /etc/passwd | grep "sh$"
id

echo ""
echo "===== PROGRAM/SYSTEM ====="
uname -a
cat /etc/os-release | grep "PRETTY_NAME"

echo ""
echo "===== HÅRDVARA ====="
lscpu | grep "Model name"
free -h

echo ""
echo "===== NÄTVERK ====="
echo "--- IP-adresser ---"
hostname -I
ip a | grep "inet "

echo "--- Gränssnitt ---"
ip link show

echo "--- Default gateway ---"
ip route | grep "default"

echo "--- DNS-server ---"
cat /etc/resolv.conf | grep "nameserver"

echo "--- ARP-tabell ---"
ip neigh

echo "--- Öppna portar ---"
ss -tulpn

echo "--- Test av internetanslutning ---"
ping -c 4 8.8.8.8
#!/bin/bash
# script.sh - Informationsinsamling i Linux (Övning 0)
# Samlar info om användare, system, hårdvara och nätverk.

echo "========================================="
echo "   RECON-SKRIPT  -  $(date '+%Y-%m-%d %H:%M')"
echo "========================================="

echo ""
echo "===== ANVÄNDARE ====="
echo "Inloggad som: $USER"
echo "Användare med skal:"
cat /etc/passwd | grep "sh$"
id

echo ""
echo "===== PROGRAM/SYSTEM ====="
uname -a
cat /etc/os-release | grep "PRETTY_NAME"

echo ""
echo "===== HÅRDVARA ====="
lscpu | grep "Model name"
free -h

echo ""
echo "===== NÄTVERK ====="
echo "--- IP-adresser ---"
hostname -I
ip a | grep "inet "

echo "--- Gränssnitt ---"
ip link show

echo "--- Default gateway ---"
ip route | grep "default"

echo "--- DNS-server ---"
cat /etc/resolv.conf | grep "nameserver"

echo "--- ARP-tabell ---"
ip neigh

echo "--- Öppna portar ---"
ss -tulpn

echo "--- Test av internetanslutning ---"
ping -c 4 8.8.8.8
ping -c 4 127.0.0.1

echo ""
echo "===== KLART ====="

