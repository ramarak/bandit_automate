#!/bin/bash
# Author: ramarak

# Colores ANSI
BLUE='\033[0;34m'
GREEN='\033[0;32m'
GRAY='\033[0;90m'
NC='\033[0m' # Reset (No Color) para que el color no se "derrame" al resto de tu terminal

# =============================================

hst="bandit.labs.overthewire.org"
prt="2220"
out_file="bandit_passwords.txt"

# Limpia el archivo al iniciar para no duplicar líneas en cada ejecución
: > "$out_file"

run_bandit() {
    local level="$1"
    local pass="$2"
    local cmd="$3"

    sshpass -p "$pass" ssh -q \
        -o StrictHostKeyChecking=no \
        -o LogLevel=QUIET \
        -p "$prt" "bandit${level}@${hst}" "$cmd" | tr -d '\r\n'
}

save_pass() {
    local level="$1"
    local pass="$2"

    # Solo guarda si la contraseña no está vacía
    if [[ -n "$pass" ]]; then
        echo "bandit${level}:${pass}" >> "$out_file"
    fi
}

# ===== Nivel 0 -> 1 =====
echo -e "${BLUE}[*] Resolviendo bandit0...${NC}"
pw0="bandit0"
pw1=$(run_bandit 0 "$pw0" "cat readme | tail -n 2 | awk 'NF {print \$NF}'")
echo -e "[+] ${GRAY}Pass bandit1: ${GREEN}$pw1${NC}"
save_pass 1 "$pw1"

# ===== Nivel 1 -> 2 =====
echo -e "${BLUE}[*] Resolviendo bandit1...${NC}"
pw2=$(run_bandit 1 "$pw1" "cat \$(pwd)/-")
echo -e "[+] ${GRAY}Pass bandit2: ${GREEN}$pw2${NC}"
save_pass 2 "$pw2"

# ===== Nivel 2 -> 3 =====
echo -e "${BLUE}[*] Resolviendo bandit2...${NC}"
pw3=$(run_bandit 2 "$pw2" "cat \$(pwd)/*")
echo -e "[+] ${GRAY}pass bandit3: ${GREEN}$pw3${NC}"
save_pass 3 "$pw3"

# ===== Nivel 3 -> 4 =====
echo -e "${BLUE}[*] Resolviendo bandit3...${NC}"
pw4=$(run_bandit 3 "$pw3" "cat inhere/...Hiding-From-You")
echo -e "[+] ${GRAY}pass bandit4: ${GREEN}$pw4${NC}"
save_pass 4 "$pw4"

# ===== Nivel 4 -> 5 ====
echo -e "${BLUE}[*] Resolviendo bandit4...${NC}"
pw5=$(run_bandit 4 "$pw4" "file inhere/* | grep 'ASCII' | cut -d: -f1 | xargs cat")
echo -e "[+] ${GRAY}pass bandit5: ${GREEN}$pw5${NC}"
save_pass 5 "$pw5"

# ===== Nivel 5 -> 6 =====
echo -e "${BLUE}[*] Resolviendo bandit5...${NC}"
pw6=$(run_bandit 5 "$pw5" "find inhere/ -type f -size 1033c ! -executable | xargs cat | awk '{print $1}' | xargs")
echo -e "[+] ${GRAY}pass bandit6: ${GREEN}$pw6${NC}"
save_pass 6 "$pw6"

# ===== Nivel 6 -> 7 =====
echo -e "${BLUE}[*] Resolviendo bandit6...${NC}"
pw7=$(run_bandit 6 "$pw6" "find / -user bandit7 -group bandit6 -size 33c 2>/dev/null | xargs cat")
echo -e "[+] ${GRAY}pass bandit7: ${GREEN}$pw7${NC}"
save_pass 7 "$pw7"

# ===== Nivel 7 -> 8 =====
echo -e "${BLUE}[*] Resolviendo bandit7...${NC}"
pw8=$(run_bandit 7 "$pw7" "grep \"millionth\" data.txt | awk 'NF {print \$NF}'")
echo -e "[+] ${GRAY}pass bandit8: ${GREEN}$pw8${NC}"
save_pass 8 "$pw8"

# ===== Nivel 8 -> 9 =====
echo -e "${BLUE}[*] Resolviendo bandit8...${NC}"
pw9=$(run_bandit 8 "$pw8" "cat data.txt | sort | uniq -u")
echo -e "[+] ${GRAY}pass bandit9: ${GREEN}$pw9${NC}"
save_pass 9 "$pw9"

# ===== Nivel 9 -> 10 =====
echo -e "${BLUE}[*] Resolviendo bandit9...${NC}"
pw10=$(run_bandit 9 "$pw9" "strings data.txt | grep '^====' | tail -n 1 | awk 'NF {print \$NF}'")
echo -e "[+] ${GRAY}pass bandit10: ${GREEN}$pw10${NC}"
save_pass 10 "$pw10"

# ===== Nivel 10 -> 11 =====
echo -e "${BLUE}[*] Resolviendo bandit10...${NC}"
pw11=$(run_bandit 10 "$pw10" "cat data.txt | base64 -d | awk '{print \$4}'")
echo -e "[+] ${GRAY}pass bandit11: ${GREEN}$pw11${NC}"
save_pass 11 "$pw11"

