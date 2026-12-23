# Övning 3: AV/EDR malware test i Windows

Skripten testar om antivirus reagerar på EICAR, en ofarlig testfil som
antivirusprogram ska känna igen som ett virus.

## Filer

- `av-test.py` kontrollerar operativsystemet, beräknar SHA-256, skapar
  testfilen i Hämtade filer och kollar i upp till 60 sekunder om den tas bort.
- `get-telemetry.ps1` visar de senaste händelserna 1116 (hot upptäckt) och
  1117 (åtgärd vidtagen) från Windows Defenders logg.

## Så kör du

Kräver Windows, Python 3 och ett aktivt antivirus.

    python av-test.py
    powershell -ExecutionPolicy Bypass -File .\get-telemetry.ps1

Kör inte testet på en jobb- eller skoldator, eftersom det kan utlösa larm.

## Resultat

- **Hotnamn:** Virus:DOS/EICAR_Test_File
- **Åtgärd:** Karantän
- **Upptäckt (1116):** 2026-12-23 14:58:36, av skydd i realtid
- **Åtgärdat (1117):** 2026-12-23 14:59:16
- **SHA-256:** 275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f
- - **Skärmdump:** [dump.png](dump.png)

## Felsökning

Först låg filen kvar trots att Defenders realtidsskydd var på. En manuell
skanning hittade den direkt. När jag tillfälligt stängde av Smart App Control
blockerades filen redan vid första kontrollen, efter 3 sekunder, och Windows
visade en varning efter ungefär 10 sekunder. För säkerhets skull väntar skriptet
nu upp till 60 sekunder i stället för 5.

## AI-stöd

Claude hjälpte till med kod, felsökning och README. Jag har kört och testat
skripten i Windows.
