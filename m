Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625897;
	b=Mj0sCADms3yPInTIMhe6RMwa7o+c1DHlTH/t087dmoda6EcLLQA0DzWWrFTFfv5+KIqF
	 TUF4wVdgU3zvYpzSOluBYyoStFVC66RQMRfFiWRSXFCYPkx4HkGZBhtClolVd1vlzTK3v
	 xKMunXmp0hq5uZeJ7kIqKdCLTvmJU2C51nznGyxQaQM2qgeb1el0lpMOU5T7ybEzRbL6R
	 2eWfL80iDuQKAucam9y2GS3s+jSATW/z2pAUey63Lu8bdtnKoAIpYK1aytokL72pWPHd1
	 Le5y8omC3rEuZExCq8kyNvP+ACqoHMcYzQ96NUfmrXPntuFrO548BPT7K7Ang/QuhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=TOzMDOFAUzlX1BCdgiRQEjYSzYLfVBs7Kan69emUu6U=;
	b=KpGo38vL/wW+fcl4V2ImGx7L2BWJ7gcTWKNvkLHfYOx6KsqIFG3N/q86QA392ohCtAeM
	 x1PtlrfFmQ9VsYU4bkZ6MOz0DUNhsDEPUw1errpK0AiEvFfUjxtr/avL0+RkOU+hCPoKG
	 ChkCCNRhZzs+r7I7I3cVIUqSk6KfDMTVvjzDOLe7U1Q+z3/T5HF2umYqPpjtk+w/+cbxs
	 GEJWAvU9vbqjANsI+dGl5s0WqVQ7f8+vX7NTmXAHzeY9VFonblnodwQtG+QIBYgRqj5hz
	 fiymd0o1OIO5EKHJR2SVxOGcq8Jvj62p1zKvGlDzj0ww6SJX6/VjIOmOMTQxE3kJA5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwWeuVF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3DD29606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 10:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwWeuVF5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E573C1F000DA;
	Wed, 30 Dec 2026 10:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625897;
	bh=TOzMDOFAUzlX1BCdgiRQEjYSzYLfVBs7Kan69emUu6U=;
	h=From:To:Cc:Subject:Date;
	b=cwWeuVF5Qd2VcQrQOGQjWSPSNgj2NFwy0IL0vW+hhvnxoEVodzMTXv/vO3ddZLyl/
	 mh0u6uZ4UAj/oXBx49kcVPVL2JY0jnXQpldzcYYIjeLfBaWOWJ+ADMTPphR2Y2fBdD
	 yAWa/OyMhils8vuqdpsy4GyRsttxKweYkpymhGqLfDzU4ZNFtB/bextIi7psWeMK34
	 Yx58mSmOk8REhICyyDUlJr+iSU85Mb4VnJloauDzmkwEzfy9wK2Uz7vmIZmybf4Bf/
	 xa8F5qp31jA/r5cazcXEDgOvW33UiSBuq9Uwjc9OXce7AiVQmCHdGlOxhpwhFjsEBd
	 JN885xwiear6A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, sst@poczta.fm, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] mtd: phram: Validate physical address range in phram_setup()
Message-ID: <a98dac89-003a-419b-b782-524d4037da40@mail.kernel.org>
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
Date: Wed, 30 Dec 2026 10:18:16 +0000 (UTC)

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
truncation and PAGE_ALIGN() wraparound), or where region_intersects()
reports overlap with IORESOURCE_SYSTEM_RAM. In parse_num64(), return
immediately on kstrtou64() failure and replace the unchecked shift with
check_shl_overflow(), returning -ERANGE on overflow.

Performing these checks in phram_setup() leaves device tree reserved-memory
handling in phram_probe() unchanged.

Fixes: 2a46f8357038 ("mtd: phram: Make phram 64-bit compatible")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+41f8bfd767f824810adc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=41f8bfd767f824810adc
Link: https://syzkaller.appspot.com/ai_job?id=0619fcf3-6926-489c-860e-4dca75f52cec
To: "Joern Engel" <joern@lazybastard.org>
To: <linux-mtd@lists.infradead.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
To: "Vignesh Raghavendra" <vigneshr@ti.com>
To: "Alexander Sverdlin" <alexander.sverdlin@nsn.com>

---
v2:
- Dropped parse_err() removal and replacement changes in phram_setup() (the
name leak is already addressed by commit 017904bd36cf ("mtd: phram: fix
name leak when phram_setup() fails")).
- Updated commit description to remove claims about fixing the name leak
and parse_err() return values.

v1:
https://lore.kernel.org/all/6da9a113-d64c-4ba0-b8db-f95711dd688a@mail.kernel.org/T/
---
diff --git a/drivers/mtd/devices/phram.c b/drivers/mtd/devices/phram.c
index b42cadcd7..3c107b6f8 100644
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
@@ -264,6 +272,8 @@ static int phram_setup(const char *val)
 	char *name;
 	uint64_t start;
 	uint64_t len;
+	uint64_t end, aligned_start, aligned_end;
+	size_t aligned_len;
 	uint64_t erasesize = PAGE_SIZE;
 	uint32_t rem;
 	int i, ret;
@@ -321,6 +331,29 @@ static int phram_setup(const char *val)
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
+	aligned_len = aligned_end - aligned_start + 1;
+	if (region_intersects(aligned_start, aligned_len, IORESOURCE_SYSTEM_RAM,
+			      IORES_DESC_NONE) != REGION_DISJOINT) {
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
