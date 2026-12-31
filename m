Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732565;
	b=og04sHgxji7cYwIUx+ftUC3i1DL2YUChFKW9kcTDCOR7PmqArxRRfBhH/bkToET1MJq6
	 O6zbrSxweRKGRcroQXfLE2lbVQ/JWLSjJ0MIHWEpuIds8WyVheFFeGA4QtlyekTWxfzA6
	 o4myuoGPARzR9s7UtaFBgRh1J+ok2pWgue23H244CfsZ4dbzWPEv8k6x/Hn+BgMjgKXqq
	 Y/bkB6MdamnB8ba7lQ8w1+kg/OrAJpL4MBycBEOdsBStVo4BkJCeNeHMlbZ2PVhKks1GQ
	 Po+2Fl+9e3t6KSxoLsqfV/gp4hfHS7lYuNSkx7uz/DPSZzKEvLQy7oCx+k70VfC6hlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=rrt0WiXUSj0NykPTnyx04mWrM/XDbuzBoBrRQLvzkWY=;
	b=NgDQmHV5HDQV4OUyboGf589mhvZAU+tTrmErT5RGpolBc09qqgqdJ/LNRJpPhP9AdW6m
	 QoIGJ2DDbvTOwgxfg3Ryig4/EDHlXbvvOpu4Myp94lVnpcW3drRkKMksbNm4KJaMwBtUV
	 tQFqWglecvlPao4raCIFt7evLwJw0rv7k7Of35SwjZdS0M1WVE+3HiiPqUes9YXkVaS5b
	 YZGTy8r0v7cebmjh/08ampYUPl1S45j4heqEtPfL7sVmx3d+5yaN70lbec3nR9sjUxXMh
	 PINeHYqkw2KvfrI4cyZdT5+r+SH8w86vwqXL7FQOKJFkmul145hOoeO8xM5Nkk4vrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3x20orx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A6835606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 15:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3x20orx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0CC2A1F000C4;
	Thu, 31 Dec 2026 15:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732565;
	bh=rrt0WiXUSj0NykPTnyx04mWrM/XDbuzBoBrRQLvzkWY=;
	h=From:To:Cc:Subject:Date;
	b=d3x20orxp/UyHP6rQ+nZY5EiKy5MYrHojdL4tXSbvUlzbbXqodtz/nAGEmKtphoJ/
	 5Xqx2SSwrUZAkbzo/7uN89tzHPL0XUKhQHk2gzEtd01nQ0xhCbIDKEaSMegYrtFddj
	 tZrkvcMoJNMQIDCC9wc6/TerlDEg7RUgtkGG9EHmZTZrRNwSJoiR5D7LmRF0UTUS1T
	 Ue5ar8ZX9eRXEoTg217av1xpu9Lvsyo5kMCUEq7HkXKiiOQXZT0z8RpuLsApGg/EVE
	 gDzo0Np2o6qw39wbSl5f2U/DkMBGhfhYTa1szA7UyKfgIIlBEvXzCRSF9qaWvpmwdB
	 /Xq1fZcqz4CIQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, sst@poczta.fm, syzbot@lists.linux.dev
Subject: [PATCH RFC v5] mtd: phram: Validate physical address range in phram_setup()
Message-ID: <aa7c05b7-30da-45ba-ba57-cac86f8326ac@mail.kernel.org>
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
Date: Thu, 31 Dec 2026 15:56:05 +0000 (UTC)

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
Link: https://syzkaller.appspot.com/ai_job?id=936ba4fe-46b8-4b4f-a4ce-d43a786c4815
To: "Joern Engel" <joern@lazybastard.org>
To: <linux-mtd@lists.infradead.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
To: "Vignesh Raghavendra" <vigneshr@ti.com>
To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>

---
v5:
- Simplified start_pfn and stop_pfn calculation in phram_check_ram() by
removing the U64_MAX overflow guards.
- Removed the -ENOENT return for res->end == RESOURCE_SIZE_MAX in
phram_check_ram(); return 0 instead.

v4:
- Include <linux/pfn.h> and use PFN_UP()/PFN_DOWN() with explicit U64_MAX
overflow guards to compute start_pfn and stop_pfn in phram_check_ram().
https://lore.kernel.org/all/924b5c49-e99a-475d-9e22-354c24f094a1@mail.kernel.org/T/

v3:
- Replaced the region_intersects() check in phram_setup() with
walk_iomem_res_desc() over IORESOURCE_SYSTEM_RAM | IORESOURCE_BUSY using a
new phram_check_ram() callback that checks full pages for pfn_valid() and
!PageReserved(), guards pfn against ULONG_MAX, and returns -ENOENT when
res->end == RESOURCE_SIZE_MAX.
- Included <linux/limits.h> and removed the unused aligned_len variable in
phram_setup().
https://lore.kernel.org/all/cb59b829-7e55-4c3d-8046-5610750d973e@mail.kernel.org/T/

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
index b42cadcd7..8ab3d2396 100644
--- a/drivers/mtd/devices/phram.c
+++ b/drivers/mtd/devices/phram.c
@@ -19,11 +19,17 @@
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
+#include <linux/pfn.h>
 #include <linux/slab.h>
 #include <linux/mtd/mtd.h>
 #include <asm/div64.h>
@@ -207,9 +213,13 @@ static int parse_num64(uint64_t *num64, char *token)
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
@@ -257,6 +267,23 @@ static int phram_init_called;
 static char phram_paramline[64 + 20 + 20 + 20];
 #endif
 
+static int phram_check_ram(struct resource *res, void *arg)
+{
+	u64 start_pfn = PFN_UP((u64)res->start);
+	u64 stop_pfn = PFN_DOWN((u64)res->end + 1);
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
+	return 0;
+}
+
 static int phram_setup(const char *val)
 {
 	char buf[64 + 20 + 20 + 20], *str = buf;
@@ -264,6 +291,7 @@ static int phram_setup(const char *val)
 	char *name;
 	uint64_t start;
 	uint64_t len;
+	uint64_t end, aligned_start, aligned_end;
 	uint64_t erasesize = PAGE_SIZE;
 	uint32_t rem;
 	int i, ret;
@@ -321,6 +349,30 @@ static int phram_setup(const char *val)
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
