# Securitate Server Linux: Firewall (iptables) + Fail2Ban
Acest document conține toate comenzile și explicațiile necesare pentru a securiza un server Linux cu **firewall strict via `iptables`** și **protecție anti-brute-force cu `Fail2Ban`**.

**Port SSH personalizat:** `2001`
**Porturi web deschise:** `80` (HTTP), `443` (HTTPS)

1. Eliminare firewall preinstalat (UFW)
```bash
apt purge ufw
```

# IPtables va veni deobicei preinstalat pe majoritatea mașinilor, deci nu mai trebuie instalat.

2. Se poate verifica dacă sunt anumite reguli deja definite
```bash
iptables -L
```

3. Setăm prima regulă de permitere a traficului intern al sistemului (Permitem loopback):
```bash
iptables -A INPUT -i lo -j ACCEPT
```

4. Permitem sesiunile stabilite, pachetele care fac parte din conexiuni existent (adică noi după ce ne-am conectat cu SSH)
```bash
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
```

**FOARTE IMPORTANT**
5. Permite accesul p SSH pe portul 2001 sau pe ce port se doreste (ex.22)
```bash
sudo iptables -A INPUT -p tcp --dport 2001 -j ACCEPT
```

6. Permite traficul pe WEB (HTTP/HTTPS)
```bash
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
```

7. Blocăm orice altă conexiune care nu corespunde regulilor noastre:
```bash
sudo iptables -P INPUT DROP
sudo iptables -P FORWARD DROP
sudo iptables -P OUTPUT ACCEPT
```
Pentru mai multe detalii sau info las aici tutorialul și documentație pe care am urmat-o eu:
https://www.digitalocean.com/community/tutorials/iptables-essentials-common-firewall-rules-and-commands#postgresql-from-specific-ip-address-or-subnet
https://www.youtube.com/watch?v=6Ra17Qpj68c&t=822s



# Instalare și configurare Fail2Ban

1. Comandă instalare Fail2Ban

```bash
sudo apt install fail2ban -y
```

2. Trebuie NEAPĂRAT copiat fișierul de configurare jail. Aici se configurează toate restrictiile, iar orice modificare față de default nu trebuie făcută pe fișierul original cu .conf ci pe cel cu .local

```bash
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
```
Se deschide fișierul și dacă doriți să modificați restricțiile vă doresc SPOR! Pe tutorialul urmărit este de ajuns să le lași pe cele default.

3. Verifică serviciul că este pornit și activ

```bash
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
```

4. Dacă vrei să vezi un status al activității serviciului (ex. acțiuni blocate etc.)

```bash
sudo fail2ban-client status sshd
```

Pentru mai multe detalii sau info las aici tutorialul și documentație pe care am urmat-o eu:
https://www.youtube.com/watch?v=YQEOALeixxY
