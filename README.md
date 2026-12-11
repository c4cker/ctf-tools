# Herramientas para el CTF CyberSecTuc

La mayoría de los retos se resuelven **solo con el navegador**. Instalar algo es opcional: sirve para los retos con archivos `.py`, capturas `.pcap` o el repo git.

## Sin instalar nada

| Herramienta | Para qué |
|---|---|
| [CyberChef](https://gchq.github.io/CyberChef/) | Base64, hex, César, XOR, Vigenère, detectar qué es un archivo |
| DevTools del navegador (F12) | Código de la página, cookies, pedidos |
| [jwt.io](https://jwt.io) | Leer y armar tokens JWT |
| [jimpl.com](https://jimpl.com) | Metadatos (EXIF) de fotos |
| [Google Colab](https://colab.research.google.com) | Correr Python sin instalarlo (pide cuenta de Google) |
| Bloc de notas + Ctrl+F | Buscar en logs |

## Instalar (Python, Git, Wireshark)

Leé el script antes de correrlo: son pocas líneas y solo usan el gestor de paquetes del sistema.

**Windows** (PowerShell, usa `winget`):

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

**Linux / macOS** (usa `apt`, `dnf`, `pacman` o `brew`):

```sh
sh install.sh
```

Si no usás git todavía, bajá el repo con **Code > Download ZIP**.

## Cuánto ocupa

Windows, versiones de `winget` a diciembre 2026. Descarga medida sobre el instalador; disco y RAM aproximados:

| Programa | Descarga | En disco | RAM en uso |
|---|---|---|---|
| Python 3.13 | 29 MB | ~150 MB | < 50 MB al correr un script |
| Git 2.56 (con Git Bash) | 72 MB | ~400 MB | < 50 MB |
| Wireshark 4.6 | 77 MB | ~250 MB | ~150-300 MB con una captura chica abierta |
| **Total** | **~180 MB** | **~800 MB** | |

En Linux suele ocupar menos: Python y Git ya vienen en muchas distros, y Wireshark con sus dependencias suma ~100-300 MB según lo que ya tengas.

No hace falta máquina virtual, WSL ni VS Code. Los retos no piden librerías extra de Python.
