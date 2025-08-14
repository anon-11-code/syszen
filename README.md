# SysZen

Minimalist maintenance & optimization tool for **Ubuntu** and **Debian** servers.  
Designed for POS systems, kiosks, and lightweight server environments where stability and responsiveness are critical.

---

## Features
- Cleans unused packages & APT cache
- Removes orphaned dependencies
- Trims system logs to the last 7 days
- Deletes crash dumps
- Installs essential monitoring & performance tools
- Applies a latency-optimized performance profile
- Enables unattended security updates
- Sets up Fail2Ban to protect from brute-force attacks

---

## Dependencies

SysZen installs the following tools automatically:
- [`htop`](https://htop.dev) – interactive process viewer
- [`iotop`](https://linux.die.net/man/1/iotop) – disk I/O monitor
- [`iftop`](https://www.ex-parrot.com/~pdw/iftop/) – network usage monitor
- [`ncdu`](https://dev.yorhel.nl/ncdu) – disk usage analyzer
- [`multitail`](https://www.vanheusden.com/multitail/) – multiple log file viewer
- [`tuned`](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/power_management_guide/tuned) – system tuning tool
- [`unattended-upgrades`](https://wiki.debian.org/UnattendedUpgrades) – automatic security updates
- [`fail2ban`](http://www.fail2ban.org/) – intrusion prevention

---

## Installation

Clone the repository:
```bash
git clone https://github.com/anon-11-code/syszen.git
cd syszen
chmod +x syszen.sh
./syszen.sh

It will:

Update packages

Remove unused packages & cache

Clean logs

Install & configure tools

Optimize performance settings

License

MIT License – free to use, modify, and distribute.
