Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911198;
	b=URa0Xf/Ctbb47hhoGk2un4KQikARd0XIkxJKY6eEHg7YvuM+dJM2hUCU+6TrqYzDRsK6
	 UzsditPueMVrp2prM2drOUxyj4cgJYD2OsYBqZKZUmcP15aysJjnOn34cFGjxCMS2wOtx
	 R0MO0+SonOj+syZiFj4u90wLfCxQWV8hCaYJdS2Xex7QWVMhjhZwrrkO5TdGMeS/mXOod
	 uhDjdOTAyvxkmi9DS/YxtQzeKP8xcIvRLjtl05Oe7zJJRs42c9oun30r276jznQZKArLg
	 0AaRDuDtmoxYsZfVNcUMScwr8puREVHJda7VP82tbR9CBd8ISCSd/VeWCzUAx/8/zMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=j7qO6Sl7t7LC1FnXT5l7Vs01LW1jvmZT7HEXmYlIrF4=;
	b=J2Vvvh2aOnlhi2Pvm5+wT51WtVE0WqUdnuu5wMh4UAV7uI/ePB4GWmMLs/YEU5TEaT0F
	 n+o1N/PGcTo8Mi25DKui408ChN3vYKL5nIoUbpFGFL/O7hRCnOjyB7IW8KSfG0+jlUziZ
	 WwD86d3/LXsdfIGMjSBipdpEWxvwVFFj4tFYDphUiOxySV1a/KjRZgkVRQhhc982ahzyA
	 pFPEceLCpEpximhBSRgG4kJKEvjTk4lfhDYq6oy+Nt9zcuuCKLdna4kCfOYP1NjT1Yy0J
	 bvwunYUlxs+neaUFiHDK0J2VU3V8TGLEjaflXN+M1uylBgQJ25VT9N7oarscUeTmn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlzFvPC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D8C64606A31A
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 03:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlzFvPC3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 541071F000D9;
	Tue, 22 Dec 2026 03:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911198;
	bh=j7qO6Sl7t7LC1FnXT5l7Vs01LW1jvmZT7HEXmYlIrF4=;
	h=From:To:Cc:Subject:Date;
	b=XlzFvPC3aZN21XN8P+SbYrayMg0gWzFvKeaJKYrYQ2tIVjPLH9j40g0mk8W1QC+b3
	 PYnAGcgnHlr+3rbFYmoYQznR7JdwOM5C0GPenaFcUSYL08UrMTkQgffkXk7KMwP/qQ
	 Qn4xw/181sg+cr+HJGON0zJJk4GzT9LhEWJpmFBgEWQHbvY1Vy0NlWSK7WJR0sLTkQ
	 ymKsycuUGPNPqvQuIhc7FX/yHeV6GdP6u87SZ5LHlbEBrrR7kroRds3G7uqB4hAxIo
	 +2+wZCSEUeVKDw/b9mYbI6hO8/NkXHajy/nAGI8AI9Ato3NFwEC1tpByM6qJdhVyFf
	 Qn1YXLpiBRFnA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] mtd: phram: Validate physical address range in phram_setup()
Message-ID: <6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org>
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
Date: Tue, 22 Dec 2026 03:46:38 +0000 (UTC)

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

Two related bugs exist in the same parameter parsing path: parse_num64()
shifts *num64 even when kstrtou64() fails and does not check for left-shift
overflow when applying "ki", "Mi", or "Gi" suffixes, and the parse_err()
macro returns 1 directly, bypassing the error label in phram_setup() so
that the name allocated by parse_name() is leaked and callers such as
param_attr_store() and init_phram() receive 1 instead of a negative errno.

Validate the page-aligned physical address range in phram_setup() before
calling register_device(): check start + len - 1 for 64-bit overflow with
check_add_overflow(), round the range outward to PAGE_SIZE boundaries, and
reject ranges where aligned_end exceeds iomem_resource.end (matching the
upper bound checked by phys_addr_valid() on x86), where aligned_end -
aligned_start is at least SIZE_MAX & PAGE_MASK (preventing size_t
truncation and PAGE_ALIGN() wraparound), or where region_intersects()
reports overlap with IORESOURCE_SYSTEM_RAM. In parse_num64(), return
immediately on kstrtou64() failure and replace the unchecked shift with
check_shl_overflow(), returning -ERANGE on overflow. Remove parse_err() and
replace its callers with pr_err(), returning -ENOSPC or -EINVAL before name
is allocated and jumping to the error label afterwards so name is freed and
a negative error code is returned.

Performing these checks in phram_setup() leaves device tree reserved-memory
handling in phram_probe() unchanged.

Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
Link: https://syzkaller.appspot.com/ai_job?id=1c487787-1263-46f7-8196-0bb4e025470a
To: "Joern Engel" <joern@lazybastard.org>
To: <linux-mtd@lists.infradead.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
To: "Vignesh Raghavendra" <vigneshr@ti.com>
To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>

---
diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
index b42cadcd7..3666f7584 100644
--- a/drivers/mtd/devices/phram.c
+++ b/drivers/mtd/devices/phram.c
@@ -19,11 +19,15 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/io.h>
+#include <linux/ioport.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
+#include <linux/math.h>
+#include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/mtd/mtd.h>
 #include <asm/div64.h>
@@ -207,9 +211,13 @@ static int parse_num64(uint64_t *num64, char *token)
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
@@ -239,11 +247,6 @@ static inline void kill_final_newline(char *str)
 }
 
 
-#define parse_err(fmt, args...) do {	\
-	pr_err(fmt , ## args);	\
-	return 1;		\
-} while (0)
-
 #ifndef MODULE
 static int phram_init_called;
 /*
@@ -264,12 +267,16 @@ static int phram_setup(const char *val)
 	char *name;
 	uint64_t start;
 	uint64_t len;
+	uint64_t end, aligned_start, aligned_end;
+	size_t aligned_len;
 	uint64_t erasesize = PAGE_SIZE;
 	uint32_t rem;
 	int i, ret;
 
-	if (strnlen(val, sizeof(buf)) >= sizeof(buf))
-		parse_err("parameter too long\n");
+	if (strnlen(val, sizeof(buf)) >= sizeof(buf)) {
+		pr_err("parameter too long\n");
+		return -ENOSPC;
+	}
 
 	strcpy(str, val);
 	kill_final_newline(str);
@@ -277,11 +284,15 @@ static int phram_setup(const char *val)
 	for (i = 0; i < 4; i++)
 		token[i] = strsep(&str, ",");
 
-	if (str)
-		parse_err("too many arguments\n");
+	if (str) {
+		pr_err("too many arguments\n");
+		return -EINVAL;
+	}
 
-	if (!token[2])
-		parse_err("not enough arguments\n");
+	if (!token[2]) {
+		pr_err("not enough arguments\n");
+		return -EINVAL;
+	}
 
 	ret = parse_name(&name, token[0]);
 	if (ret)
@@ -289,34 +300,57 @@ static int phram_setup(const char *val)
 
 	ret = parse_num64(&start, token[1]);
 	if (ret) {
-		parse_err("illegal start address\n");
+		pr_err("illegal start address\n");
 		goto error;
 	}
 
 	ret = parse_num64(&len, token[2]);
 	if (ret) {
-		parse_err("illegal device length\n");
+		pr_err("illegal device length\n");
 		goto error;
 	}
 
 	if (token[3]) {
 		ret = parse_num64(&erasesize, token[3]);
 		if (ret) {
-			parse_err("illegal erasesize\n");
+			pr_err("illegal erasesize\n");
 			goto error;
 		}
 	}
 
 	if (len == 0 || erasesize == 0 || erasesize > len
 	    || erasesize > UINT_MAX) {
-		parse_err("illegal erasesize or len\n");
+		pr_err("illegal erasesize or len\n");
 		ret = -EINVAL;
 		goto error;
 	}
 
 	div_u64_rem(len, (uint32_t)erasesize, &rem);
 	if (rem) {
-		parse_err("len is not multiple of erasesize\n");
+		pr_err("len is not multiple of erasesize\n");
+		ret = -EINVAL;
+		goto error;
+	}
+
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
+	aligned_len = aligned_end - aligned_start + 1;
+	if (region_intersects(aligned_start, aligned_len, IORESOURCE_SYSTEM_RAM,
+			      IORES_DESC_NONE) != REGION_DISJOINT) {
+		pr_err("system RAM cannot be mapped\n");
 		ret = -EINVAL;
 		goto error;
 	}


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
