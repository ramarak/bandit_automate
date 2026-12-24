============= ES =============

# bandit_automate

Script en Bash para automatizar la conexión SSH, ejecución de comandos y encadenamiento de credenciales en el wargame Bandit de OverTheWire.

## Características

- Conexión SSH automatizada y silenciosa mediante `sshpass`.
- Ejecución encadenada de niveles pasando la contraseña obtenida al siguiente comando.
- Almacenamiento de credenciales en formato grepeable (`usuario:contraseña`) en `bandit_passwords.txt`.
- Salida en terminal con colores ANSI para facilitar la lectura.

## Requisitos

- `bash`
- `openssh`
- `sshpass`

Instalación en Arch Linux:

    sudo pacman -S sshpass

Instalación en Debian / Ubuntu:

    sudo apt update && sudo apt install -y sshpass

## Uso

1. Dar permisos de ejecución al script:

       chmod +x bandit_auto.sh

2. Ejecutar:

       ./bandit_auto.sh

3. Consultar una contraseña específica en el archivo generado:

       grep "^bandit1:" bandit_passwords.txt | cut -d: -f2

## Notas

Este proyecto tiene fines exclusivamente educativos y de automatización personal.

============= EN =============

# bandit_automate

Bash script to automate SSH connections, command execution, and credential chaining for the OverTheWire Bandit wargame.

## Features

- Automated and quiet SSH connections using `sshpass`.
- Chained level execution passing each retrieved password to the next level.
- Greppable credential storage (`user:password`) in `bandit_passwords.txt`.
- ANSI color-coded terminal output for readability.

## Requirements

- `bash`
- `openssh`
- `sshpass`

Install on Arch Linux:

    sudo pacman -S sshpass

Install on Debian / Ubuntu:

    sudo apt update && sudo apt install -y sshpass

## Usage

1. Grant execution permissions to the script:

       chmod +x bandit_auto.sh

2. Run the script:

       ./bandit_auto.sh

3. Query a specific password from the generated file:

       grep "^bandit1:" bandit_passwords.txt | cut -d: -f2

## Notes

This project is intended solely for educational purposes and personal automation.

