Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706803;
	b=ppdTYbDIkUXtZffk2XgKLYFJnwJusRAsd1hV0bplDco/evEv/z9nNLp+QcTTwagWDR2L
	 owF+HNxQfiJn+E83w+qTE6hhy4rcFPnBGkCNdaAn7veVWhZ3eYt1fipVeogONAfm9Z8Ku
	 qHmLUmN2Kk1m8tcIJ92t4ZGmTdByaP+MfpyTFg8aT8YEcUDhwSrLs+t19Xc1WYtM+T9PS
	 TTg8t2GWZPg0w36MEWrpGebfI27KhtjjlgD//fH/k12TDI8rI2g2CLOBfTCtMdyQVYgcL
	 ZiSIjSxuvSLQEcDWCmOTn8wTgdGeTWeDpXcL4sFfNvP/U/J1MNo6kVpY7jL5kpOx/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=P3oun8rtkQXLzwAhhfGsQOhcKBk1wXexNSkGpM9VJPc=;
	b=PAmbGU6YB8xzaxtej62uVn8G6bAgd/7QjfxukCzZ7UI+Pc+2D6KT8Htufio2buOoqoqs
	 pgAbk8sp4WY4TK/CxgYUkmnaXbRWVPlVyp6GZ6we5sIP/UBnDNprB9LMVecqR4w9wPFGg
	 7Ql5V6dq3hMzEVUBfD36uxWd77ZZPMFohXiZ/UACugh7usPWmIQ1D0OhE8COFkxN/UXJg
	 tcLoJlv1ESCK+NuADVoa2+ytEn1hvOHJWCiukDs/ZYjFKIXvek9+BprcG8s9J47p0Eaqq
	 OxXv69/DJBUZbaNCIZZjFrPJDPApGQZgbZBXj8Ov54oJyCNIl9PWF2CbcY15xYwRDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhLAdQ6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D9AA1606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 08:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhLAdQ6a
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 734471F000DB;
	Thu, 31 Dec 2026 08:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706803;
	bh=P3oun8rtkQXLzwAhhfGsQOhcKBk1wXexNSkGpM9VJPc=;
	h=From:To:Cc:Subject:Date;
	b=BhLAdQ6apGb1k3p9/aJYUhYtcFY4ShvrSYND9lfGkkVNObk9FOH0TL8E6EOLg84GK
	 /brpHNhDzvVvk7A2SuCCvBjO4znzc+ruQYuFIElcE9q/ati/uwGjr9IogzZXSoSRx/
	 NjrL8g1DLlP6WS0+I6APBdh81ltfq/XF1FMo5G7lBXXIiLzj32vDCqzCOmbYM/sa1R
	 YvyLC7EZuwsBeL2bBNeZpgc/xZkQAkfRexwiakg4NXiamA+1lYjb9I+9qby7HHfrV4
	 hJHJR699AHbc/U0nL9oSH1p3/jIrM5QOluVdeSl4iHr79xSxHLfqNYESbBDbJ045lx
	 jpyEgFdsDzr2g==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] wifi: cfg80211: fix BSS expiration when all entries are pinned
Message-ID: <8976ae41-fbce-4203-a4d7-1f23e34e0565@mail.kernel.org>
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
Date: Thu, 31 Dec 2026 08:46:43 +0000 (UTC)

When inserting a new BSS entry into a full cache (rdev->bss_entries >=
bss_entries_limit), __cfg80211_bss_update() calls
cfg80211_bss_expire_oldest(), which skips entries with a non-zero hold
count and hidden-SSID beacon entries that still have probe-response entries
linked on bss->hidden_list. If no expirable entry exists, oldest remains
NULL and triggers WARN_ON(!oldest) in cfg80211_bss_expire_oldest(). Because
bss_entries_limit was exposed as an unvalidated writable int module
parameter, userspace could set it to zero or tiny values such as 1 (or
negative values, which convert to large unsigned values when compared
against u32 rdev->bss_entries). Even with a larger limit, having every
cached BSS entry pinned is a legitimate runtime condition, for example when
many BSS entries are held across interfaces or MLO links or after lowering
the limit at runtime, and WARN_ON must not be used for conditions that can
legitimately happen. In addition, checking the limit only after allocating
new and calling cfg80211_combine_bsses() could leave existing
probe-response entries linked to an uninserted hidden-SSID beacon entry if
expiration failed.

Change bss_entries_limit to unsigned int and register it via
module_param_cb() with param_set_uint_minmax() enforcing a range of 64
(BSS_ENTRIES_LIMIT_MIN) to U32_MAX, while keeping param_get_uint() and the
uint parameter type metadata, so zero, negative, and overly small values
are rejected. In cfg80211_bss_expire_oldest(), remove WARN_ON(!oldest) and
instead report the condition with a rate-limited wiphy_err_ratelimited()
message (as pr_err-style logging should be used rather than WARN_ON for
reachable runtime conditions) before returning false, which callers already
handle gracefully by not caching the new entry.

Move the capacity check and cfg80211_bss_expire_oldest() call to the start
of the new-entry branch in __cfg80211_bss_update(), reading
bss_entries_limit with READ_ONCE() and jumping to free_ies on failure. This
avoids unnecessary atomic allocation and hidden-SSID lookups, and prevents
cfg80211_combine_bsses() from attaching existing probe-response entries to
an uninserted beacon entry when expiration fails. Because expiration can
now remove an entry even if a later allocation or combine step fails,
increment rdev->bss_generation directly inside cfg80211_bss_expire_oldest()
when __cfg80211_unlink_bss() succeeds.

Fixes: 9853a55ef1bb ("cfg80211: limit scan results cache size")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+1354b6a9faab5d653492@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1354b6a9faab5d653492
Link: https://syzkaller.appspot.com/ai_job?id=53cb3f09-80e1-444c-9ebc-9102ff1b0719
To: "Johannes Berg" <johannes@sipsolutions.net>
To: <linux-wireless@vger.kernel.org>
To: "Johannes Berg" <johannes.berg@intel.com>

---
diff --git a/net/wireless/scan.c b/net/wireless/scan.c
index 09ed5d786..8a5d80946 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -70,10 +70,25 @@
  * the entries to a much smaller size (in order to generate more
  * entries in total, so overhead is bigger.)
  */
-static int bss_entries_limit = 1000;
-module_param(bss_entries_limit, int, 0644);
+#define BSS_ENTRIES_LIMIT_MIN	64
+
+static unsigned int bss_entries_limit = 1000;
+
+static int bss_entries_limit_set(const char *val, const struct kernel_param *kp)
+{
+	return param_set_uint_minmax(val, kp, BSS_ENTRIES_LIMIT_MIN, U32_MAX);
+}
+
+static const struct kernel_param_ops bss_entries_limit_ops = {
+	.set = bss_entries_limit_set,
+	.get = param_get_uint,
+};
+
+module_param_cb(bss_entries_limit, &bss_entries_limit_ops,
+		&bss_entries_limit, 0644);
+__MODULE_PARM_TYPE(bss_entries_limit, "uint");
 MODULE_PARM_DESC(bss_entries_limit,
-                 "limit to number of scan BSS entries (per wiphy, default 1000)");
+		 "limit to number of scan BSS entries (per wiphy, default 1000)");
 
 #define IEEE80211_SCAN_RESULT_EXPIRE	(30 * HZ)
 
@@ -510,17 +525,17 @@ static bool cfg80211_bss_expire_oldest(struct cfg80211_registered_device *rdev)
 		oldest = bss;
 	}
 
-	if (WARN_ON(!oldest))
+	if (!oldest) {
+		wiphy_err_ratelimited(&rdev->wiphy,
+				      "cannot expire oldest scan BSS entry, all %u entries are pinned\n",
+				      rdev->bss_entries);
 		return false;
-
-	/*
-	 * The callers make sure to increase rdev->bss_generation if anything
-	 * gets removed (and a new entry added), so there's no need to also do
-	 * it here.
-	 */
+	}
 
 	ret = __cfg80211_unlink_bss(rdev, oldest);
-	WARN_ON(!ret);
+	if (!WARN_ON(!ret))
+		rdev->bss_generation++;
+
 	return ret;
 }
 
@@ -2060,6 +2075,10 @@ __cfg80211_bss_update(struct cfg80211_registered_device *rdev,
 		struct cfg80211_internal_bss *new;
 		struct cfg80211_internal_bss *hidden;
 
+		if (rdev->bss_entries >= READ_ONCE(bss_entries_limit) &&
+		    !cfg80211_bss_expire_oldest(rdev))
+			goto free_ies;
+
 		/*
 		 * create a copy -- the "res" variable that is passed in
 		 * is allocated on the stack since it's not needed in the
@@ -2113,12 +2132,6 @@ __cfg80211_bss_update(struct cfg80211_registered_device *rdev,
 			}
 		}
 
-		if (rdev->bss_entries >= bss_entries_limit &&
-		    !cfg80211_bss_expire_oldest(rdev)) {
-			bss_ref_put(rdev, new);
-			return NULL;
-		}
-
 		/* This must be before the call to bss_ref_get */
 		if (tmp->pub.transmitted_bss) {
 			new->pub.transmitted_bss = tmp->pub.transmitted_bss;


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
