Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570334;
	b=gHl4qqr8uxjeksfvdpQ+NgRppt24/o4Aszs6xyaRSAmI0gdoE1tGW+DYOmUKJ+6B+Ljr
	 uE139O/y/WnXf+73VP4C7AeXkVEawuMg1iz26KZAqQzMDUQFtw6NNGa5PA7PAt10vL+yn
	 a+kBMhJVZQ1eo6+LTU6m3AuuH4TCo4jXoq2dhxchS/azQd4pG7t1/NiOHqjB0dyFEUa4H
	 y4RpBauTE/9stKMlTBkzn2+sZ2zmw1ksOhQ7rkfCEhumEpGtJSzq+E7/LcPEp4/7sJvED
	 n7EWMvSeCacGzyGhlCdbxx+S3B52xC3Aa9/Pi5dhVjGtS5M8G9FcADt999vZtfkInDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=wZ1pWbbXmqIQyfFFpeyLBP4BRZRKGSHjYVGY9CpBW9k=;
	b=XVUo1Y8d8NDX8f1l6TosJ55cXLQ+AsJahI+QddEtVE3KNjsn1bR1I6as0DQnjuhRG0Fl
	 E7G57ADSWplVsog8ylwx5Mo8EJUx5QB9t8LIqibX71gVmdrF0cfS0tjKIvlMJo30dQJEY
	 hwVOKefgjSwU2bGDEzftFUoIdHrI1EtFYoHQpcTXtwZhd6uGZ5F4ZBT5yCIVVJAtVCofs
	 W4LkJn9lErxN166cmnc39CkXj0h0PeUiWxBFtsRioqnA2OHO8E/Nqjr1mc36Wft1zaP0v
	 DgNUSIcsJ+n4+GqmnUzikvGwe6X3kS2WQKFF80lYrbRnMWGJYAOtlnxwBuEF64cRV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvwwjU7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 048FC606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 18:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvwwjU7Z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BC5A41F000D9;
	Tue, 29 Dec 2026 18:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570333;
	bh=wZ1pWbbXmqIQyfFFpeyLBP4BRZRKGSHjYVGY9CpBW9k=;
	h=From:To:Cc:Subject:Date;
	b=bvwwjU7Zo8zAHVewlrOwWPHELwz15GCLgaGsnZMxP0A8pWOjMFd+0yck7+smDlS6I
	 Yaj+gJ9XGAv4wxSO21rh/duFHT61ZB8L+JRQyUHtOI6xSJydik77ql9wjfQEytF2t8
	 BcgiOHej7iyztblSxnfThm+DSMaJc3x9oeTfFKxZ5m7zHkPpG+Dz7lflSJi72CA73h
	 sb+FU6mYoAgJbwyXoEHUW+yKTtJ38W1zGDIO95EwZczsljPDkS8wVt8FifA6lrV3IS
	 4/kFT862qVaSYIhG/Gy5n7kRZTs0klGwW4Jdx0ZVJ206tpdbSqAwGWkCTYjA2n2o5v
	 93pjc4oBp6t1g==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] wifi: cfg80211: use request_firmware_direct() for regdb
Message-ID: <86952992-6c8a-46ca-bd6c-a53220db417e@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 18:52:13 +0000 (UTC)

When handling NL80211_CMD_RELOAD_REGDB, Generic Netlink calls
nl80211_reload_regdb() and reg_reload_regdb() while genl_rcv() holds
cb_lock for reading. reg_reload_regdb() calls synchronous
request_firmware() for regulatory.db, and valid_regdb() calls
request_firmware() for regulatory.db.p7s via regdb_has_valid_signature()
when CONFIG_CFG80211_REQUIRE_SIGNED_REGDB is enabled. If direct lookup
fails and the legacy sysfs usermode-helper fallback is enabled (via
CONFIG_FW_LOADER_USER_HELPER_FALLBACK or force_sysfs_fallback),
request_firmware() enters firmware_fallback_sysfs() ->
fw_load_from_user_helper() -> usermodehelper_read_trylock(). If process
freezing runs concurrently and sets usermodehelper_disabled to
UMH_FREEZING, usermodehelper_read_trylock() calls try_to_freeze() while
cb_lock is still held, triggering lockdep's "still has locks held!" warning
and freezing the task with cb_lock held.

Switch both request_firmware() calls in reg_reload_regdb() and
regdb_has_valid_signature() to request_firmware_direct().
request_firmware_direct() passes FW_OPT_NOFALLBACK_SYSFS and FW_OPT_NO_WARN
to _request_firmware(), so fw_run_sysfs_fallback() returns false
immediately when direct lookup fails. This avoids entering the sysfs
usermode helper and calling try_to_freeze() under cb_lock, while preserving
built-in, cached, direct filesystem, and compressed firmware loading as
well as the synchronous return behavior of both functions. Updating
regdb_has_valid_signature() prevents a missing regulatory.db.p7s from
hitting the same bug when regulatory.db is present, and also avoids sysfs
fallback stalls when it is called from regdb_fw_cb().

As a trade-off, missing regulatory.db (during reload) and regulatory.db.p7s
no longer fall back to the legacy sysfs usermode helper, and FW_OPT_NO_WARN
suppresses the firmware loader's warning message on lookup failure.

Fixes: 1ea4ff3e9f0b ("cfg80211: support reloading regulatory database")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+aaa5216c2f5615e9c134@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=aaa5216c2f5615e9c134
Link: https://syzkaller.appspot.com/ai_job?id=7e2ad565-40fd-42f3-b722-d682fe2e9a27
To: "Johannes Berg" <johannes@sipsolutions.net>
To: <linux-wireless@vger.kernel.org>
To: "Johannes Berg" <johannes.berg@intel.com>

---
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 5cd3880ee..7fd0dbfda 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -771,7 +771,7 @@ static bool regdb_has_valid_signature(const u8 *data, unsigned int size)
 	const struct firmware *sig;
 	bool result;
 
-	if (request_firmware(&sig, "regulatory.db.p7s", &reg_fdev->dev))
+	if (request_firmware_direct(&sig, "regulatory.db.p7s", &reg_fdev->dev))
 		return false;
 
 	result = verify_pkcs7_signature(data, size, sig->data, sig->size,
@@ -1075,7 +1075,7 @@ int reg_reload_regdb(void)
 	const struct ieee80211_regdomain *current_regdomain;
 	struct regulatory_request *request;
 
-	err = request_firmware(&fw, "regulatory.db", &reg_fdev->dev);
+	err = request_firmware_direct(&fw, "regulatory.db", &reg_fdev->dev);
 	if (err)
 		return err;
 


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
