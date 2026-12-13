# aussie-wave.com setup — 2026-12-13T04:23:25Z

Secrets present: CLOUDFLARE_API_TOKEN=yes, CLOUDFLARE_ACCOUNT_ID=yes, NAMECHEAP_API=no, NAMECHEAP_USER=no

## Zone
- status: **pending**
- Cloudflare nameservers: `keyla.ns.cloudflare.com,matias.ns.cloudflare.com`

## Namecheap
- runner IP: `52.250.234.19` (Namecheap → Profile → Tools → API Access → Whitelisted IPs)
- ✗ no NAMECHEAP_API secret

## Email
- ✗ Email Routing: 2009: Active zone required / 2009: Active zone required
- routing: enabled=false status=unconfigured
- ✓ destination verified (2026-10-27T04:34:50.623825Z)
- ✓ rule hello@aussie-wave.com → owner
- ✓ rule partners@aussie-wave.com → owner
- ✓ rule website@aussie-wave.com → owner
- ✓ catch-all *@aussie-wave.com → owner

## Website
- ✗ aussie-wave.com: 100117: Hostname 'aussie-wave.com' already has externally managed DNS records (A, CNAME, etc). Delete them first or try a different hostname.
- ✗ www.aussie-wave.com: 100117: Hostname 'www.aussie-wave.com' already has externally managed DNS records (A, CNAME, etc). Delete them first or try a different hostname.
- ✓ always HTTPS

## DNS records
- A aussie-wave.com → 162.255.119.232
- CNAME www.aussie-wave.com → parkingpage.namecheap.com
- MX aussie-wave.com → eforward5.registrar-servers.com
- MX aussie-wave.com → eforward4.registrar-servers.com
- MX aussie-wave.com → eforward3.registrar-servers.com
- MX aussie-wave.com → eforward2.registrar-servers.com
- MX aussie-wave.com → eforward1.registrar-servers.com
- TXT aussie-wave.com → "v=spf1 include:spf.efwd.registrar-servers.com ~all"
