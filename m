Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723087;
	b=qdw/oSF5O+CCnW7rmgNkZYMdY7YWO7xFJZ0KfxhrcaXy0sN4HEjcZhoK9LT/mKbOA+rT
	 wP+RM/qRGiwiasashCSTWwMHiX+dppwwmGWK3XFGm1Yhsk0dp/3ukfAj3fiCgNV9ZuxSf
	 7pjDAJI1+x98xHeFOQViAuZZzcSUcKM977SctU+VPEO8bXUaLrQtkEVdXCMigzJ9TN/17
	 uV+6NClxOYU85MwfpFvXKbkaKzj6p4CvHof/ViLy2gZWMLNw2Ii6MwS7FWKejCO5A4GRf
	 dgIVJQyeI8s+NhGIsh1Y4nVTkZ8H7je99d0h0pl+SjI8Q/m37oK/4IpS0TyfCtEr7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723087;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=IxIiMuGcjN0wB02KWo8WvnWTT68AG/u1yTCokffV0Gs=;
	b=UNdxd0NaM8Y0u8o/Q1aJs2FfJivU6sJerBW7k4gvV0crHCuAzWHVnf28kOAXAyKjuWfO
	 liwYUGCBDeTns7VcDJ+jpo5jMuW0ZspaDsarivNjLJtb+cj8oPIAa785R3WvnEKTF5JqB
	 AGMD5RxK/UcKOlA3yPfwEf3ZZ4XQmed+K3LOoRdEzOWuXn2g2ddJntZjybMFggLW5rkbx
	 dakSO/3RLX1edcCxXhf2P8ebL2tZMVyEF/VYWUqzONJ+ZwjC/AkicQRINMlBtqbq5lDD9
	 emWCiiey52eCiG4plDfYTEq0602Z2O2v/nF5tnx1V+3grYFKef1FV9pldvl2XKHFEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=v2j9DKBZ;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A6B606A688
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A6B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=v2j9DKBZ
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu, 31 Dec 2026 14:17:56 +0100 (CET)
Date: Thu, 31 Dec 2026 14:17:54 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v3] mtd: phram: Validate physical address range in
 phram_setup()
Message-ID: <azZWAvIiF_tP8wV-@nr200>
References: <cb59b829-7e55-4c3d-8046-5610750d973e@mail.kernel.org>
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
In-Reply-To: <cb59b829-7e55-4c3d-8046-5610750d973e@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1798723077; bh=IxIiMuGcjN0wB02KWo8WvnWTT68AG/u1yTCokffV0Gs=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=v2j9DKBZqA8/OTFvHZ4yGSxz2+oyZHjOJof6hqPvWDR9qniPMtKmNx4UhHbG82gUc
	 Ds85sHINpNMuj/rSEVv8lEBQ6BFOYyXiOpZILmKp3ErZLME++faRFgTBSKHbFv+cYY
	 EW9hkuG8JVwUFKj0DVzmYduh2U2paIwet1pmrrmw=

On gru 31, 2026 10:51, 'syzbot' via syzkaller-upstream-moderation wrote:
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
> A related bug exists in the same parameter parsing path: parse_num64()
> shifts *num64 even when kstrtou64() fails and does not check for left-shift
> overflow when applying "ki", "Mi", or "Gi" suffixes.
> 
> Validate the page-aligned physical address range in phram_setup() before
> calling register_device(): check start + len - 1 for 64-bit overflow with
> check_add_overflow(), round the range outward to PAGE_SIZE boundaries, and
> reject ranges where aligned_end exceeds iomem_resource.end (matching the
> upper bound checked by phys_addr_valid() on x86), where aligned_end -
> aligned_start is at least SIZE_MAX & PAGE_MASK (preventing size_t
> truncation and PAGE_ALIGN() wraparound), or where walk_iomem_res_desc()
> finds any valid non-reserved full page within an overlapping
> IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY resource via phram_check_ram(). In
> parse_num64(), return immediately on kstrtou64() failure and replace the
> unchecked shift with check_shl_overflow(), returning -ERANGE on overflow.
> 
> Performing these checks in phram_setup() leaves device tree reserved-memory
> handling in phram_probe() unchanged.
> 
> Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
> Link: https://syzkaller.appspot.com/ai_job?id=f0ed3e62-54db-4d6e-b6d3-0a1199b68ce6
> To: "Joern Engel" <joern@lazybastard.org>
> To: <linux-mtd@lists.infradead.org>
> To: "Miquel Raynal" <miquel.raynal@bootlin.com>
> To: "Richard Weinberger" <richard@nod.at>
> To: "Vignesh Raghavendra" <vigneshr@ti.com>
> To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>
> 
> ---
> v3:
> - Replaced the region_intersects() check in phram_setup() with
> walk_iomem_res_desc() over IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY using a
> new phram_check_ram() callback that checks full pages for pfn_valid() and
> !PageReserved(), guards pfn against ULONG_MAX, and returns -ENOENT when
> res->end == RESOURCE_SIZE_MAX.
> - Included <linux/limits.h> and removed the unused aligned_len variable in
> phram_setup().
> 
> v2:
> - Dropped parse_err() removal and replacement changes in phram_setup() (the
> name leak is already addressed by commit 017904bd36cf ("mtd: phram: fix
> name leak when phram_setup() fails")).
> - Updated commit description to remove claims about fixing the name leak
> and parse_err() return values.
> https://lore.kernel.org/all/a98dac89-003a-419b-b782-524d4037da40@mail.kernel.org/T/
> 
> v1:
> https://lore.kernel.org/all/6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org/T/
> ---
> diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
> index b42cadcd7..136f2174b 100644
> --- a/drivers/mtd/devices/phram.c
> +++ b/drivers/mtd/devices/phram.c
> @@ -19,11 +19,16 @@
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
>  #include <linux/io.h>
> +#include <linux/ioport.h>
>  #include <linux/init.h>
>  #include <linux/kernel.h>
> +#include <linux/limits.h>
>  #include <linux/list.h>
> +#include <linux/math.h>
> +#include <linux/mm.h>
>  #include <linux/module.h>
>  #include <linux/moduleparam.h>
> +#include <linux/overflow.h>
>  #include <linux/slab.h>
>  #include <linux/mtd/mtd.h>
>  #include <asm/div64.h>
> @@ -207,9 +212,13 @@ static int parse_num64(uint64_t *num64, char *token)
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
> @@ -257,6 +266,25 @@ static int phram_init_called;
>  static char phram_paramline[64 + 20 + 20 + 20];
>  #endif
>  
> +static int phram_check_ram(struct resource *res, void *arg)
> +{
> +	u64 start_pfn = (res->start >> PAGE_SHIFT) +
> +			((res->start & (PAGE_SIZE - 1)) != 0);
> +	u64 stop_pfn = (res->end >> PAGE_SHIFT) +
> +		       ((res->end & (PAGE_SIZE - 1)) == (PAGE_SIZE - 1));

Based on my test these two could be (#include <linux/pfn.h>):
	u64 start_pfn = PFN_UP((u64)res->start);
	u64 stop_pfn = PFN_DOWN((u64)res->end + 1);

and the cast to u64 prevents rare wrap back to 0.

> +	u64 pfn;
> +
> +	for (pfn = start_pfn; pfn < stop_pfn; pfn++) {
> +		if (pfn > ULONG_MAX)
> +			break;
> +		if (pfn_valid((unsigned long)pfn) &&
> +		    !PageReserved(pfn_to_page((unsigned long)pfn)))
> +			return 1;
> +	}
> +
> +	return res->end == RESOURCE_SIZE_MAX ? -ENOENT : 0;
> +}
> +
>  static int phram_setup(const char *val)
>  {
>  	char buf[64 + 20 + 20 + 20], *str = buf;
> @@ -264,6 +292,7 @@ static int phram_setup(const char *val)
>  	char *name;
>  	uint64_t start;
>  	uint64_t len;
> +	uint64_t end, aligned_start, aligned_end;
>  	uint64_t erasesize = PAGE_SIZE;
>  	uint32_t rem;
>  	int i, ret;
> @@ -321,6 +350,30 @@ static int phram_setup(const char *val)
>  		goto error;
>  	}
>  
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
> +	if (walk_iomem_res_desc(IORES_DESC_NONE,
> +				IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY,
> +				aligned_start, aligned_end, NULL,
> +				phram_check_ram) > 0) {
> +		pr_err("system RAM cannot be mapped\n");
> +		ret = -EINVAL;
> +		goto error;
> +	}
> +
>  	ret = register_device(NULL, name, start, len, (uint32_t)erasesize);
>  	if (ret)
>  		goto error;
> 
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

-- 
Slawomir Stepien
