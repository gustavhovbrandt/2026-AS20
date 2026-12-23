import hashlib
import platform
import sys
import time
from pathlib import Path

# 1. Kontrollera operativsystemet
system = platform.system()

if system == "Windows":
    print("[*] Windows upptäckt. Skriptet fortsätter.")
elif system == "Linux":
    print("[!] Linux upptäckt. Detta skript är avsett för Windows.")
    sys.exit(1)
elif system == "Darwin":
    print("[!] macOS upptäckt. Detta skript är avsett för Windows.")
    sys.exit(1)
else:
    print(f"[!] Okänt operativsystem ({system}). Avbryter.")
    sys.exit(1)

# 2. EICAR är en ofarlig teststräng som antivirus ska reagera på
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# 3. Beräkna SHA-256 och skriv ut en länk till VirusTotal
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256: {sha256_hash}")
print(f"[*] VirusTotal: https://www.virustotal.com/gui/file/{sha256_hash}")

# 4. Skapa testfilen i Hämtade filer, utanför Git-repot
filnamn = Path.home() / "Downloads" / "AV-TEST-NOT-DANGEROUS.txt"

try:
    with open(filnamn, "w", encoding="utf-8") as f:
        f.write(eicar_str)
    print(f"[*] Testfilen skapades: {filnamn}")
except OSError as e:
    print(f"[!] Testfilen kunde inte skapas: {e}")
    sys.exit(1)

# 5. Kontrollera filen var tredje sekund, i högst en minut
max_tid = 60
start = time.time()
print(f"[*] Väntar på antivirus i högst {max_tid} sekunder...")

while True:
    time.sleep(3)
    tid = round(time.time() - start)

    try:
        with open(filnamn, "r", encoding="utf-8") as f:
            fil_innehall = f.read()
    except OSError as e:
        print(f"[+] Filen kunde inte läsas efter {tid} sekunder: {e}")
        print("[+] Antivirus har troligen tagit bort eller blockerat filen.")
        break

    if fil_innehall != eicar_str:
        print("[!] Filen finns kvar, men innehållet har ändrats.")
        break

    if tid >= max_tid:
        print(f"[!] Filen finns kvar efter {tid} sekunder.")
        print("[!] Realtidsskyddet har inte reagerat.")
        break

# 6. Kontrollera om filen finns kvar och går att läsa
try:
    with open(filnamn, "r", encoding="utf-8") as f:
        fil_innehall = f.read()

    if fil_innehall == eicar_str:
        print("[!] Filen finns kvar. Antivirus har inte reagerat.")
    else:
        print("[!] Filen finns kvar, men innehållet har ändrats.")
except OSError as e:
    print(f"[+] Filen kunde inte läsas: {e}")
    print("[+] Antivirus har troligen tagit bort eller blockerat filen.")