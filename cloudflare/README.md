# cloudflare/

Cloudflare examples using the
[`cloudflare/cloudflare`](https://registry.terraform.io/providers/cloudflare/cloudflare/latest)
provider. Managing DNS as code is one of the most useful, low-risk ways to start
with Terraform.

> **Provider version note.** These examples pin `~> 4.0` because its
> `cloudflare_record` resource is simple and the most widely documented — ideal
> for learning. Cloudflare later shipped a **v5** provider (a big rewrite, e.g.
> `cloudflare_dns_record` with a `content` field instead of `value`). If you use
> v5, the concepts are identical but a few resource/attribute names differ.

## Examples

| Example | What you learn |
|---|---|
| [`01-dns-records/`](01-dns-records/) | Manage A / CNAME / TXT records; proxied vs DNS-only |

## Authentication

Create a scoped **API Token** (not the legacy global key) at
*My Profile → API Tokens → Create Token*. Use the "Edit zone DNS" template and
scope it to the zone you'll manage. Then:

```bash
export CLOUDFLARE_API_TOKEN="..."
```

## 💸 Cost

Managing DNS records is **free**. You do need a domain already added to your
Cloudflare account (a "zone").
