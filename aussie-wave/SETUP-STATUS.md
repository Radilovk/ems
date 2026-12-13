# aussie-wave.com setup — 2026-12-13T04:27:52Z

Namecheap key length: 32 (secret or variable)
Secrets present: CLOUDFLARE_API_TOKEN=yes, CLOUDFLARE_ACCOUNT_ID=yes, NAMECHEAP_API=yes, NAMECHEAP_USER=no

## Zone
- status: **pending**
- Cloudflare nameservers: `keyla.ns.cloudflare.com,matias.ns.cloudflare.com`

## Namecheap
- runner IP: `52.250.211.198` (Namecheap → Profile → Tools → API Access → Whitelisted IPs)
- before:  Status="ERROR"
- ✗ setCustom: error "1011102">API Key is invalid or API access has not been enabled

## Email
- ✗ Email Routing: 2009: Active zone required / 2009: Active zone required
- routing: enabled=false status=unconfigured
- ✓ destination verified (2026-10-27T04:34:50.623825Z)
- ✓ rule hello@aussie-wave.com exists
- ✓ rule partners@aussie-wave.com exists
- ✓ rule website@aussie-wave.com exists
- ✓ catch-all *@aussie-wave.com → owner

## Website
- ✓ aussie-wave.com → worker aussie-wave
- ✓ www.aussie-wave.com → worker aussie-wave
- ✓ always HTTPS

## DNS records
- AAAA aussie-wave.com → 100::
- AAAA www.aussie-wave.com → 100::
