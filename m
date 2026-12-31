Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714274;
	b=e5PVdBRwWshZ6qXFiCtt+yv7gGb2zdpM7A1vigomoJqc3Ot2p9YoANCk2iO12LGRw+DU
	 mIlaFcq4h1a42yokUYDE7ae9EG97yGa4Krmwg3fz3MFekt8S4TSnfNuPXNLaRRWhVg6xk
	 IgYXIcPp1uBj0rLQ7eeohxRJJI/Hkczu3c7jC4+PuKlkcKq6mgiAe8x7E85bBo7cwfxx8
	 bkeC64XahM5n4gPW5FhzJOnLtmXoJt5lFKs9TMDGfHwpL9PW6KYqskHesO4tpBB9SqMcY
	 XK6J+zhhs+qmpYdNQnsyttKZGp1E6g9y5+7AtXeggli25vUzr1YfDIjzaRFmqGt2GMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=ErjpRxe34iRdLqa7QtR2wcAFTacoUQtWeaUCcQJrnUI=;
	b=wwacFBZhXrrDxFhq/f6xI1mFvIqfPK3WZcEx6e4H/iywm5WRaPBt8uCaZ8FA7yseGYFT
	 K4P5PvvVEVMSs/fZ8KCtPjUGZvOIApaG1jn/lRJhExyR3zuxNnQwTBdGTFbI0oXfm2jd1
	 dILPwf6oGG3oyMHGkr0oKcqQj6lo+JEs2boKwPUmgMyC+RDbFlFG3+13BxC3BIfhtl1L7
	 n5V5MElzLvWNMUHCTomUvC/m1GjMWsDM5AtqZZrCQH74Uqh1d8BN8oBh5VL8iFs9v2tnn
	 N0Nr/pp8+6ROwvEXc+MuYOw+YtdezSKBfUUYr4jT+SbQVALuI8+lkfUiX/3H5BABtQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cwY/cNhS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 16A50606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 10:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwY/cNhS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7774A1F000DA;
	Thu, 31 Dec 2026 10:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714273;
	bh=ErjpRxe34iRdLqa7QtR2wcAFTacoUQtWeaUCcQJrnUI=;
	h=From:To:Cc:Subject:Date;
	b=cwY/cNhSJ36v08fYl87srTjdC5oZZg3ajAPrxOIYXRpZcnLoc7sCpoWX51QHnTfQY
	 3ybbePm/+eYNojuC576ZpklFOVBlgardGzQsAxRO1kpexiNIexdLWzvL65hrC+FLLd
	 RzfiCHmarhPDpLFuheya85yZi9o1Bd5mSdvUJ33DOmMTvkZzsDTMhHaSPxPAIAsdeX
	 zcy/fkshMhKszMDQH0VbzUm0+VtmluK4Vpt+KSU3A/iF1O/yJ5bmTFDtQITuT9UFem
	 AbJrg4u3IrrH3Cx6aaF5LIivG53wiQbqhHa79NB/g9/P1R4M1eFAW8bzRGIw8bFRRc
	 nJMBOSeb6oGiA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, sst@poczta.fm, syzbot@lists.linux.dev
Subject: [PATCH RFC v3] mtd: phram: Validate physical address range in phram_setup()
Message-ID: <cb59b829-7e55-4c3d-8046-5610750d973e@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Thu, 31 Dec 2026 10:51:13 +0000 (UTC)

phram_setup() parses the user-supplied start address and length from the
phram module parameter as 64-bit values via parse_num64() and passes them
to register_device(), which always maps the region uncached via ioremap()
in phram_map() because pdev is NULL. Because phram_setup() does not
validate the start address, address wraparound, size_t truncation, or
overlap with active System RAM, writing an out-of-range address such as
0x8000000000000000 to /sys/module/phram/parameters/phram causes
__ioremap_caller() on x86 to fail phys_addr_valid(), log "ioremap: invalid
physical address 8000000000000000", and trigger WARN_ON_ONCE(). Similarly,
an in-bounds address overlapping active System RAM can trigger the RAM
warning in __ioremap_caller().

A related bug exists in the same parameter parsing path: parse_num64()
shifts *num64 even when kstrtou64() fails and does not check for left-shift
overflow when applying "ki", "Mi", or "Gi" suffixes.

Validate the page-aligned physical address range in phram_setup() before
calling register_device(): check start + len - 1 for 64-bit overflow with
check_add_overflow(), round the range outward to PAGE_SIZE boundaries, and
reject ranges where aligned_end exceeds iomem_resource.end (matching the
upper bound checked by phys_addr_valid() on x86), where aligned_end -
aligned_start is at least SIZE_MAX & PAGE_MASK (preventing size_t
truncation and PAGE_ALIGN() wraparound), or where walk_iomem_res_desc()
finds any valid non-reserved full page within an overlapping
IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY resource via phram_check_ram(). In
parse_num64(), return immediately on kstrtou64() failure and replace the
unchecked shift with check_shl_overflow(), returning -ERANGE on overflow.

Performing these checks in phram_setup() leaves device tree reserved-memory
handling in phram_probe() unchanged.

Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
Link: https://syzkaller.appspot.com/ai_job?id=f0ed3e62-54db-4d6e-b6d3-0a1199b68ce6
To: "Joern Engel" <joern@lazybastard.org>
To: <linux-mtd@lists.infradead.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
To: "Vignesh Raghavendra" <vigneshr@ti.com>
To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>

---
v3:
- Replaced the region_intersects() check in phram_setup() with
walk_iomem_res_desc() over IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY using a
new phram_check_ram() callback that checks full pages for pfn_valid() and
!PageReserved(), guards pfn against ULONG_MAX, and returns -ENOENT when
res->end == RESOURCE_SIZE_MAX.
- Included <linux/limits.h> and removed the unused aligned_len variable in
phram_setup().

v2:
- Dropped parse_err() removal and replacement changes in phram_setup() (the
name leak is already addressed by commit 017904bd36cf ("mtd: phram: fix
name leak when phram_setup() fails")).
- Updated commit description to remove claims about fixing the name leak
and parse_err() return values.
https://lore.kernel.org/all/a98dac89-003a-419b-b782-524d4037da40@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org/T/
---
diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
index b42cadcd7..136f2174b 100644
--- a/drivers/mtd/devices/phram.c
+++ b/drivers/mtd/devices/phram.c
@@ -19,11 +19,16 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/io.h>
+#include <linux/ioport.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/list.h>
+#include <linux/math.h>
+#include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/mtd/mtd.h>
 #include <asm/div64.h>
@@ -207,9 +212,13 @@ static int parse_num64(uint64_t *num64, char *token)
 	}
 
 	ret = kstrtou64(token, 0, num64);
-	*num64 <<= shift;
+	if (ret)
+		return ret;
 
-	return ret;
+	if (check_shl_overflow(*num64, shift, num64))
+		return -ERANGE;
+
+	return 0;
 }
 
 static int parse_name(char **pname, const char *token)
@@ -257,6 +266,25 @@ static int phram_init_called;
 static char phram_paramline[64 + 20 + 20 + 20];
 #endif
 
+static int phram_check_ram(struct resource *res, void *arg)
+{
+	u64 start_pfn = (res->start >> PAGE_SHIFT) +
+			((res->start & (PAGE_SIZE - 1)) != 0);
+	u64 stop_pfn = (res->end >> PAGE_SHIFT) +
+		       ((res->end & (PAGE_SIZE - 1)) == (PAGE_SIZE - 1));
+	u64 pfn;
+
+	for (pfn = start_pfn; pfn < stop_pfn; pfn++) {
+		if (pfn > ULONG_MAX)
+			break;
+		if (pfn_valid((unsigned long)pfn) &&
+		    !PageReserved(pfn_to_page((unsigned long)pfn)))
+			return 1;
+	}
+
+	return res->end == RESOURCE_SIZE_MAX ? -ENOENT : 0;
+}
+
 static int phram_setup(const char *val)
 {
 	char buf[64 + 20 + 20 + 20], *str = buf;
@@ -264,6 +292,7 @@ static int phram_setup(const char *val)
 	char *name;
 	uint64_t start;
 	uint64_t len;
+	uint64_t end, aligned_start, aligned_end;
 	uint64_t erasesize = PAGE_SIZE;
 	uint32_t rem;
 	int i, ret;
@@ -321,6 +350,30 @@ static int phram_setup(const char *val)
 		goto error;
 	}
 
+	if (check_add_overflow(start, len - 1, &end)) {
+		pr_err("illegal start address or device length\n");
+		ret = -EINVAL;
+		goto error;
+	}
+
+	aligned_start = round_down(start, PAGE_SIZE);
+	aligned_end = end | (PAGE_SIZE - 1);
+	if (aligned_end > iomem_resource.end ||
+	    aligned_end - aligned_start >= (SIZE_MAX & PAGE_MASK)) {
+		pr_err("illegal start address or device length\n");
+		ret = -EINVAL;
+		goto error;
+	}
+
+	if (walk_iomem_res_desc(IORES_DESC_NONE,
+				IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY,
+				aligned_start, aligned_end, NULL,
+				phram_check_ram) > 0) {
+		pr_err("system RAM cannot be mapped\n");
+		ret = -EINVAL;
+		goto error;
+	}
+
 	ret = register_device(NULL, name, start, len, (uint32_t)erasesize);
 	if (ret)
 		goto error;


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
