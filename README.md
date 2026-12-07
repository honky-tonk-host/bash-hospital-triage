# Hospital emergency triage in Bash

Bash scripts on Linux that manage the waiting list of a hospital emergency department. Lab project from my ASIX course (Network Systems Administration) at La Salle Gràcia, Barcelona.

## `readPacientes.sh`: the waiting-room screen

Every 2 seconds the script reads `pacientes.txt` (one patient per line: name, surname, age, ID, waiting time in seconds, priority) and refreshes the screen until a key is pressed.

- **Priority rules:**
  - Under 20 years old and waiting more than 30 minutes → priority goes up one level (never above 1).
  - Over 99 years old → priority 2 at most.
- **Normal mode:** shows every patient sorted by priority (`sort -k 6 -n`), with priority 1 at the top.
- **Emergency mode:** if there are **more than 3 patients with priority 1**, the script writes them to `urgentes.txt` and the doctors only see that list. It stays active until there are no urgent patients left, then `urgentes.txt` is deleted and the normal list comes back.
- The source file is never changed: the results are rebuilt from `pacientes.txt` on every loop.

```bash
bash readPacientes.sh
```

## `searchSpeciality.sh`: search by speciality

Asks for a speciality (`uci`, `pediatria`, `traumatologia`, `surgery`) and lists the patients in that speciality from `pacientes_esp.txt`, sorted by priority. The search uses `grep " $especialidad$"`, anchored to the end of the line, so it only matches the speciality column.

```bash
bash searchSpeciality.sh
```

## Files

| File | Contents |
|---|---|
| `readPacientes.sh` | Main screen with priority rules and emergency mode |
| `searchSpeciality.sh` | Search by speciality |
| `pacientes.txt` / `pacientes_esp.txt` | Test data (fictional patients) |
| `screenshots.pdf` | Screenshots of each test case |

## Skills

Bash · Linux · `while read` loops · `if` conditions · `grep`, `sort`, `wc` · redirection and pipes
