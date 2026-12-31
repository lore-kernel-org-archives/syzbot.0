Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728720;
	b=BJC7h0nyDDrTx8vrsfpjBLxQqQ7vuRhiVlbAhHh48eL7DuvUH7yEuad7pmKW5sLVICWL
	 APpqmBpVVD7hpi6nMstATISe2hTUEQVmzxolzj02c0cGE55b0OZeTJ87eFUGVPuGN3n0g
	 uy69k9d9S8OC318ZEkFNGx8wNfc4tDB6oJipQ4LCJO1JT1KkykJvi6RJASj0cPi+bJaSB
	 Zv57RVGjlb/Lc67cqWwy4aGZ1EFQpKW0fqBGPT8kg+T0Jg4kG0mlZy1UWVMoOni1BjG19
	 398J/XUNMfXBmRXwRAUToYMDAMjC/ThXoNGTLags+0+0NoZH2IhL7OplwWqO1azNexg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728720;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 DKIM-Signature;
	bh=s2YskniQ5q3Xx4bcNnIM6xczIETHmpLb8NYqBx4NPB0=;
	b=mDh5iPAODO4umLWr866vImdprOCSlsM3lspxJgZM9HYiUHmByqNG1gH9NIjTBvcqRHGf
	 UIRyRXsgouJxV+9p/xZBfc4a2HOG7W2+MtDBSap4Jy+B/7L+yjCt1VEx+EEs+eT+5qZLy
	 sk9G4OzsNu/aaDbs70MCfc1SLdJF+nVrao7WSALgWd/rr39o3GnwOIrZIPQ+WNxGzvEVZ
	 EwgncrTr3c5xcWWlIGVlF0jXRsOSsoj03I8oNWLWlXJ55jcV6MO0M5sOiSR9/nC/0uOYK
	 FAxoEipn0y62+ExtNK0h2pV7xQxj42Gx8jfkDsk1vq2HaJrnPwYOIYN1s/eu9fhoK3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=UiMSntnd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F446606A684
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 14:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=UiMSntnd
Received: by smtp.kernel.org (Postfix)
	id 5132B1F000DC; Thu, 31 Dec 2026 14:52:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728720;
	b=AS38gLb5FnaqefmNlnbd7IIEDBDzQqcxUb7QQ0MYWeeFlbk2Jcr0x6CeBsKQIgHL88hn
	 dgAvfMyhh8VmwyPq9HQLo9QPTytM3793mSkK7sMR29j7iw+xXfl0saGI/2ZOpC8wufdsI
	 kN9wfyRWLeWzJsWali/5OT1a3dBBqDI5ArXqXd24r5Ok8TuHnmNPolEnaL/4oqz4NcYiI
	 IBnx2KSuguDPN3KjLSrelVSEyRCsV3w/DmRgeylD1i+pvU/F4z/HW8FRd+vv8isSzS02x
	 s96Q8jduyW6DB+SIvW6a2oDVySAnYEx0SlRIdWMnbk+0G8NyvcCHpimSeGxyx5qC83A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728720;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:DKIM-Signature;
	bh=s2YskniQ5q3Xx4bcNnIM6xczIETHmpLb8NYqBx4NPB0=;
	b=FpgeJXyK/LyqDhYGMyqPg0CeNX7uJLyg57KTEu3bPqrlxtlgsosvpFqZabv0v3y5wodq
	 ccHyocRZiHMl6wqVZTvWtQX6xvAD/k0Yya7NzyRFmcpFMfP5r3k/Ovb5+apzI+K5U137t
	 qYpZRnimiY4NMXK96UfwXgoQN/IWpA3b5kdWGGeLlvXxzHjASNiIyjMATVuosm0EP9OEV
	 pz6vT5itDToEwgaUU7RYAjhW7RxuvpJRn8Xvqq5+RqXwnxqI/HvcfmVlNUHWl9B3sJm3B
	 BfJelr4wfhOlq07MU71UOAhd8yxaTCE8jGCmE3y0uZB7Nt4jAEjZBuPxuveUG5EiB1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=UiMSntnd;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 487401F000DA
	for <syzbot@kernel.org>; Thu, 31 Dec 2026 14:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 487401F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=UiMSntnd
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu, 31 Dec 2026 15:51:55 +0100 (CET)
Date: Thu, 31 Dec 2026 15:51:52 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v4] mtd: phram: Validate physical address range in
 phram_setup()
Message-ID: <azZsCFbjE7oHeZUr@nr200>
References: <924b5c49-e99a-475d-9e22-354c24f094a1@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <924b5c49-e99a-475d-9e22-354c24f094a1@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1798728716; bh=s2YskniQ5q3Xx4bcNnIM6xczIETHmpLb8NYqBx4NPB0=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=UiMSntndD3Aig/om8n9cZIhV/eIcDvpShild2lStUq0acOaiJDVrqbWSQZZI7hGvz
	 6PrLJ/HAFKKiu2V2knjJqKKHT9KCGDr//sbzgIgJCWXn7uzWBSIpuAPVwdpJrQsz/V
	 ns1LOSBFK5XpVcQFoPKadvuC/LORxa9PzC8Jlgfo=

On gru 31, 2026 14:18, syzbot wrote:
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
> Link: https://syzkaller.appspot.com/ai_job?id=76b6a8cd-8da2-443a-9e14-c4d0714d43d5
> To: "Joern Engel" <joern@lazybastard.org>
> To: <linux-mtd@lists.infradead.org>
> To: "Miquel Raynal" <miquel.raynal@bootlin.com>
> To: "Richard Weinberger" <richard@nod.at>
> To: "Vignesh Raghavendra" <vigneshr@ti.com>
> To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>
> 
> ---
> v4:
> - Include <linux/pfn.h> and use PFN_UP()/PFN_DOWN() with explicit U64_MAX
> overflow guards to compute start_pfn and stop_pfn in phram_check_ram().
> 
> v3:
> - Replaced the region_intersects() check in phram_setup() with
> walk_iomem_res_desc() over IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY using a
> new phram_check_ram() callback that checks full pages for pfn_valid() and
> !PageReserved(), guards pfn against ULONG_MAX, and returns -ENOENT when
> res->end == RESOURCE_SIZE_MAX.
> - Included <linux/limits.h> and removed the unused aligned_len variable in
> phram_setup().
> https://lore.kernel.org/all/cb59b829-7e55-4c3d-8046-5610750d973e@mail.kernel.org/T/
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
> index b42cadcd7..3c64f266c 100644
> --- a/drivers/mtd/devices/phram.c
> +++ b/drivers/mtd/devices/phram.c
> @@ -19,11 +19,17 @@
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
> +#include <linux/pfn.h>
>  #include <linux/slab.h>
>  #include <linux/mtd/mtd.h>
>  #include <asm/div64.h>
> @@ -207,9 +213,13 @@ static int parse_num64(uint64_t *num64, char *token)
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
> @@ -257,6 +267,25 @@ static int phram_init_called;
>  static char phram_paramline[64 + 20 + 20 + 20];
>  #endif
>  
> +static int phram_check_ram(struct resource *res, void *arg)
> +{
> +	u64 start_pfn = (u64)res->start > U64_MAX - (PAGE_SIZE - 1) ?
> +			PFN_DOWN(U64_MAX) + 1 : PFN_UP((u64)res->start);
> +	u64 stop_pfn = (u64)res->end == U64_MAX ?
> +		       PFN_DOWN(U64_MAX) + 1 : PFN_DOWN((u64)res->end + 1);

I still think the guards are not needed, since this callback is called only for System RAM, and
currently only up to 56 bits are used (MAX_PHYSMEM_BITS), so System RAM will not be a such high
location.

Even existing walk_system_ram_range() uses the macros without guards.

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

In the same context as above, how res->end could ever be RESOURCE_SIZE_MAX? In worst case scenario
it would be 0x00ffffffffffffff (2^56 − 1) right? So simple return 0 would be perfect here.

Like above walk_system_ram_range(), do not use RESOURCE_SIZE_MAX to check when to finish, it just
adds 1.

> +}
> +
>  static int phram_setup(const char *val)
>  {
>  	char buf[64 + 20 + 20 + 20], *str = buf;
> @@ -264,6 +293,7 @@ static int phram_setup(const char *val)
>  	char *name;
>  	uint64_t start;
>  	uint64_t len;
> +	uint64_t end, aligned_start, aligned_end;
>  	uint64_t erasesize = PAGE_SIZE;
>  	uint32_t rem;
>  	int i, ret;
> @@ -321,6 +351,30 @@ static int phram_setup(const char *val)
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
