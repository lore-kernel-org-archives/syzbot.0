Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710326;
	b=DSztWWSIDzRnRvSTJkPCEousI8lBwP11kLdzDtbS3kzlHMvcZtjeF/2k9jNfV0E8lRxk
	 PW/kPvOzHXzZsr+hAcBRkLmCa4VQUvMHS9o2fczcv+IdlATtnSm4ezLqrSk5q7AxOBhve
	 7Yh8ArETR/7owxq9qAbtspazEGwzUYq4LmTQU2BRKc0poAf2XE5/3A1ronQip1cX+Y8hM
	 d5vBvehHSPhN+OzdCUZ/07x3QQXHJZ/ye3s6GeHnbTQ4GSCuUelPNU2qWJr82GWMu8zBN
	 YxEO26BtWmcWvTE+aYyP0WYAB8L7E8iRmAAtG3x5+JGHyKUNcUuUfXCXpJjXdsFiOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710326;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=r2ZXa2VXYCdBoaVc79JbPaROa9uGXMsWQtJhcUzt+5Q=;
	b=A0oTRVVJhdih8twum8kenzDxaxrfNnoy6NaqDAd/GxmjSLJInmBszQbBqhi7f46rzHM9
	 vrlo9QDxidtcpUASEGN3cgAbOdt4D0TqHmIs7RSTS8wljCSA0z9BYCd1y62zQbuhVCZ/j
	 5+6r8BFcrTue1zP7JnzjTeqeXS+GvWTtikPL5YWXKCxxMuW8ZK85+iAuentsHbIkvS5tn
	 QWfoykn7+OEB+Lv2laU8jm0W+gHd6W13Rb4lXhM8CJK4gquskLuX0Y5NkljRSkpe+VfCM
	 009GinYfzFHI1wCGNrromOpCMRqKeHd8eHtnkQ9RBLKbiYK+olXMBS40t3kGnjZsucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=NIZAAL99;
	arc=none smtp.remote-ip=217.74.67.49
Received: from smtpo49.interia.pl (smtpo49.interia.pl [217.74.67.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6C1606A688
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 09:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6C1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=NIZAAL99
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu, 31 Dec 2026 10:45:14 +0100 (CET)
Date: Thu, 31 Dec 2026 10:45:12 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v2] mtd: phram: Validate physical address range in
 phram_setup()
Message-ID: <azYkKEUW6Q7zBVTs@nr200>
References: <a98dac89-003a-419b-b782-524d4037da40@mail.kernel.org>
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
In-Reply-To: <a98dac89-003a-419b-b782-524d4037da40@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1798710315; bh=r2ZXa2VXYCdBoaVc79JbPaROa9uGXMsWQtJhcUzt+5Q=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=NIZAAL99TvvEArHuLBHz4huBkhuv+CGiQ29E3/f8a2IFQdePN2bWbGFNFU6VFBYxA
	 mUy9j6xoX6OxkkOYi9jOInligCPwwwlluNqb2WRmLDoCVrx3yIpdh3kcfbVvEOu3BZ
	 vVwhKifzF5QIL8R2osySDLHXD2lZ3mxsWIKsKkWg=

On gru 30, 2026 10:18, 'syzbot' via syzkaller-upstream-moderation wrote:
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
> truncation and PAGE_ALIGN() wraparound), or where region_intersects()
> reports overlap with IORESOURCE_SYSTEM_RAM. In parse_num64(), return
> immediately on kstrtou64() failure and replace the unchecked shift with
> check_shl_overflow(), returning -ERANGE on overflow.
> 
> Performing these checks in phram_setup() leaves device tree reserved-memory
> handling in phram_probe() unchanged.
> 
> Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
> Link: https://syzkaller.appspot.com/ai_job?id=0619fcf3-6926-489c-860e-4dca75f52cec
> To: "Joern Engel" <joern@lazybastard.org>
> To: <linux-mtd@lists.infradead.org>
> To: "Miquel Raynal" <miquel.raynal@bootlin.com>
> To: "Richard Weinberger" <richard@nod.at>
> To: "Vignesh Raghavendra" <vigneshr@ti.com>
> To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>
> 
> ---
> v2:
> - Dropped parse_err() removal and replacement changes in phram_setup() (the
> name leak is already addressed by commit 017904bd36cf ("mtd: phram: fix
> name leak when phram_setup() fails")).
> - Updated commit description to remove claims about fixing the name leak
> and parse_err() return values.
> 
> v1:
> https://lore.kernel.org/all/6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org/T/
> ---
> diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
> index b42cadcd7..3c107b6f8 100644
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
> @@ -264,6 +272,8 @@ static int phram_setup(const char *val)
>  	char *name;
>  	uint64_t start;
>  	uint64_t len;
> +	uint64_t end, aligned_start, aligned_end;
> +	size_t aligned_len;
>  	uint64_t erasesize = PAGE_SIZE;
>  	uint32_t rem;
>  	int i, ret;
> @@ -321,6 +331,29 @@ static int phram_setup(const char *val)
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
> +	aligned_len = aligned_end - aligned_start + 1;
> +	if (region_intersects(aligned_start, aligned_len, IORESOURCE_SYSTEM_RAM,
> +			      IORES_DESC_NONE) != REGION_DISJOINT) {
> +		pr_err("system RAM cannot be mapped\n");
> +		ret = -EINVAL;
> +		goto error;
> +	}

It seems that this test would reject more than the original logic. The old behaviour with just
ioremap() allows IORESOURCE_SYSTEM_RAM with additional check using PageReserved(). With this new
code, region that is IORESOURCE_SYSTEM_RAM would be rejected right away. That is a regression.

> +
>  	ret = register_device(NULL, name, start, len, (uint32_t)erasesize);
>  	if (ret)
>  		goto error;
> 
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

-- 
Slawomir Stepien
