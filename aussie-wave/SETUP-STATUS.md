# aussie-wave.com setup — 2026-12-13T04:24:37Z

Secrets present: CLOUDFLARE_API_TOKEN=yes, CLOUDFLARE_ACCOUNT_ID=yes, NAMECHEAP_API=no, NAMECHEAP_USER=no

## Zone
- status: **pending**
- Cloudflare nameservers: `keyla.ns.cloudflare.com,matias.ns.cloudflare.com`

## Namecheap
- runner IP: `128.85.146.165` (Namecheap → Profile → Tools → API Access → Whitelisted IPs)
- ✗ no NAMECHEAP_API secret

## Email
- ✗ Email Routing: 2009: Active zone required / 2009: Active zone required
- routing: enabled=false status=unconfigured
- ✓ destination verified (2026-10-27T04:34:50.623825Z)
- ✓ rule hello@aussie-wave.com exists
- ✓ rule partners@aussie-wave.com exists
- ✓ rule website@aussie-wave.com exists
- ✓ catch-all *@aussie-wave.com → owner

## Website
- ✓ removed old A aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old CNAME www.aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old MX aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old MX aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old MX aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old MX aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old MX aussie-wave.com (Namecheap parking/forwarding)
- ✓ removed old TXT aussie-wave.com (Namecheap parking/forwarding)
- ✓ aussie-wave.com → worker aussie-wave
- ✓ www.aussie-wave.com → worker aussie-wave
- ✓ always HTTPS

## DNS records
- AAAA aussie-wave.com → 100::
- AAAA www.aussie-wave.com → 100::
