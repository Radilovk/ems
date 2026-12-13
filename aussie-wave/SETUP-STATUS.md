# aussie-wave.com setup — 2026-12-13T04:32:14Z

Namecheap key length: 32 (secret or variable)
Secrets present: CLOUDFLARE_API_TOKEN=yes, CLOUDFLARE_ACCOUNT_ID=yes, NAMECHEAP_API=yes, NAMECHEAP_USER=no

## Zone
- status: **active**
- Cloudflare nameservers: `keyla.ns.cloudflare.com,matias.ns.cloudflare.com`

## Namecheap
- runner IP: `20.109.71.241` (Namecheap → Profile → Tools → API Access → Whitelisted IPs)
- before:  Status="ERROR"
- ✗ setCustom: error "1011102">API Key is invalid or API access has not been enabled

## Email
- ✓ Email Routing DNS (MX/SPF) added
- routing: enabled=true status=ready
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
- MX aussie-wave.com → route3.mx.cloudflare.net
- MX aussie-wave.com → route2.mx.cloudflare.net
- MX aussie-wave.com → route1.mx.cloudflare.net
- TXT aussie-wave.com → "v=spf1 include:_spf.mx.cloudflare.net ~all"
- TXT cf2024-1._domainkey.aussie-wave.com → "v=DKIM1; h=sha256; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAiweykoi+o48IOGuP7GR3X0MOExCUDY/BCRHoWBnh3rChl7WhdyCxW3jgq1daEjPPqoi7sJvdg5hEQVsgVRQP4DcnQDVjGMbASQtrY4WmB1VebF+RPJB2ECPsEDTpeiI5ZyUAwJaVX7r6bznU67g7LvFq35yIo4sdlmtZGV+i0H4cpYH9+3JJ78k" "m4KXwaf9xUJCWF6nxeD+qG6Fyruw1Qlbds2r85U9dkNDVAS3gioCvELryh1TxKGiVTkg4wqHTyHfWsp7KD3WQHYJn0RyfJJu6YEmL77zonn7p2SRMvTMP3ZEXibnC9gz3nnhR6wcYL8Q7zXypKTMD58bTixDSJwIDAQAB"
- AAAA aussie-wave.com → 100::
- AAAA www.aussie-wave.com → 100::
