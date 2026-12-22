Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939442;
	b=U1ZmodxXJ2hQ9GP3WVOBd7gCf9YKxS96rmSsxNoMS7rY2oWUv8Z3lH8A2DRTs3Oy7EWg
	 n2SpEc1+Q0rxNsF/wXoXUwpiBygcYrT1gJ71+XPq2dlZ0GqNDFDqAS/xEp1bIUW7j5ILe
	 VnrLs6vcWlluaDWWPeaNGw5LUulQRkXLlnSqKS4qYaqbZ5REcIAPREh1oSWFvhGM/uMhY
	 obaZ38eUaGEBdKej257TBgqaZSO4OV20PP7SyUoi3k++QmI8c7iDtN+xdselsqm1ymKsK
	 jD22P8XL/5sHE2yD6APZ4JQaoiE+AkJewTSsY/I3ETJWHO0ZEHYtaOlGJtZGCbgqunA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939442;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m3dKWHykPnptvzMiwcVVGMlnmJs5Oqb6oRPKcvAT5Pg=;
	b=nZamGcIySH4HCNgHo8WzYQumQ2oz6K0Nle9tk5vB67NNSE/8VTXVI4Zr0OFEV+TCv9Zp
	 O/1p5C7TyQ/7cAdU8cwQnqC2+zzINo5HPrkUVqLHX8t6T5+1B3d7At1Vg7Shq8lQATtED
	 wJ1XbhJBGLT//OTuoasKME/OAlsojODezKZAdYZdPoMyU5rvY7eOXVCK0+8TbtHJc2xfO
	 0rDVJxRSAaryWvhVWf19gpA45osu8tRTSAwdT/mYTSF+zyj+i4IdhVmOXV9Bi23hUPOiz
	 YrfKlK4rPtkH8S3+ojDu82SoKtCnWRa1yLFbHBn6TPhW2d7Lzbv9SV7wzUMYP6lc57Q==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TcrBBqfT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43EA606A6A1
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 11:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TcrBBqfT
Received: by smtp.kernel.org (Postfix)
	id 5B8B21F000DC; Tue, 22 Dec 2026 11:37:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797939442;
	b=ZNYc48uqO9OOnh2wHUvmNcqzknXlKa7Fq8irdQ37J8Y+7ZfePHLqpGJM5jaWkEjbOKWd
	 k24dOPeNfd88UpgOG95WKOfCZPpNTE3AShflXovI049CmN8MyHNT6oFc7E8RM1iM9l49h
	 DEOj+59VO1dD5uMAmCEyBdGPq9dOYt+VCRkEO59ptYXQ9hmuhXi/WtDtXofulUL1hClNF
	 sC4jV6AXD1l58JMMzop4BkL0Pv7amqLtlHWbXsVJCeOWGF+9AFmH9ydgNJPJ2H6j9QFRI
	 ajT+4FfJCTibVcWBhCG5WQiVwbxXgAo4aiYm7azOus8+jUsLJU5P4RUVNqB2IgV3JGg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797939442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=m3dKWHykPnptvzMiwcVVGMlnmJs5Oqb6oRPKcvAT5Pg=;
	b=26xfcvVBsEAjCdgb2lpAnq1EZzrS04LXI4g4lIQ38/hQzybegJbl1n7sJg+ZwJIgTJOp
	 B0bMv0vB/kBL+KDPwOmAVOAV5bAOZoSbub7rMIb5Iz+bCtR3yNaQEeDyXE7yT0Ob6nQG+
	 olySmiyuIkE3R/8d9Ei1Iin4RppneEGcqnagsW7H641jwrU8EYkaXzrP1ere7z37fjM+D
	 Nr3+ysvPvQ8TiEN8VvgUpf3GBQO8hmxwoyhWy8khwsLP+Op6fZfVwxtbCSidZAauiPE6F
	 Q0jERpZ4/dyOKW0CskkHAJVlxi+gniD/mPfLhmQXx232HFJPqRBvIijzbwi0aS4CGgg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TcrBBqfT;
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 892141F000D9
	for <syzbot@kernel.org>; Tue, 22 Dec 2026 11:37:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TcrBBqfT
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 892141F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=google.com
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfc4c7511so861644eaf.0
        for <syzbot@kernel.org>; Tue, 22 Dec 2026 03:37:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939440; cv=none;
        d=google.com; s=arc-20260327;
        b=YNHapHeh8f3HWJ4qMkQIxpNqGnb6ZDsoGF/hXRxN9BsOjvuSMSfAMaQjUIK7V+sFCS
         GWhCgl1jDcO5sxFFc9uA9hDvfmrtD9a6sVGFld3nBjqfDNcxFftlzSHyt6ela1WsItZn
         kwSRuKLEETsc/CqfIh6k9PWvLQUMBrrq2d5HB53Jxu8jrQNfS9nhVzYrZDD0poLU52Vc
         gqy4IhJ/HtBJsbtOI9NEstVAIm1TwhBtTAhSdmFPJLQ9DgSm2dZGGDdLIaUd1QPgL/+r
         vDGGQ7rBqu05EKGrDKbVDYqfG82KAG5/GoYRb0wTj4YtVDYq87vFBb9IokXVcLdtdjOU
         9YeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m3dKWHykPnptvzMiwcVVGMlnmJs5Oqb6oRPKcvAT5Pg=;
        fh=2Ld/g5BVZzBadtquf8mrXl84q+iOtbUed/2ECOFnmmI=;
        b=UaMeSSnb3cQwQjM4GkxT3SBWiY4xRlVew4YbWuOUcJ34OUXpM+txFnC8bi5GTxecVC
         gN5GnGJjHpONLIGHSR48iQpGJbRmIEEcSn/ZtuSUv/oDZHeYbOhUQeElNe5wveZtWYaL
         Nx+2X9JDcJ6QrnZAd1gdWc52/uh31AgQlkCw6nCkuFRbTvPyVv4j5MposCIpOhiDtwBL
         LTIvOSWy0U3BA58avKA9sguHRvNbGVte8JS2JX3Ie/UZOkX1NUzZlLERP92UwqJltdzz
         JffdXD9c3tKUhuoapMBv65r1fav3arHJg4FMKr6mw9vigHt3woPlU9wThmhlxApWISq4
         8SCA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797939440; x=1798544240; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3dKWHykPnptvzMiwcVVGMlnmJs5Oqb6oRPKcvAT5Pg=;
        b=TcrBBqfTZn9Cky5pKoR3EbJb+7W65IeWap5is/CrTGHWMCQHQDBv1OyqywVVC/sdUI
         48z7zBBqWbf8gvuStqXuM8V0hESG2wJBfIx/gVEjbcmzV6H5aKaCkB2j2KlCm8oap/YE
         GX8ODhMjdWf5i9U9UVPpfCjIgtA2+NSLA2vnV/8XtcWA0ulfIWhDpwYUK+w+adtw7kn3
         iTfyHYpI1dkRnwVNJTEm4SFyX3LwQ7Ma7w0Dchpxkc1TUKoqF/bHr6kL4f9nibKLKqbq
         fQWWIxb/trvHqqzayKwqZja2RoytuINdrpbYlnh/r3Wn55NXI9NylGpByoSuwvJ1QwmY
         Lp/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939440; x=1798544240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3dKWHykPnptvzMiwcVVGMlnmJs5Oqb6oRPKcvAT5Pg=;
        b=d3cl0uVyr5HN4PL2p91lSi8t3pdpq/vBr7zyeyxejdDTlkuyLjXc7W4RJC0el/Lozt
         8NT0LwAeWKmYxKQdEah4sJsBel0RedDkV/2RafLfvoEqEY/d8KAOTB41YtjNh8YMbQVF
         f46SsNiyJqxLOmHni1bxx0n7wwPInlhBoZ+NRE5ZDQwX6ldpCY1Bpddhz0aflfAjaE5e
         KeOv/P4TD0EGNmLfjDVjmFQJhCaCTHSM9W2LZpHYlLZl2DWNdi8nrc0na0Yos1qHY5dy
         xLYFXIfojhzh4btcjTSkuTxvEnT/7sXgY/hFSB5M31mUQw9Vj8l9sOj2TBZ2x3MU4Qgz
         Ir4A==
X-Gm-Message-State: AB4q+uH6EQL9M+GpheTX3coWUB5nxPWFBJ0MuFWllztlZoMmF5tDzWos
	STcxs8HBzr4/wmGBXTOBuFipNJvy+jb6YkCphH/3PuGG6Raw3qV+hKm5CUKEdtV1dHEckYWvHvu
	DR1WAs1ocSfL4vfzvLv8MEmwSWIHWWA/7TUefOwtqgbSGMe4Br4J3uD6P7XI=
X-Gm-Gg: AZFdTZfJ8ngJg8HuoYIntIDYtAJM16f4drG51opP1cbBF3WSI1lNut1jRBszsnQX1+X
	acFlBVHN4NvJLFUW9kECpO5rgXdSClD1o/42/yyW/ZxJ3O4Co0nym/km3beZAGc/5Rm5OkqWwnf
	HbVincYhfPllZAZT2ZutCz1vm+dT72uSSTZQax7BokZJP67m09ZRVwqI6hFBwlw5d3dCinn5uoR
	cRHjeS9xRt1Z7mQnnFtqqyBJpmFUVeDwgbaMSigf5BPHRh4cBEGwdLrzlNP6VNaUpR7vohDB0qg
	P8TVTRbbajV5xGi1meMIBqxogzQ4+JSDorsQHlPK/5aogcYtEoc/JI2Ui4s1f3z2qEkouiYHa0C
	5KXaBh+6G9MWiJ4MplCXMqH0eUN3p+BhMF7L8F6LPF5TWqfL1BXa8z2keSi6/EvzpH6ieApnTUf
	3Snibhfly0hX5JVsjxz7t5z3Wu51HIZL9jyq/dcCU5Ifnbs07zqXf4GihsNT5PQOj9vtZdoWM=
X-Received: by 2002:a05:6820:2221:b0:71b:7deb:6545 with SMTP id
 006d021491bc7-73ac319571amr905198eaf.15.1797939439605; Tue, 22 Dec 2026
 03:37:19 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org>
In-Reply-To: <6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 22 Dec 2026 12:37:07 +0100
X-Gm-Features: Aa3M54rQLzRYeH88GP6ka_6R8OHuk5paUEO5MgSQcl7KEU-646xnI0Zj7aZOX0U
Message-ID: <CANp29Y6NpBr2sFR0gWjGSORuo6T1fQEOcd0hQYN5_hAR0pQ4Zw@mail.gmail.com>
Subject: Re: [PATCH RFC] mtd: phram: Validate physical address range in phram_setup()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Tue, Dec 22, 2026 at 4:46=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> phram_setup() parses the user-supplied start address and length from the
> phram module parameter as 64-bit values via parse_num64() and passes them
> to register_device(), which always maps the region uncached via ioremap()
> in phram_map() because pdev is NULL. Because phram_setup() does not
> validate the start address, address wraparound, size_t truncation, or
> overlap with active System RAM, writing an out-of-range address such as
> 0x8000000000000000 to /sys/module/phram/parameters/phram causes
> __ioremap_caller() on x86 to fail phys_addr_valid(), log "ioremap: invali=
d
> physical address 8000000000000000", and trigger WARN_ON_ONCE(). Similarly=
,
> an in-bounds address overlapping active System RAM can trigger the RAM
> warning in __ioremap_caller().
>
> Two related bugs exist in the same parameter parsing path: parse_num64()
> shifts *num64 even when kstrtou64() fails and does not check for left-shi=
ft
> overflow when applying "ki", "Mi", or "Gi" suffixes, and the parse_err()
> macro returns 1 directly, bypassing the error label in phram_setup() so
> that the name allocated by parse_name() is leaked and callers such as
> param_attr_store() and init_phram() receive 1 instead of a negative errno=
.
>
> Validate the page-aligned physical address range in phram_setup() before
> calling register_device(): check start + len - 1 for 64-bit overflow with
> check_add_overflow(), round the range outward to PAGE_SIZE boundaries, an=
d
> reject ranges where aligned_end exceeds iomem_resource.end (matching the
> upper bound checked by phys_addr_valid() on x86), where aligned_end -
> aligned_start is at least SIZE_MAX & PAGE_MASK (preventing size_t
> truncation and PAGE_ALIGN() wraparound), or where region_intersects()
> reports overlap with IORESOURCE_SYSTEM_RAM. In parse_num64(), return
> immediately on kstrtou64() failure and replace the unchecked shift with
> check_shl_overflow(), returning -ERANGE on overflow. Remove parse_err() a=
nd
> replace its callers with pr_err(), returning -ENOSPC or -EINVAL before na=
me
> is allocated and jumping to the error label afterwards so name is freed a=
nd
> a negative error code is returned.
>
> Performing these checks in phram_setup() leaves device tree reserved-memo=
ry
> handling in phram_probe() unchanged.
>
> Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D41f8bfd767f824810adc
> Link: https://syzkaller.appspot.com/ai_job?id=3D1c487787-1263-46f7-8196-0=
bb4e025470a
> To: "Joern Engel" <joern@lazybastard.org>
> To: <linux-mtd@lists.infradead.org>
> To: "Miquel Raynal" <miquel.raynal@bootlin.com>
> To: "Richard Weinberger" <richard@nod.at>
> To: "Vignesh Raghavendra" <vigneshr@ti.com>
> To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>
>
> ---
> diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
> index b42cadcd7..3666f7584 100644
> --- a/drivers/mtd/devices/phram.c
> +++ b/drivers/mtd/devices/phram.c
> @@ -19,11 +19,15 @@
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>
>  #include <linux/io.h>
> +#include <linux/ioport.h>
>  #include <linux/init.h>
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> +#include <linux/math.h>
> +#include <linux/mm.h>
>  #include <linux/module.h>
>  #include <linux/moduleparam.h>
> +#include <linux/overflow.h>
>  #include <linux/slab.h>
>  #include <linux/mtd/mtd.h>
>  #include <asm/div64.h>
> @@ -207,9 +211,13 @@ static int parse_num64(uint64_t *num64, char *token)
>         }
>
>         ret =3D kstrtou64(token, 0, num64);
> -       *num64 <<=3D shift;
> +       if (ret)
> +               return ret;
>
> -       return ret;
> +       if (check_shl_overflow(*num64, shift, num64))
> +               return -ERANGE;
> +
> +       return 0;
>  }
>
>  static int parse_name(char **pname, const char *token)
> @@ -239,11 +247,6 @@ static inline void kill_final_newline(char *str)
>  }
>
>
> -#define parse_err(fmt, args...) do {   \
> -       pr_err(fmt , ## args);  \
> -       return 1;               \
> -} while (0)
> -
>  #ifndef MODULE
>  static int phram_init_called;
>  /*
> @@ -264,12 +267,16 @@ static int phram_setup(const char *val)
>         char *name;
>         uint64_t start;
>         uint64_t len;
> +       uint64_t end, aligned_start, aligned_end;
> +       size_t aligned_len;
>         uint64_t erasesize =3D PAGE_SIZE;
>         uint32_t rem;
>         int i, ret;
>
> -       if (strnlen(val, sizeof(buf)) >=3D sizeof(buf))
> -               parse_err("parameter too long\n");
> +       if (strnlen(val, sizeof(buf)) >=3D sizeof(buf)) {
> +               pr_err("parameter too long\n");
> +               return -ENOSPC;
> +       }
>
>         strcpy(str, val);
>         kill_final_newline(str);
> @@ -277,11 +284,15 @@ static int phram_setup(const char *val)
>         for (i =3D 0; i < 4; i++)
>                 token[i] =3D strsep(&str, ",");
>
> -       if (str)
> -               parse_err("too many arguments\n");
> +       if (str) {
> +               pr_err("too many arguments\n");
> +               return -EINVAL;
> +       }
>
> -       if (!token[2])
> -               parse_err("not enough arguments\n");
> +       if (!token[2]) {
> +               pr_err("not enough arguments\n");
> +               return -EINVAL;
> +       }
>
>         ret =3D parse_name(&name, token[0]);
>         if (ret)
> @@ -289,34 +300,57 @@ static int phram_setup(const char *val)
>
>         ret =3D parse_num64(&start, token[1]);
>         if (ret) {
> -               parse_err("illegal start address\n");
> +               pr_err("illegal start address\n");
>                 goto error;
>         }
>
>         ret =3D parse_num64(&len, token[2]);
>         if (ret) {
> -               parse_err("illegal device length\n");
> +               pr_err("illegal device length\n");
>                 goto error;
>         }
>
>         if (token[3]) {
>                 ret =3D parse_num64(&erasesize, token[3]);
>                 if (ret) {
> -                       parse_err("illegal erasesize\n");
> +                       pr_err("illegal erasesize\n");
>                         goto error;
>                 }
>         }
>
>         if (len =3D=3D 0 || erasesize =3D=3D 0 || erasesize > len
>             || erasesize > UINT_MAX) {
> -               parse_err("illegal erasesize or len\n");
> +               pr_err("illegal erasesize or len\n");
>                 ret =3D -EINVAL;
>                 goto error;
>         }
>
>         div_u64_rem(len, (uint32_t)erasesize, &rem);
>         if (rem) {
> -               parse_err("len is not multiple of erasesize\n");
> +               pr_err("len is not multiple of erasesize\n");
> +               ret =3D -EINVAL;
> +               goto error;
> +       }
> +
> +       if (check_add_overflow(start, len - 1, &end)) {
> +               pr_err("illegal start address or device length\n");
> +               ret =3D -EINVAL;
> +               goto error;
> +       }
> +
> +       aligned_start =3D round_down(start, PAGE_SIZE);
> +       aligned_end =3D end | (PAGE_SIZE - 1);
> +       if (aligned_end > iomem_resource.end ||
> +           aligned_end - aligned_start >=3D (SIZE_MAX & PAGE_MASK)) {
> +               pr_err("illegal start address or device length\n");
> +               ret =3D -EINVAL;
> +               goto error;
> +       }
> +
> +       aligned_len =3D aligned_end - aligned_start + 1;
> +       if (region_intersects(aligned_start, aligned_len, IORESOURCE_SYST=
EM_RAM,
> +                             IORES_DESC_NONE) !=3D REGION_DISJOINT) {
> +               pr_err("system RAM cannot be mapped\n");
>                 ret =3D -EINVAL;
>                 goto error;
>         }
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/6da9a113-d64c-4ba0-b8db-f95711dd688a%40mail.kernel.org=
.
