Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620278;
	b=Bkuh5bPYKgWp7tl0TnCcNBVziFQnwzpqQ/VsVZj86lA7cYsSBUcrYoMwdqAqfP+gDFrr
	 lKBlU8P+CpKLqyNrPc6fa4W6pmaJ1StbpsVAgMe2EZ5+XqGAVYuyqN8su3i6hlZwwo37e
	 DN4URvJhYOT0wjY07EHHk8JRejLYo8zoMJdivLjvqy4j+2CGCol9N2fxiX0WjjkgeGjlx
	 cneqbkd9wPOEO3h/NBuZOw6S3I5XSUit2EnhgVaXbMgWGIcqYvCu0Fju7PeY1atPCkGSO
	 08B4TM1bcgQTncAp5e+bvwnoa6jwalCkLPjxR88kxLeTUIUjQZ1hMXQHlwPTlW6Ptrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620278;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=+nAb47NJ8k9ItKN3wu6Ti31H1aVICwqDYh9BJs7P/Ds=;
	b=nHRtY8cJXZw10vXjDi76sfBOubX2KB5QHQAaV941/rpBy+ipOfBZMGLyXT6DdQDcWssL
	 NGy0vsZcMRGoSi4JRS83opy2xCykkkta1Xfmjt6Mr1QTKI50Ns34w4QnyjDsJ/X7tMPli
	 FNFtKrmSgAAT1M6XY3hHmVsME+xjtFD32MBkrAQvdloucIaL3xYqh8oREUbOUYwgnCfO/
	 yMlSNUAvBxEkAjFvWRSrOhOlmPLroXEs+OXTEDObLo4e3NJynAUmG5nFF961T342iy1u/
	 ByMoal9lDwFDWDaFKQnU2Z7Fbq/62LmrhiQzBziaR18+z7qxq9YmCrY5g9c6TcntDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=k6pbz0na;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C45B606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 08:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C45B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=k6pbz0na
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Wed, 30 Dec 2026 09:44:33 +0100 (CET)
Date: Wed, 30 Dec 2026 09:44:30 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC] mtd: phram: Validate physical address range in
 phram_setup()
Message-ID: <azTEbqtZeRJ8D7Zs@nr200>
References: <6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1798620274; bh=+nAb47NJ8k9ItKN3wu6Ti31H1aVICwqDYh9BJs7P/Ds=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=k6pbz0naqY7MbZKNYcRdpnAKY8+WT/DFtCLAIybSe1Cv5+pks9N2vr/S88ho+cI68
	 hQ1icmd5TOwvQiag6YHQxcB1DpraqgmpKwjEcKmtnuzIIiKvkpxLSLTH+DXh+r8bN5
	 BU7myjCu6mg49K/Nw4JRui16/YRukPv6P9eMrCcU=

This does not apply anymore to Torvald's master tree since commit 017904bd36cf, that fixed the leak
part. Regenerate the PATCH, so it applies.

On gru 22, 2026 03:46, 'syzbot' via syzkaller-upstream-moderation wrote:
> phram_setup() parses the user-supplied start address and length from the
> phram module parameter as 64-bit values via parse_num64() and passes them
> to register_device(), which always maps the region uncached via ioremap()
> in phram_map() because pdev is NULL. Because phram_setup() does not
> validate the start address, address wraparound, size_t truncation, or
> overlap with active System RAM, writing an out-of-range address such as
> 0x8000000000000000 to /sys/module/phram/parameters/phram causes
> __ioremap_caller() on x86 to fail phys_addr_valid(), log "ioremap: invalid
> physical address 8000000000000000", and trigger WARN_ON_ONCE(). Similarly,
> an in-bounds address overlapping active System RAM can trigger the RAM
> warning in __ioremap_caller().
> 
> Two related bugs exist in the same parameter parsing path: parse_num64()
> shifts *num64 even when kstrtou64() fails and does not check for left-shift
> overflow when applying "ki", "Mi", or "Gi" suffixes, and the parse_err()
> macro returns 1 directly, bypassing the error label in phram_setup() so
> that the name allocated by parse_name() is leaked and callers such as
> param_attr_store() and init_phram() receive 1 instead of a negative errno.
> 
> Validate the page-aligned physical address range in phram_setup() before
> calling register_device(): check start + len - 1 for 64-bit overflow with
> check_add_overflow(), round the range outward to PAGE_SIZE boundaries, and
> reject ranges where aligned_end exceeds iomem_resource.end (matching the
> upper bound checked by phys_addr_valid() on x86), where aligned_end -
> aligned_start is at least SIZE_MAX & PAGE_MASK (preventing size_t
> truncation and PAGE_ALIGN() wraparound), or where region_intersects()
> reports overlap with IORESOURCE_SYSTEM_RAM. In parse_num64(), return
> immediately on kstrtou64() failure and replace the unchecked shift with
> check_shl_overflow(), returning -ERANGE on overflow. Remove parse_err() and
> replace its callers with pr_err(), returning -ENOSPC or -EINVAL before name
> is allocated and jumping to the error label afterwards so name is freed and
> a negative error code is returned.
> 
> Performing these checks in phram_setup() leaves device tree reserved-memory
> handling in phram_probe() unchanged.
> 
> Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
> Link: https://syzkaller.appspot.com/ai_job?id=1c487787-1263-46f7-8196-0bb4e025470a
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
>  	}
>  
>  	ret = kstrtou64(token, 0, num64);
> -	*num64 <<= shift;
> +	if (ret)
> +		return ret;
>  
> -	return ret;
> +	if (check_shl_overflow(*num64, shift, num64))
> +		return -ERANGE;
> +
> +	return 0;
>  }
>  
>  static int parse_name(char **pname, const char *token)
> @@ -239,11 +247,6 @@ static inline void kill_final_newline(char *str)
>  }
>  
>  
> -#define parse_err(fmt, args...) do {	\
> -	pr_err(fmt , ## args);	\
> -	return 1;		\
> -} while (0)
> -
>  #ifndef MODULE
>  static int phram_init_called;
>  /*
> @@ -264,12 +267,16 @@ static int phram_setup(const char *val)
>  	char *name;
>  	uint64_t start;
>  	uint64_t len;
> +	uint64_t end, aligned_start, aligned_end;
> +	size_t aligned_len;
>  	uint64_t erasesize = PAGE_SIZE;
>  	uint32_t rem;
>  	int i, ret;
>  
> -	if (strnlen(val, sizeof(buf)) >= sizeof(buf))
> -		parse_err("parameter too long\n");
> +	if (strnlen(val, sizeof(buf)) >= sizeof(buf)) {
> +		pr_err("parameter too long\n");
> +		return -ENOSPC;
> +	}
>  
>  	strcpy(str, val);
>  	kill_final_newline(str);
> @@ -277,11 +284,15 @@ static int phram_setup(const char *val)
>  	for (i = 0; i < 4; i++)
>  		token[i] = strsep(&str, ",");
>  
> -	if (str)
> -		parse_err("too many arguments\n");
> +	if (str) {
> +		pr_err("too many arguments\n");
> +		return -EINVAL;
> +	}
>  
> -	if (!token[2])
> -		parse_err("not enough arguments\n");
> +	if (!token[2]) {
> +		pr_err("not enough arguments\n");
> +		return -EINVAL;
> +	}
>  
>  	ret = parse_name(&name, token[0]);
>  	if (ret)
> @@ -289,34 +300,57 @@ static int phram_setup(const char *val)
>  
>  	ret = parse_num64(&start, token[1]);
>  	if (ret) {
> -		parse_err("illegal start address\n");
> +		pr_err("illegal start address\n");
>  		goto error;
>  	}
>  
>  	ret = parse_num64(&len, token[2]);
>  	if (ret) {
> -		parse_err("illegal device length\n");
> +		pr_err("illegal device length\n");
>  		goto error;
>  	}
>  
>  	if (token[3]) {
>  		ret = parse_num64(&erasesize, token[3]);
>  		if (ret) {
> -			parse_err("illegal erasesize\n");
> +			pr_err("illegal erasesize\n");
>  			goto error;
>  		}
>  	}
>  
>  	if (len == 0 || erasesize == 0 || erasesize > len
>  	    || erasesize > UINT_MAX) {
> -		parse_err("illegal erasesize or len\n");
> +		pr_err("illegal erasesize or len\n");
>  		ret = -EINVAL;
>  		goto error;
>  	}
>  
>  	div_u64_rem(len, (uint32_t)erasesize, &rem);
>  	if (rem) {
> -		parse_err("len is not multiple of erasesize\n");
> +		pr_err("len is not multiple of erasesize\n");
> +		ret = -EINVAL;
> +		goto error;
> +	}
> +
> +	if (check_add_overflow(start, len - 1, &end)) {
> +		pr_err("illegal start address or device length\n");
> +		ret = -EINVAL;
> +		goto error;
> +	}
> +
> +	aligned_start = round_down(start, PAGE_SIZE);
> +	aligned_end = end | (PAGE_SIZE - 1);
> +	if (aligned_end > iomem_resource.end ||
> +	    aligned_end - aligned_start >= (SIZE_MAX & PAGE_MASK)) {
> +		pr_err("illegal start address or device length\n");
> +		ret = -EINVAL;
> +		goto error;
> +	}
> +
> +	aligned_len = aligned_end - aligned_start + 1;
> +	if (region_intersects(aligned_start, aligned_len, IORESOURCE_SYSTEM_RAM,
> +			      IORES_DESC_NONE) != REGION_DISJOINT) {
> +		pr_err("system RAM cannot be mapped\n");
>  		ret = -EINVAL;
>  		goto error;
>  	}
> 
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

-- 
Slawomir Stepien
